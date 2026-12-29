-- ============================================================================
-- LEASE RENEWAL & MOVE-OUT MANAGEMENT MIGRATION
-- ============================================================================
-- Additive migration preserving all existing onboarding, move-in, lease,
-- payment, and resident functionality.
--
-- 1. leases: add previous_lease_id + 'scheduled' status for consecutive leases
-- 2. lease_renewals: compact 6-stage renewal workflow (separate from lease status)
-- 3. lease_move_outs: compact 4-stage move-out, inspection & deposit settlement
-- 4. lease_renewal_notifications: idempotent 130d / 90d / 60d overdue log
-- 5. lease_lifecycle_logs: audit history for renewal & move-out actions
-- 6. RPCs:
--      - initiate_renewal_proposal
--      - record_tenant_renewal_decision
--      - prepare_renewal_lease_terms
--      - submit_tenant_renewal_acceptance
--      - activate_renewal_lease
--      - initiate_move_out_directly
--      - complete_move_out_and_close_lease
--      - process_lease_expiry_milestones (idempotent, timezone-aware scheduler)
-- 7. Updated Views & Functions:
--      - get_recent_activities (130d expiry approaching, 90d proposal, 60d overdue)
--      - resident_list_view (expiry date, days_to_expiry, renewal/move-out status)
--      - resident_lease_details (renewal & move-out metadata for Resident app)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. LEASES: link renewal chain + support 'scheduled' consecutive leases
-- ----------------------------------------------------------------------------
alter table public.leases
  add column if not exists previous_lease_id uuid
    references public.leases(id)
    on delete set null;

create index if not exists idx_leases_previous_lease_id
  on public.leases(previous_lease_id);

alter table public.leases
  drop constraint if exists leases_status_check;

alter table public.leases
  add constraint leases_status_check
  check (
    status in (
      'draft',
      'awaiting_move_in',
      'scheduled',
      'active',
      'expired',
      'terminated',
      'cancelled'
    )
  );

-- Allow at most one 'scheduled' renewal lease per unit alongside the current active lease
drop index if exists public.idx_one_scheduled_lease_per_unit;

create unique index idx_one_scheduled_lease_per_unit
  on public.leases(unit_id)
  where status = 'scheduled'
    and deleted_at is null;

-- ----------------------------------------------------------------------------
-- 2. LEASE RENEWALS (compact MVP workflow statuses)
-- ----------------------------------------------------------------------------
create table if not exists public.lease_renewals (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null
    references public.organizations(id)
    on delete cascade,
  current_lease_id uuid not null
    references public.leases(id)
    on delete restrict,
  new_lease_id uuid
    references public.leases(id)
    on delete set null,
  unit_id uuid not null
    references public.units(id)
    on delete restrict,
  resident_id uuid not null
    references public.profiles(id)
    on delete restrict,

  -- Workflow status (maintained separately from core lease status)
  status text not null default 'proposal_sent'
    check (
      status in (
        'proposal_sent',
        'response_overdue',
        'confirmed',
        'terms_shared',
        'tenant_accepted',
        'completed',
        'moved_out',
        'cancelled'
      )
    ),

  -- 90-day renewal proposal details
  current_rent numeric(12,2) not null check (current_rent >= 0),
  proposed_rent numeric(12,2) not null check (proposed_rent > 0),
  proposal_sent_at timestamptz not null default now(),
  proposal_notes text,
  confirmation_deadline date not null,

  -- 60-day tenant decision
  tenant_decision text
    check (tenant_decision in ('renew', 'move_out')),
  tenant_decided_at timestamptz,

  -- Renewal acceptance & cheque submission (reuses onboarding acceptance pattern)
  terms_accepted_at timestamptz,
  payment_terms_accepted_at timestamptz,
  rules_accepted_at timestamptz,
  cheque_number text,
  cheque_bank_name text,
  cheque_date date,
  cheque_amount numeric(12,2) check (cheque_amount is null or cheque_amount > 0),
  cheque_copy_path text,
  cheque_submitted_at timestamptz,

  -- Audit
  created_by uuid
    references public.profiles(id)
    on delete set null,
  completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_lease_renewals_org_id
  on public.lease_renewals(org_id);
create index if not exists idx_lease_renewals_current_lease_id
  on public.lease_renewals(current_lease_id);
create index if not exists idx_lease_renewals_resident_id
  on public.lease_renewals(resident_id);
create index if not exists idx_lease_renewals_status
  on public.lease_renewals(status);

-- Only one active (non-cancelled) renewal process per current lease
drop index if exists public.idx_one_renewal_per_lease;
create unique index idx_one_renewal_per_lease
  on public.lease_renewals(current_lease_id)
  where status <> 'cancelled';

drop trigger if exists lease_renewals_set_updated_at on public.lease_renewals;
create trigger lease_renewals_set_updated_at
  before update on public.lease_renewals
  for each row
  execute function public.set_updated_at();

alter table public.lease_renewals disable row level security;
grant select, insert, update, delete
  on table public.lease_renewals
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 3. LEASE MOVE-OUTS (inspection + security deposit settlement + lease closure)
-- ----------------------------------------------------------------------------
create table if not exists public.lease_move_outs (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null
    references public.organizations(id)
    on delete cascade,
  lease_id uuid not null
    references public.leases(id)
    on delete restrict,
  unit_id uuid not null
    references public.units(id)
    on delete restrict,
  resident_id uuid not null
    references public.profiles(id)
    on delete restrict,
  renewal_id uuid
    references public.lease_renewals(id)
    on delete set null,

  -- Compact 4-stage MVP status (+ cancelled)
  status text not null default 'confirmed'
    check (
      status in (
        'confirmed',
        'inspected',
        'settled',
        'completed',
        'cancelled'
      )
    ),

  -- Step 1: Decision
  decision_recorded_at timestamptz not null default now(),
  reason text,
  initiated_by uuid
    references public.profiles(id)
    on delete set null,

  -- Step 2: Property Inspection
  inspection_date timestamptz,
  inspector_name text,
  inspector_id uuid
    references public.profiles(id)
    on delete set null,
  inspection_notes text,
  inspection_report_path text,
  inspection_photo_paths text[] not null default '{}',
  inspection_completed_at timestamptz,

  -- Step 3: Security Deposit Settlement
  security_deposit_amount numeric(12,2) not null default 0 check (security_deposit_amount >= 0),
  deductions_amount numeric(12,2) not null default 0 check (deductions_amount >= 0),
  deductions_notes text,
  outstanding_dues_amount numeric(12,2) not null default 0 check (outstanding_dues_amount >= 0),
  refundable_amount numeric(12,2) not null default 0,
  refund_approved_by uuid
    references public.profiles(id)
    on delete set null,
  refund_approved_at timestamptz,
  refund_status text not null default 'pending'
    check (refund_status in ('pending', 'approved', 'processed')),
  refund_reference text,
  refund_processed_at timestamptz,

  -- Step 4: Closure
  closed_at timestamptz,
  closed_by uuid
    references public.profiles(id)
    on delete set null,

  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_lease_move_outs_org_id
  on public.lease_move_outs(org_id);
create index if not exists idx_lease_move_outs_lease_id
  on public.lease_move_outs(lease_id);
create index if not exists idx_lease_move_outs_resident_id
  on public.lease_move_outs(resident_id);
create index if not exists idx_lease_move_outs_status
  on public.lease_move_outs(status);

drop index if exists public.idx_one_move_out_per_lease;
create unique index idx_one_move_out_per_lease
  on public.lease_move_outs(lease_id)
  where status <> 'cancelled';

drop trigger if exists lease_move_outs_set_updated_at on public.lease_move_outs;
create trigger lease_move_outs_set_updated_at
  before update on public.lease_move_outs
  for each row
  execute function public.set_updated_at();

alter table public.lease_move_outs disable row level security;
grant select, insert, update, delete
  on table public.lease_move_outs
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 4. IDEMPOTENT MILESTONE NOTIFICATIONS & AUDIT HISTORY LOG
-- ----------------------------------------------------------------------------
create table if not exists public.lease_renewal_notifications (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null
    references public.organizations(id)
    on delete cascade,
  lease_id uuid not null
    references public.leases(id)
    on delete cascade,
  resident_id uuid not null
    references public.profiles(id)
    on delete cascade,
  milestone text not null
    check (milestone in ('130_days', '90_days', '60_days_overdue', 'expired')),
  recipient_role text not null default 'manager'
    check (recipient_role in ('manager', 'resident')),
  message text not null,
  notified_at timestamptz not null default now(),
  unique (lease_id, milestone)
);

create index if not exists idx_lease_renewal_notifications_org_id
  on public.lease_renewal_notifications(org_id);

alter table public.lease_renewal_notifications disable row level security;
grant select, insert, update, delete
  on table public.lease_renewal_notifications
  to authenticated, service_role;

create table if not exists public.lease_lifecycle_logs (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null
    references public.organizations(id)
    on delete cascade,
  lease_id uuid not null
    references public.leases(id)
    on delete cascade,
  actor_id uuid
    references public.profiles(id)
    on delete set null,
  action text not null,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index if not exists idx_lease_lifecycle_logs_lease_id
  on public.lease_lifecycle_logs(lease_id, created_at desc);

alter table public.lease_lifecycle_logs disable row level security;
grant select, insert
  on table public.lease_lifecycle_logs
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 5. INTERNAL HELPER: generate payment schedule for a lease (reused on renewal)
-- ----------------------------------------------------------------------------
create or replace function public.generate_lease_payment_schedule(
  p_lease_id uuid
)
returns void
language plpgsql
as $$
declare
  v_lease record;
  v_interval_months integer;
  v_regular_amount numeric(12,2);
  v_last_amount numeric(12,2);
  v_due_date date;
  i integer;
begin
  select *
  into v_lease
  from public.leases
  where id = p_lease_id
    and deleted_at is null;

  if not found then
    raise exception 'Lease not found';
  end if;

  -- Guard against duplicate payment generation
  if exists (
    select 1
    from public.payments
    where lease_id = p_lease_id
      and deleted_at is null
  ) then
    return;
  end if;

  case v_lease.payment_frequency
    when 'monthly'     then v_interval_months := 1;
    when 'quarterly'   then v_interval_months := 3;
    when 'semi_annual' then v_interval_months := 6;
    when 'annual'      then v_interval_months := 12;
    else
      raise exception 'Invalid payment frequency: %', v_lease.payment_frequency;
  end case;

  if coalesce(v_lease.security_deposit, 0) > 0 then
    insert into public.payments (
      payment_number,
      lease_id,
      due_date,
      amount,
      payment_type,
      status,
      description,
      org_id
    )
    values (
      v_lease.lease_number || '-SEC',
      v_lease.id,
      v_lease.start_date,
      v_lease.security_deposit,
      'cheque',
      'draft',
      'Security Deposit',
      v_lease.org_id
    );
  end if;

  v_regular_amount := trunc(v_lease.annual_rent / v_lease.number_of_cheques, 2);
  v_last_amount := v_lease.annual_rent - (v_regular_amount * (v_lease.number_of_cheques - 1));

  for i in 1..v_lease.number_of_cheques loop
    v_due_date := (
      v_lease.start_date +
      ((i - 1) * v_interval_months * interval '1 month')
    )::date;

    insert into public.payments (
      payment_number,
      lease_id,
      due_date,
      amount,
      payment_type,
      status,
      description,
      org_id
    )
    values (
      v_lease.lease_number || '-RENT-' || lpad(i::text, 2, '0'),
      v_lease.id,
      v_due_date,
      case when i = v_lease.number_of_cheques then v_last_amount else v_regular_amount end,
      'cheque',
      'draft',
      'Rent Installment ' || i || ' of ' || v_lease.number_of_cheques,
      v_lease.org_id
    );
  end loop;
end;
$$;

-- ----------------------------------------------------------------------------
-- 6. RPC: initiate_renewal_proposal (Manager sends 90-day proposal)
-- ----------------------------------------------------------------------------
create or replace function public.initiate_renewal_proposal(
  p_lease_id uuid,
  p_manager_id uuid,
  p_proposed_rent numeric,
  p_proposal_notes text default null
)
returns uuid
language plpgsql
as $$
declare
  v_lease record;
  v_deadline date;
  v_renewal_id uuid;
begin
  select *
  into v_lease
  from public.leases
  where id = p_lease_id
    and deleted_at is null
  for update;

  if not found then
    raise exception 'Lease not found';
  end if;

  if v_lease.status <> 'active' then
    raise exception 'Renewal can only be initiated for an active lease';
  end if;

  if coalesce(p_proposed_rent, 0) <= 0 then
    raise exception 'Proposed rent must be greater than zero';
  end if;

  -- Verify resident does not have an unapproved onboarding on this lease
  if exists (
    select 1
    from public.lease_movements lm
    where lm.lease_id = p_lease_id
      and lm.movement_type = 'move_in'
      and lm.status in ('not_started', 'in_progress', 'submitted', 'rejected')
  ) then
    raise exception 'Resident onboarding must be completed before initiating renewal';
  end if;

  if exists (
    select 1
    from public.lease_renewals
    where current_lease_id = p_lease_id
      and status <> 'cancelled'
  ) then
    raise exception 'A renewal workflow already exists for this lease';
  end if;

  v_deadline := (v_lease.end_date - interval '60 days')::date;

  insert into public.lease_renewals (
    org_id,
    current_lease_id,
    unit_id,
    resident_id,
    status,
    current_rent,
    proposed_rent,
    proposal_sent_at,
    proposal_notes,
    confirmation_deadline,
    created_by
  )
  values (
    v_lease.org_id,
    v_lease.id,
    v_lease.unit_id,
    v_lease.resident_id,
    'proposal_sent',
    v_lease.annual_rent,
    p_proposed_rent,
    now(),
    nullif(btrim(coalesce(p_proposal_notes, '')), ''),
    v_deadline,
    p_manager_id
  )
  returning id into v_renewal_id;

  insert into public.lease_lifecycle_logs (org_id, lease_id, actor_id, action, details)
  values (
    v_lease.org_id,
    v_lease.id,
    p_manager_id,
    'renewal_proposal_sent',
    jsonb_build_object(
      'renewal_id', v_renewal_id,
      'current_rent', v_lease.annual_rent,
      'proposed_rent', p_proposed_rent,
      'confirmation_deadline', v_deadline
    )
  );

  return v_renewal_id;
end;
$$;

grant execute on function public.initiate_renewal_proposal(uuid, uuid, numeric, text)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 7. RPC: record_tenant_renewal_decision ('renew' | 'move_out')
-- ----------------------------------------------------------------------------
create or replace function public.record_tenant_renewal_decision(
  p_renewal_id uuid,
  p_resident_id uuid,
  p_decision text,
  p_reason text default null
)
returns void
language plpgsql
as $$
declare
  v_renewal record;
  v_lease record;
  v_outstanding numeric(12,2);
  v_move_out_id uuid;
begin
  if p_decision not in ('renew', 'move_out') then
    raise exception 'Decision must be renew or move_out';
  end if;

  select *
  into v_renewal
  from public.lease_renewals
  where id = p_renewal_id
  for update;

  if not found then
    raise exception 'Renewal record not found';
  end if;

  if v_renewal.status not in ('proposal_sent', 'response_overdue') then
    raise exception 'Tenant decision has already been recorded';
  end if;

  select *
  into v_lease
  from public.leases
  where id = v_renewal.current_lease_id;

  if p_decision = 'renew' then
    update public.lease_renewals
    set
      tenant_decision = 'renew',
      tenant_decided_at = now(),
      status = 'confirmed',
      updated_at = now()
    where id = p_renewal_id;

    insert into public.lease_lifecycle_logs (org_id, lease_id, actor_id, action, details)
    values (
      v_renewal.org_id,
      v_renewal.current_lease_id,
      p_resident_id,
      'renewal_confirmed_by_tenant',
      jsonb_build_object('renewal_id', p_renewal_id)
    );
  else
    update public.lease_renewals
    set
      tenant_decision = 'move_out',
      tenant_decided_at = now(),
      status = 'moved_out',
      updated_at = now()
    where id = p_renewal_id;

    -- Pre-compute unpaid dues on current lease for security deposit settlement
    select coalesce(sum(amount), 0)
    into v_outstanding
    from public.payments
    where lease_id = v_renewal.current_lease_id
      and deleted_at is null
      and status in ('draft', 'pending', 'bounced');

    insert into public.lease_move_outs (
      org_id,
      lease_id,
      unit_id,
      resident_id,
      renewal_id,
      status,
      decision_recorded_at,
      reason,
      initiated_by,
      security_deposit_amount,
      outstanding_dues_amount,
      refundable_amount
    )
    values (
      v_renewal.org_id,
      v_renewal.current_lease_id,
      v_renewal.unit_id,
      v_renewal.resident_id,
      p_renewal_id,
      'confirmed',
      now(),
      nullif(btrim(coalesce(p_reason, '')), ''),
      p_resident_id,
      coalesce(v_lease.security_deposit, 0),
      v_outstanding,
      coalesce(v_lease.security_deposit, 0) - v_outstanding
    )
    on conflict do nothing
    returning id into v_move_out_id;

    insert into public.lease_lifecycle_logs (org_id, lease_id, actor_id, action, details)
    values (
      v_renewal.org_id,
      v_renewal.current_lease_id,
      p_resident_id,
      'move_out_confirmed_by_tenant',
      jsonb_build_object(
        'renewal_id', p_renewal_id,
        'move_out_id', v_move_out_id,
        'reason', p_reason
      )
    );
  end if;
end;
$$;

grant execute on function public.record_tenant_renewal_decision(uuid, uuid, text, text)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 8. RPC: prepare_renewal_lease_terms (Manager creates new lease, preserves old)
-- ----------------------------------------------------------------------------
create or replace function public.prepare_renewal_lease_terms(
  p_renewal_id uuid,
  p_manager_id uuid,
  p_lease_number text,
  p_start_date date,
  p_end_date date,
  p_annual_rent numeric,
  p_security_deposit numeric,
  p_payment_frequency text,
  p_number_of_cheques integer,
  p_description text default null,
  p_lease_url text default null
)
returns uuid
language plpgsql
as $$
declare
  v_renewal record;
  v_current_lease record;
  v_new_lease_id uuid;
begin
  select *
  into v_renewal
  from public.lease_renewals
  where id = p_renewal_id
  for update;

  if not found then
    raise exception 'Renewal record not found';
  end if;

  if v_renewal.status not in ('confirmed', 'terms_shared') then
    raise exception 'Lease terms can only be prepared after tenant confirms renewal';
  end if;

  select *
  into v_current_lease
  from public.leases
  where id = v_renewal.current_lease_id;

  if p_end_date < p_start_date then
    raise exception 'End date must be on or after start date';
  end if;

  if p_start_date <= v_current_lease.end_date then
    raise exception 'New lease start date must be after current lease expiry date (%)', v_current_lease.end_date;
  end if;

  if v_renewal.new_lease_id is null then
    -- Create a brand-new lease record linked to previous_lease_id; NEVER overwrite existing lease
    insert into public.leases (
      org_id,
      lease_number,
      unit_id,
      resident_id,
      previous_lease_id,
      start_date,
      end_date,
      annual_rent,
      security_deposit,
      payment_frequency,
      number_of_cheques,
      status,
      description,
      lease_url
    )
    values (
      v_renewal.org_id,
      btrim(p_lease_number),
      v_renewal.unit_id,
      v_renewal.resident_id,
      v_renewal.current_lease_id,
      p_start_date,
      p_end_date,
      p_annual_rent,
      coalesce(p_security_deposit, 0),
      p_payment_frequency,
      p_number_of_cheques,
      'draft',
      nullif(btrim(coalesce(p_description, '')), ''),
      nullif(btrim(coalesce(p_lease_url, '')), '')
    )
    returning id into v_new_lease_id;
  else
    v_new_lease_id := v_renewal.new_lease_id;

    update public.leases
    set
      start_date = p_start_date,
      end_date = p_end_date,
      annual_rent = p_annual_rent,
      security_deposit = coalesce(p_security_deposit, 0),
      payment_frequency = p_payment_frequency,
      number_of_cheques = p_number_of_cheques,
      description = nullif(btrim(coalesce(p_description, '')), ''),
      lease_url = coalesce(nullif(btrim(coalesce(p_lease_url, '')), ''), lease_url),
      updated_at = now()
    where id = v_new_lease_id
      and status = 'draft';
  end if;

  update public.lease_renewals
  set
    new_lease_id = v_new_lease_id,
    proposed_rent = p_annual_rent,
    status = 'terms_shared',
    updated_at = now()
  where id = p_renewal_id;

  insert into public.lease_lifecycle_logs (org_id, lease_id, actor_id, action, details)
  values (
    v_renewal.org_id,
    v_renewal.current_lease_id,
    p_manager_id,
    'renewal_terms_shared',
    jsonb_build_object(
      'renewal_id', p_renewal_id,
      'new_lease_id', v_new_lease_id,
      'start_date', p_start_date,
      'end_date', p_end_date,
      'annual_rent', p_annual_rent
    )
  );

  return v_new_lease_id;
end;
$$;

grant execute on function public.prepare_renewal_lease_terms(
  uuid, uuid, text, date, date, numeric, numeric, text, integer, text, text
) to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 9. RPC: submit_tenant_renewal_acceptance (Acceptance + Cheque Details)
-- ----------------------------------------------------------------------------
create or replace function public.submit_tenant_renewal_acceptance(
  p_renewal_id uuid,
  p_resident_id uuid,
  p_cheque_number text,
  p_cheque_bank_name text,
  p_cheque_date date,
  p_cheque_amount numeric,
  p_cheque_copy_path text default null
)
returns void
language plpgsql
as $$
declare
  v_renewal record;
begin
  select *
  into v_renewal
  from public.lease_renewals
  where id = p_renewal_id
  for update;

  if not found then
    raise exception 'Renewal record not found';
  end if;

  if v_renewal.status <> 'terms_shared' then
    raise exception 'Renewal terms are not ready for tenant acceptance';
  end if;

  if btrim(coalesce(p_cheque_number, '')) = ''
     or btrim(coalesce(p_cheque_bank_name, '')) = ''
     or p_cheque_date is null
     or coalesce(p_cheque_amount, 0) <= 0 then
    raise exception 'Valid cheque number, bank name, date, and amount are required';
  end if;

  update public.lease_renewals
  set
    terms_accepted_at = now(),
    payment_terms_accepted_at = now(),
    rules_accepted_at = now(),
    cheque_number = btrim(p_cheque_number),
    cheque_bank_name = btrim(p_cheque_bank_name),
    cheque_date = p_cheque_date,
    cheque_amount = p_cheque_amount,
    cheque_copy_path = nullif(btrim(coalesce(p_cheque_copy_path, '')), ''),
    cheque_submitted_at = now(),
    status = 'tenant_accepted',
    updated_at = now()
  where id = p_renewal_id;

  insert into public.lease_lifecycle_logs (org_id, lease_id, actor_id, action, details)
  values (
    v_renewal.org_id,
    v_renewal.current_lease_id,
    p_resident_id,
    'renewal_accepted_by_tenant',
    jsonb_build_object(
      'renewal_id', p_renewal_id,
      'new_lease_id', v_renewal.new_lease_id,
      'cheque_number', btrim(p_cheque_number),
      'cheque_amount', p_cheque_amount
    )
  );
end;
$$;

grant execute on function public.submit_tenant_renewal_acceptance(
  uuid, uuid, text, text, date, numeric, text
) to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 10. RPC: activate_renewal_lease
--     Generates payment schedule on new_lease_id.
--     - If start_date <= today OR p_activate_immediately = true:
--         closes previous lease ('expired') and activates new lease ('active').
--     - Otherwise:
--         keeps previous lease 'active' until expiry and sets new lease 'scheduled'.
-- ----------------------------------------------------------------------------
create or replace function public.activate_renewal_lease(
  p_renewal_id uuid,
  p_manager_id uuid,
  p_activate_immediately boolean default false
)
returns text
language plpgsql
as $$
declare
  v_renewal record;
  v_new_lease record;
  v_today date := (now() at time zone 'Asia/Dubai')::date;
  v_resulting_status text;
begin
  select *
  into v_renewal
  from public.lease_renewals
  where id = p_renewal_id
  for update;

  if not found then
    raise exception 'Renewal record not found';
  end if;

  if v_renewal.status <> 'tenant_accepted' then
    raise exception 'Tenant must accept terms and submit cheque before activation';
  end if;

  if v_renewal.new_lease_id is null then
    raise exception 'New renewal lease record is missing';
  end if;

  select *
  into v_new_lease
  from public.leases
  where id = v_renewal.new_lease_id
    and deleted_at is null
  for update;

  if not found then
    raise exception 'New renewal lease not found';
  end if;

  -- Generate payment schedule on the new lease
  perform public.generate_lease_payment_schedule(v_new_lease.id);

  -- Attach submitted cheque details to the first rent installment if available
  if v_renewal.cheque_number is not null then
    update public.payments
    set
      cheque_number = v_renewal.cheque_number,
      bank_name = v_renewal.cheque_bank_name,
      cheque_date = v_renewal.cheque_date,
      cheque_amount = v_renewal.cheque_amount,
      cheque_copy_path = v_renewal.cheque_copy_path,
      cheque_submitted_at = v_renewal.cheque_submitted_at,
      status = 'pending',
      updated_at = now()
    where id = (
      select id
      from public.payments
      where lease_id = v_new_lease.id
        and deleted_at is null
        and payment_number like '%-RENT-01'
      limit 1
    );
  end if;

  if p_activate_immediately or v_new_lease.start_date <= v_today then
    -- Close previous lease first so unique active-lease index stays satisfied
    update public.leases
    set
      status = 'expired',
      updated_at = now()
    where id = v_renewal.current_lease_id;

    update public.leases
    set
      status = 'active',
      updated_at = now()
    where id = v_new_lease.id;

    v_resulting_status := 'active';
  else
    -- Keep existing lease active until expiry; schedule new lease for auto rollover
    update public.leases
    set
      status = 'scheduled',
      updated_at = now()
    where id = v_new_lease.id;

    v_resulting_status := 'scheduled';
  end if;

  update public.lease_renewals
  set
    status = 'completed',
    completed_at = now(),
    updated_at = now()
  where id = p_renewal_id;

  insert into public.lease_lifecycle_logs (org_id, lease_id, actor_id, action, details)
  values (
    v_renewal.org_id,
    v_renewal.current_lease_id,
    p_manager_id,
    'renewal_lease_' || v_resulting_status,
    jsonb_build_object(
      'renewal_id', p_renewal_id,
      'new_lease_id', v_new_lease.id,
      'new_lease_status', v_resulting_status,
      'activated_immediately', p_activate_immediately
    )
  );

  return v_resulting_status;
end;
$$;

grant execute on function public.activate_renewal_lease(uuid, uuid, boolean)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 11. RPC: initiate_move_out_directly (Manager or Resident initiates move-out)
-- ----------------------------------------------------------------------------
create or replace function public.initiate_move_out_directly(
  p_lease_id uuid,
  p_actor_id uuid,
  p_reason text default null
)
returns uuid
language plpgsql
as $$
declare
  v_lease record;
  v_outstanding numeric(12,2);
  v_move_out_id uuid;
begin
  select *
  into v_lease
  from public.leases
  where id = p_lease_id
    and deleted_at is null
  for update;

  if not found then
    raise exception 'Lease not found';
  end if;

  if v_lease.status <> 'active' then
    raise exception 'Move-out can only be initiated for an active lease';
  end if;

  if exists (
    select 1
    from public.lease_move_outs
    where lease_id = p_lease_id
      and status <> 'cancelled'
  ) then
    raise exception 'A move-out record already exists for this lease';
  end if;

  select coalesce(sum(amount), 0)
  into v_outstanding
  from public.payments
  where lease_id = p_lease_id
    and deleted_at is null
    and status in ('draft', 'pending', 'bounced');

  insert into public.lease_move_outs (
    org_id,
    lease_id,
    unit_id,
    resident_id,
    status,
    decision_recorded_at,
    reason,
    initiated_by,
    security_deposit_amount,
    outstanding_dues_amount,
    refundable_amount
  )
  values (
    v_lease.org_id,
    v_lease.id,
    v_lease.unit_id,
    v_lease.resident_id,
    'confirmed',
    now(),
    nullif(btrim(coalesce(p_reason, '')), ''),
    p_actor_id,
    coalesce(v_lease.security_deposit, 0),
    v_outstanding,
    coalesce(v_lease.security_deposit, 0) - v_outstanding
  )
  returning id into v_move_out_id;

  -- Cancel any open renewal proposal if move-out was chosen directly
  update public.lease_renewals
  set
    status = 'moved_out',
    tenant_decision = 'move_out',
    tenant_decided_at = coalesce(tenant_decided_at, now()),
    updated_at = now()
  where current_lease_id = p_lease_id
    and status in ('proposal_sent', 'response_overdue', 'confirmed');

  insert into public.lease_lifecycle_logs (org_id, lease_id, actor_id, action, details)
  values (
    v_lease.org_id,
    v_lease.id,
    p_actor_id,
    'move_out_initiated',
    jsonb_build_object('move_out_id', v_move_out_id, 'reason', p_reason)
  );

  return v_move_out_id;
end;
$$;

grant execute on function public.initiate_move_out_directly(uuid, uuid, text)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 12. RPC: complete_move_out_and_close_lease
--     Requires inspection completed + deposit settlement approved/processed.
--     Closes lease, releases unit, and preserves all history.
-- ----------------------------------------------------------------------------
create or replace function public.complete_move_out_and_close_lease(
  p_move_out_id uuid,
  p_manager_id uuid
)
returns void
language plpgsql
as $$
declare
  v_move_out record;
  v_lease record;
  v_today date := (now() at time zone 'Asia/Dubai')::date;
  v_close_status text;
begin
  select *
  into v_move_out
  from public.lease_move_outs
  where id = p_move_out_id
  for update;

  if not found then
    raise exception 'Move-out record not found';
  end if;

  if v_move_out.status = 'completed' then
    raise exception 'Move-out is already completed';
  end if;

  if v_move_out.inspection_completed_at is null then
    raise exception 'Property inspection must be completed before closing the lease';
  end if;

  if v_move_out.refund_status not in ('approved', 'processed') then
    raise exception 'Security deposit settlement must be approved before closing the lease';
  end if;

  select *
  into v_lease
  from public.leases
  where id = v_move_out.lease_id
  for update;

  v_close_status := case
    when v_today >= v_lease.end_date then 'expired'
    else 'terminated'
  end;

  update public.lease_move_outs
  set
    status = 'completed',
    closed_at = now(),
    closed_by = p_manager_id,
    updated_at = now()
  where id = p_move_out_id;

  update public.leases
  set
    status = v_close_status,
    updated_at = now()
  where id = v_move_out.lease_id;

  -- Release unit for future allocation if no other active/scheduled lease exists
  if not exists (
    select 1
    from public.leases
    where unit_id = v_move_out.unit_id
      and id <> v_move_out.lease_id
      and status in ('active', 'awaiting_move_in', 'scheduled')
      and deleted_at is null
  ) then
    update public.units
    set
      status = 'vacant',
      updated_at = now()
    where id = v_move_out.unit_id;
  end if;

  insert into public.lease_lifecycle_logs (org_id, lease_id, actor_id, action, details)
  values (
    v_move_out.org_id,
    v_move_out.lease_id,
    p_manager_id,
    'move_out_completed_lease_closed',
    jsonb_build_object(
      'move_out_id', p_move_out_id,
      'closed_lease_status', v_close_status,
      'refundable_amount', v_move_out.refundable_amount,
      'refund_reference', v_move_out.refund_reference
    )
  );
end;
$$;

grant execute on function public.complete_move_out_and_close_lease(uuid, uuid)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 13. SCHEDULER RPC: process_lease_expiry_milestones (Idempotent & Timezone-aware)
--     Safe to run daily via pg_cron or Edge Function cron without duplicates.
-- ----------------------------------------------------------------------------
create or replace function public.process_lease_expiry_milestones(
  p_timezone text default 'Asia/Dubai'
)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  v_today date := (now() at time zone p_timezone)::date;
  v_130_count integer := 0;
  v_90_count integer := 0;
  v_overdue_count integer := 0;
  v_rolled_over integer := 0;
  v_sched record;
begin
  -- A. 130-day renewal initiation notifications (manager)
  with inserted_130 as (
    insert into public.lease_renewal_notifications (
      org_id, lease_id, resident_id, milestone, recipient_role, message
    )
    select
      l.org_id,
      l.id,
      l.resident_id,
      '130_days',
      'manager',
      'Lease expiry approaching: The lease agreement for ' || p.name ||
        ' in ' || u.name || ' expires in ' ||
        greatest((l.end_date - v_today), 0) ||
        ' days. Please initiate the renewal process.'
    from public.leases l
    join public.profiles p on p.id = l.resident_id
    join public.units u on u.id = l.unit_id
    where l.status = 'active'
      and l.deleted_at is null
      and (l.end_date - v_today) between 0 and 130
      and not exists (
        select 1 from public.lease_renewals r
        where r.current_lease_id = l.id
          and r.status in ('completed', 'moved_out')
      )
    on conflict (lease_id, milestone) do nothing
    returning id
  )
  select count(*) into v_130_count from inserted_130;

  -- B. 90-day renewal proposal reminder (manager)
  with inserted_90 as (
    insert into public.lease_renewal_notifications (
      org_id, lease_id, resident_id, milestone, recipient_role, message
    )
    select
      l.org_id,
      l.id,
      l.resident_id,
      '90_days',
      'manager',
      '90-day renewal communication due for ' || p.name || ' (' || u.name ||
        '). Lease expires on ' || l.end_date::text || '.'
    from public.leases l
    join public.profiles p on p.id = l.resident_id
    join public.units u on u.id = l.unit_id
    where l.status = 'active'
      and l.deleted_at is null
      and (l.end_date - v_today) between 0 and 90
      and not exists (
        select 1 from public.lease_renewals r
        where r.current_lease_id = l.id
          and r.status <> 'cancelled'
      )
    on conflict (lease_id, milestone) do nothing
    returning id
  )
  select count(*) into v_90_count from inserted_90;

  -- C. 60-day tenant confirmation deadline -> flag unanswered renewals as overdue
  with flagged as (
    update public.lease_renewals r
    set
      status = 'response_overdue',
      updated_at = now()
    where r.status = 'proposal_sent'
      and r.tenant_decision is null
      and v_today > r.confirmation_deadline
    returning r.org_id, r.current_lease_id, r.resident_id
  ),
  inserted_overdue as (
    insert into public.lease_renewal_notifications (
      org_id, lease_id, resident_id, milestone, recipient_role, message
    )
    select
      f.org_id,
      f.current_lease_id,
      f.resident_id,
      '60_days_overdue',
      'manager',
      'Tenant confirmation overdue for lease renewal. Please follow up with the resident.'
    from flagged f
    on conflict (lease_id, milestone) do nothing
    returning id
  )
  select count(*) into v_overdue_count from inserted_overdue;

  -- D. Auto-rollover scheduled renewal leases whose start_date <= today
  for v_sched in
    select l.id as new_lease_id, l.previous_lease_id, l.org_id
    from public.leases l
    where l.status = 'scheduled'
      and l.deleted_at is null
      and l.start_date <= v_today
  loop
    if v_sched.previous_lease_id is not null then
      update public.leases
      set status = 'expired', updated_at = now()
      where id = v_sched.previous_lease_id
        and status = 'active';
    end if;

    update public.leases
    set status = 'active', updated_at = now()
    where id = v_sched.new_lease_id;

    insert into public.lease_lifecycle_logs (org_id, lease_id, action, details)
    values (
      v_sched.org_id,
      v_sched.new_lease_id,
      'scheduled_renewal_auto_activated',
      jsonb_build_object(
        'previous_lease_id', v_sched.previous_lease_id,
        'activated_on', v_today
      )
    );

    v_rolled_over := v_rolled_over + 1;
  end loop;

  return jsonb_build_object(
    'run_date', v_today,
    'timezone', p_timezone,
    'notified_130_days', v_130_count,
    'notified_90_days', v_90_count,
    'flagged_60_days_overdue', v_overdue_count,
    'auto_activated_renewals', v_rolled_over
  );
end;
$$;

grant execute on function public.process_lease_expiry_milestones(text)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 14. UPDATE VIEW: resident_list_view
--     Adds current_lease_id, current_lease_end_date, days_to_expiry,
--     active_renewal_id, active_renewal_status, active_move_out_id,
--     active_move_out_status so Resident Card shows red expiry & renewal warnings.
-- ----------------------------------------------------------------------------
drop view if exists public.resident_list_view;

create view public.resident_list_view
with (security_invoker = true)
as
select
  p.org_id,
  p.name as resident_name,
  p.created_at as resident_created_at,

  jsonb_build_object(
    'id', p.id,
    'org_id', p.org_id,
    'name', p.name,
    'email', p.email,
    'phone', p.phone,
    'role', p.role,
    'created_at', p.created_at,
    'updated_at', p.updated_at,
    'deleted_at', p.deleted_at
  ) as profile,

  jsonb_build_object(
    'profile_id', pd.profile_id,
    'first_name', coalesce(pd.first_name, ''),
    'last_name', coalesce(pd.last_name, ''),
    'nickname', pd.nickname,
    'emirates_id', pd.emirates_id,
    'emirates_id_doc_path', pd.emirates_id_doc_path,
    'passport_doc_path', pd.passport_doc_path,
    'visa_doc_path', pd.visa_doc_path,
    'invite_accepted_at', pd.invite_accepted_at,
    'created_at', pd.created_at,
    'updated_at', pd.updated_at
  ) as profile_details,

  -- Resident lifecycle status: invited | onboarding | current | exited
  case
    when latest_lease.status = 'active'
         and latest_lease.end_date >= current_date
      then 'current'

    when latest_lease.status in ('expired', 'terminated')
         or (
           latest_lease.status = 'active'
           and latest_lease.end_date < current_date
         )
      then 'exited'

    when latest_lease.status = 'awaiting_move_in'
         and latest_move_in.status in ('in_progress', 'submitted', 'rejected')
      then 'onboarding'

    else 'invited'
  end as resident_status,

  -- Selection mode sorting priority (invited -> onboarding -> exited -> current)
  case
    when latest_lease.status = 'active'
         and latest_lease.end_date >= current_date
      then 4

    when latest_lease.status in ('expired', 'terminated')
         or (
           latest_lease.status = 'active'
           and latest_lease.end_date < current_date
         )
      then 3

    when latest_lease.status = 'awaiting_move_in'
         and latest_move_in.status in ('in_progress', 'submitted', 'rejected')
      then 2

    else 1
  end as resident_status_priority,

  latest_lease.id as latest_lease_id,
  latest_lease.status as latest_lease_status,
  latest_move_in.id as latest_move_in_id,
  latest_move_in.status as latest_move_in_status,

  -- Current unit, community & expiry details for warnings
  current_lease.id as current_lease_id,
  current_lease.end_date as current_lease_end_date,
  case
    when current_lease.end_date is not null
      then (current_lease.end_date - current_date)::integer
    else null
  end as days_to_expiry,
  current_lease.unit_id as current_unit_id,
  current_lease.unit_name as current_unit_name,
  current_lease.community_id as community_id,
  current_lease.community_name as community_name,

  -- Renewal & Move-Out workflow state (separate from core lease status)
  active_renewal.id as active_renewal_id,
  active_renewal.status as active_renewal_status,
  active_move_out.id as active_move_out_id,
  active_move_out.status as active_move_out_status

from public.profiles p

left join public.profile_details pd
  on pd.profile_id = p.id

left join lateral (
  select
    l.id,
    l.status,
    l.start_date,
    l.end_date
  from public.leases l
  where l.resident_id = p.id
    and l.deleted_at is null
  order by
    case l.status
      when 'active' then 1
      when 'scheduled' then 2
      when 'awaiting_move_in' then 3
      when 'draft' then 4
      else 5
    end,
    l.created_at desc
  limit 1
) latest_lease on true

left join lateral (
  select
    lm.id,
    lm.status
  from public.lease_movements lm
  where lm.lease_id = latest_lease.id
    and lm.movement_type = 'move_in'
    and lm.status <> 'cancelled'
  order by lm.created_at desc
  limit 1
) latest_move_in on true

left join lateral (
  select
    l.id,
    l.end_date,
    u.id as unit_id,
    u.name as unit_name,
    c.id as community_id,
    c.name as community_name
  from public.leases l
  join public.units u
    on u.id = l.unit_id
   and u.deleted_at is null
  join public.communities c
    on c.id = u.community_id
   and c.deleted_at is null
  where l.resident_id = p.id
    and l.deleted_at is null
    and l.status in ('active', 'awaiting_move_in')
  order by
    case l.status when 'active' then 1 else 2 end,
    l.start_date desc,
    l.created_at desc
  limit 1
) current_lease on true

left join lateral (
  select
    r.id,
    case
      when r.status = 'proposal_sent'
           and r.tenant_decision is null
           and current_date > r.confirmation_deadline
        then 'response_overdue'
      else r.status
    end as status
  from public.lease_renewals r
  where r.current_lease_id = current_lease.id
    and r.status <> 'cancelled'
  order by r.created_at desc
  limit 1
) active_renewal on true

left join lateral (
  select
    mo.id,
    mo.status
  from public.lease_move_outs mo
  where mo.lease_id = current_lease.id
    and mo.status <> 'cancelled'
  order by mo.created_at desc
  limit 1
) active_move_out on true

where p.role = 'resident'
  and p.deleted_at is null;

grant select on public.resident_list_view to authenticated;

-- ----------------------------------------------------------------------------
-- 15. UPDATE VIEW: resident_lease_details
--     Adds renewal & move-out workflow columns for Resident dashboard routing.
-- ----------------------------------------------------------------------------
drop view if exists public.resident_lease_details;

create view public.resident_lease_details
with (security_invoker = true)
as
select
  l.id as lease_id,
  l.lease_number,
  l.resident_id,
  l.previous_lease_id,
  l.status as lease_status,
  l.start_date,
  l.end_date,
  l.annual_rent,
  l.security_deposit,
  l.payment_frequency,
  l.number_of_cheques,
  l.description as lease_description,
  l.lease_url,

  u.id as unit_id,
  u.name as unit_name,

  c.id as community_id,
  c.name as community_name,

  mi.id as move_in_id,
  mi.status as move_in_status,
  mi.manager_rejection_reason,
  mi.onboarding_submitted_at,
  mi.preferred_move_in_at,
  mi.move_in_details_submitted_at,

  -- Renewal workflow state on this lease
  ren.id as active_renewal_id,
  ren.status as active_renewal_status,
  ren.proposed_rent as renewal_proposed_rent,
  ren.confirmation_deadline as renewal_confirmation_deadline,
  ren.new_lease_id as renewal_new_lease_id,

  -- Move-out workflow state on this lease
  mo.id as active_move_out_id,
  mo.status as active_move_out_status

from public.leases l
inner join public.units u
  on u.id = l.unit_id
inner join public.communities c
  on c.id = u.community_id
left join lateral (
  select
    lm.id,
    lm.status,
    lm.manager_rejection_reason,
    lm.onboarding_submitted_at,
    lm.preferred_move_in_at,
    lm.move_in_details_submitted_at
  from public.lease_movements lm
  where lm.lease_id = l.id
    and lm.movement_type = 'move_in'
    and lm.status <> 'cancelled'
  order by lm.created_at desc
  limit 1
) mi on true
left join lateral (
  select
    r.id,
    case
      when r.status = 'proposal_sent'
           and r.tenant_decision is null
           and current_date > r.confirmation_deadline
        then 'response_overdue'
      else r.status
    end as status,
    r.proposed_rent,
    r.confirmation_deadline,
    r.new_lease_id
  from public.lease_renewals r
  where r.current_lease_id = l.id
    and r.status <> 'cancelled'
  order by r.created_at desc
  limit 1
) ren on true
left join lateral (
  select
    m.id,
    m.status
  from public.lease_move_outs m
  where m.lease_id = l.id
    and m.status <> 'cancelled'
  order by m.created_at desc
  limit 1
) mo on true

where
  l.deleted_at is null
  and u.deleted_at is null
  and c.deleted_at is null;

grant select on public.resident_lease_details to authenticated;

-- ----------------------------------------------------------------------------
-- 16. UPDATE FUNCTION: get_recent_activities
--     Adds 130-day lease expiry approaching notifications, 90-day proposal
--     reminders, and 60-day overdue tenant confirmation alerts.
-- ----------------------------------------------------------------------------
create or replace function public.get_recent_activities(
  p_limit integer default 30
)
returns table (
  activity_type text,
  title text,
  description text,
  activity_at timestamptz,
  due_date date,
  reference_id uuid,
  unit_name text,
  community_name text,
  status text
)
language sql
stable
security invoker
set search_path = ''
as $function$

with activities as (

  -- 1. Overdue and upcoming rent payments
  select
    case
      when p.due_date < current_date then 'payment_overdue'
      else 'payment_due'
    end as activity_type,
    case
      when p.due_date < current_date then 'Rent payment overdue'
      else 'Rent payment due soon'
    end as title,
    'Payment ' || p.payment_number || ' · ' || p.amount::text as description,
    p.due_date::timestamptz as activity_at,
    p.due_date,
    p.id as reference_id,
    u.name as unit_name,
    c.name as community_name,
    p.status
  from public.payments p
  join public.leases l on l.id = p.lease_id
  join public.units u on u.id = l.unit_id
  join public.communities c on c.id = u.community_id
  where c.org_id = public.my_org_id()
    and c.deleted_at is null
    and u.deleted_at is null
    and l.deleted_at is null
    and p.deleted_at is null
    and p.status in ('pending', 'overdue')
    and p.due_date <= current_date + 30

  union all

  -- 2. Maintenance requests awaiting manager review
  select
    'maintenance_pending',
    'Maintenance request awaiting review',
    m.issue_title,
    m.created_at,
    null::date,
    m.id,
    u.name,
    c.name,
    m.status
  from public.maintenance_requests m
  join public.units u on u.id = m.unit_id
  join public.communities c on c.id = u.community_id
  where m.org_id = public.my_org_id()
    and c.deleted_at is null
    and u.deleted_at is null
    and m.status = 'pending_review'

  union all

  -- 3. Recent maintenance updates
  select
    'maintenance_update',
    'Maintenance status updated',
    m.issue_title || ' · ' || mu.status || ' · ' || mu.note,
    mu.created_at,
    null::date,
    m.id,
    u.name,
    c.name,
    mu.status
  from public.maintenance_updates mu
  join public.maintenance_requests m on m.id = mu.maintenance_request_id
  join public.units u on u.id = m.unit_id
  join public.communities c on c.id = u.community_id
  where m.org_id = public.my_org_id()
    and c.deleted_at is null
    and u.deleted_at is null
    and mu.created_at >= now() - interval '7 days'

  union all

  -- 4. Visitor requests awaiting approval
  select
    'visitor_pending',
    'Visitor awaiting approval',
    v.name || ' · ' || v.visit_type,
    v.created_at,
    v.visit_start_at::date,
    v.id,
    coalesce(u.name, 'No unit'),
    c.name,
    v.status
  from public.visitor v
  left join public.units u on u.id = v.unit_id
  left join public.communities c on c.id = u.community_id
  where v.org_id = public.my_org_id()
    and v.status = 'pending'
    and v.visit_start_at >= now() - interval '1 day'
    and v.visit_start_at <= now() + interval '30 days'

  union all

  -- 5. Lease expiry approaching (130-day renewal initiation window)
  select
    'lease_expiring',
    'Lease expiry approaching',
    'The lease agreement for ' || pr.name || ' in ' || u.name ||
      ' expires in ' || greatest((l.end_date - current_date), 0)::text ||
      ' days (' || l.end_date::text || '). Please initiate the renewal process.',
    l.end_date::timestamptz,
    l.end_date,
    l.id,
    u.name,
    c.name,
    case
      when (l.end_date - current_date) <= 90 then 'pending_review'
      else 'upcoming'
    end
  from public.leases l
  join public.profiles pr on pr.id = l.resident_id
  join public.units u on u.id = l.unit_id
  join public.communities c on c.id = u.community_id
  where c.org_id = public.my_org_id()
    and c.deleted_at is null
    and u.deleted_at is null
    and l.deleted_at is null
    and l.status = 'active'
    and l.end_date >= current_date
    and l.end_date <= current_date + 130
    and not exists (
      select 1
      from public.lease_renewals r
      where r.current_lease_id = l.id
        and r.status <> 'cancelled'
    )
    and not exists (
      select 1
      from public.lease_move_outs mo
      where mo.lease_id = l.id
        and mo.status <> 'cancelled'
    )

  union all

  -- 6. Tenant renewal confirmation overdue (past 60-day deadline)
  select
    'renewal_overdue',
    'Tenant renewal response overdue',
    pr.name || ' (' || u.name || ') has not responded by the confirmation deadline (' ||
      r.confirmation_deadline::text || '). Follow up required.',
    r.confirmation_deadline::timestamptz,
    r.confirmation_deadline,
    r.id,
    u.name,
    c.name,
    'overdue'
  from public.lease_renewals r
  join public.leases l on l.id = r.current_lease_id
  join public.profiles pr on pr.id = r.resident_id
  join public.units u on u.id = r.unit_id
  join public.communities c on c.id = u.community_id
  where r.org_id = public.my_org_id()
    and c.deleted_at is null
    and u.deleted_at is null
    and l.deleted_at is null
    and (
      r.status = 'response_overdue'
      or (
        r.status = 'proposal_sent'
        and r.tenant_decision is null
        and current_date > r.confirmation_deadline
      )
    )

  union all

  -- 7. Renewal awaiting manager action (tenant confirmed or accepted terms)
  select
    'renewal_action',
    case
      when r.status = 'confirmed' then 'Renewal confirmed · Prepare new lease'
      else 'Renewal accepted · Ready to activate'
    end,
    pr.name || ' (' || u.name || ') · Lease ' || l.lease_number,
    r.updated_at,
    l.end_date,
    r.id,
    u.name,
    c.name,
    'pending_review'
  from public.lease_renewals r
  join public.leases l on l.id = r.current_lease_id
  join public.profiles pr on pr.id = r.resident_id
  join public.units u on u.id = r.unit_id
  join public.communities c on c.id = u.community_id
  where r.org_id = public.my_org_id()
    and c.deleted_at is null
    and u.deleted_at is null
    and l.deleted_at is null
    and r.status in ('confirmed', 'tenant_accepted')

  union all

  -- 8. Move-out in progress (inspection or deposit settlement pending)
  select
    'move_out_pending',
    case mo.status
      when 'confirmed' then 'Move-out · Schedule inspection'
      when 'inspected' then 'Move-out · Settle security deposit'
      else 'Move-out · Ready to close lease'
    end,
    pr.name || ' (' || u.name || ') · Lease ' || l.lease_number,
    mo.updated_at,
    l.end_date,
    mo.id,
    u.name,
    c.name,
    'in_progress'
  from public.lease_move_outs mo
  join public.leases l on l.id = mo.lease_id
  join public.profiles pr on pr.id = mo.resident_id
  join public.units u on u.id = mo.unit_id
  join public.communities c on c.id = u.community_id
  where mo.org_id = public.my_org_id()
    and c.deleted_at is null
    and u.deleted_at is null
    and l.deleted_at is null
    and mo.status in ('confirmed', 'inspected', 'settled')

  union all

  -- 9. Lease cheque reminders
  select
    'lease_cheque_reminder',
    'Lease cheque due soon',
    'Lease ' || l.lease_number || ' · Cheque ' || installment.cheque_no ||
      ' of ' || l.number_of_cheques || ' · ' ||
      round(l.annual_rent / l.number_of_cheques, 2)::text,
    installment.due_date::timestamptz - interval '30 days',
    installment.due_date,
    l.id,
    u.name,
    c.name,
    'upcoming'
  from public.leases l
  join public.units u on u.id = l.unit_id
  join public.communities c on c.id = u.community_id
  cross join lateral generate_series(0, l.number_of_cheques - 1) as installment_index(n)
  cross join lateral (
    select
      installment_index.n + 1 as cheque_no,
      (
        l.start_date + (
          installment_index.n *
          case l.payment_frequency
            when 'monthly' then 1
            when 'quarterly' then 3
            when 'semi_annual' then 6
            when 'annual' then 12
          end
        ) * interval '1 month'
      )::date as due_date
  ) installment
  where c.org_id = public.my_org_id()
    and c.deleted_at is null
    and u.deleted_at is null
    and l.deleted_at is null
    and l.status = 'active'
    and l.payment_frequency in ('monthly', 'quarterly', 'semi_annual', 'annual')
    and installment.due_date >= current_date
    and installment.due_date <= current_date + 30
    and not exists (
      select 1
      from public.payments p
      where p.lease_id = l.id
        and p.due_date = installment.due_date
        and p.status = 'paid'
        and p.deleted_at is null
    )
)

select
  a.activity_type,
  a.title,
  a.description,
  a.activity_at,
  a.due_date,
  a.reference_id,
  a.unit_name,
  a.community_name,
  a.status
from activities a
order by a.activity_at asc nulls last
limit least(greatest(coalesce(p_limit, 30), 1), 100);

$function$;
