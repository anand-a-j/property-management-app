-- ============================================================================
-- TENANT ONBOARDING, LEASE ASSIGNMENT & MOVE-IN WORKFLOW MIGRATION
-- ============================================================================
-- Changes:
-- 1. profile_details: identity verification document paths + invite metadata
-- 2. leases: add 'awaiting_move_in' status + prevent double assignment per unit
-- 3. lease_movements: migrate statuses to new move-in lifecycle + logistics cols
-- 4. lease_co_occupants & lease_vehicles: normalized tables
-- 5. RPC functions:
--      - assign_lease_to_unit (draft -> awaiting_move_in + creates move_in row)
--      - approve_move_in_onboarding (submitted -> approved, lease -> active,
--                                    auto-generates payment schedules)
--      - reject_move_in_onboarding (submitted -> rejected with reason)
--      - complete_movement_by_security (approved -> completed; move_out -> terminated)
-- 6. Views updated:
--      - resident_list_view (adds 'invited' + latest move-in metadata)
--      - resident_lease_details (includes move-in status & rejection reason)
--      - security_lease_movements_view (includes vehicles, co-occupants, schedule)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. PROFILE DETAILS: identity document paths & future OTP invite readiness
-- ----------------------------------------------------------------------------
alter table public.profile_details
  add column if not exists emirates_id_doc_path text,
  add column if not exists passport_doc_path text,
  add column if not exists visa_doc_path text,
  add column if not exists invite_accepted_at timestamptz;

-- ----------------------------------------------------------------------------
-- 2. LEASES: add 'awaiting_move_in' status & protect unit from double-booking
-- ----------------------------------------------------------------------------
alter table public.leases
  drop constraint if exists leases_status_check;

alter table public.leases
  add constraint leases_status_check
  check (
    status in (
      'draft',
      'awaiting_move_in',
      'active',
      'expired',
      'terminated',
      'cancelled'
    )
  );

drop index if exists public.idx_one_active_lease_per_unit;

create unique index idx_one_active_lease_per_unit
  on public.leases(unit_id)
  where status in ('awaiting_move_in', 'active')
    and deleted_at is null;

-- ----------------------------------------------------------------------------
-- 3. LEASE MOVEMENTS: migrate existing statuses & add onboarding/logistics cols
-- ----------------------------------------------------------------------------
alter table public.lease_movements
  drop constraint if exists lease_movements_status_check,
  drop constraint if exists lease_movements_manager_rejection_reason,
  drop constraint if exists lease_movements_security_rejection_reason;

-- Safely migrate any existing rows from legacy statuses to the new workflow
update public.lease_movements
set status = case status
  when 'pending_manager'   then 'submitted'
  when 'manager_rejected'  then 'rejected'
  when 'pending_security'  then 'approved'
  when 'security_rejected' then 'rejected'
  else status
end
where status in (
  'pending_manager',
  'manager_rejected',
  'pending_security',
  'security_rejected'
);

alter table public.lease_movements
  alter column status set default 'not_started';

alter table public.lease_movements
  add column if not exists invited_at timestamptz,
  add column if not exists onboarding_submitted_at timestamptz,
  add column if not exists lease_reviewed_at timestamptz,
  add column if not exists rules_accepted boolean not null default false,
  add column if not exists has_vehicle boolean not null default false,
  add column if not exists access_cards_count integer,
  add column if not exists preferred_move_in_at timestamptz,
  add column if not exists move_in_details_submitted_at timestamptz;

alter table public.lease_movements
  add constraint lease_movements_status_check
  check (
    status in (
      'not_started',
      'in_progress',
      'submitted',
      'approved',
      'rejected',
      'completed',
      'cancelled'
    )
  );

alter table public.lease_movements
  add constraint lease_movements_rejection_reason_check
  check (
    status <> 'rejected'
    or manager_rejection_reason is not null
    or security_rejection_reason is not null
  );

alter table public.lease_movements
  drop constraint if exists lease_movements_access_cards_count_check;

alter table public.lease_movements
  add constraint lease_movements_access_cards_count_check
  check (access_cards_count is null or access_cards_count >= 0);

drop trigger if exists lease_movements_set_updated_at on public.lease_movements;

create trigger lease_movements_set_updated_at
  before update on public.lease_movements
  for each row
  execute function public.set_updated_at();

-- ----------------------------------------------------------------------------
-- 4. NORMALIZED TABLES: lease_co_occupants & lease_vehicles
-- ----------------------------------------------------------------------------
create table if not exists public.lease_co_occupants (
  id uuid primary key default gen_random_uuid(),
  lease_id uuid not null
    references public.leases(id)
    on delete cascade,
  movement_id uuid
    references public.lease_movements(id)
    on delete cascade,
  name text not null,
  phone text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_lease_co_occupants_lease_id
  on public.lease_co_occupants(lease_id);

create index if not exists idx_lease_co_occupants_movement_id
  on public.lease_co_occupants(movement_id);

drop trigger if exists lease_co_occupants_set_updated_at on public.lease_co_occupants;

create trigger lease_co_occupants_set_updated_at
  before update on public.lease_co_occupants
  for each row
  execute function public.set_updated_at();

alter table public.lease_co_occupants disable row level security;

grant select, insert, update, delete
  on table public.lease_co_occupants
  to authenticated, service_role;

create table if not exists public.lease_vehicles (
  id uuid primary key default gen_random_uuid(),
  lease_id uuid not null
    references public.leases(id)
    on delete cascade,
  movement_id uuid
    references public.lease_movements(id)
    on delete cascade,
  vehicle_type text not null,
  registration_number text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_lease_vehicles_lease_id
  on public.lease_vehicles(lease_id);

create index if not exists idx_lease_vehicles_movement_id
  on public.lease_vehicles(movement_id);

drop trigger if exists lease_vehicles_set_updated_at on public.lease_vehicles;

create trigger lease_vehicles_set_updated_at
  before update on public.lease_vehicles
  for each row
  execute function public.set_updated_at();

alter table public.lease_vehicles disable row level security;

grant select, insert, update, delete
  on table public.lease_vehicles
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 5. RPC: assign_lease_to_unit (Draft -> Awaiting Move-In + Create Move-In)
--    Payment schedules are NO LONGER generated here; they are generated on
--    Manager Approval of tenant onboarding.
-- ----------------------------------------------------------------------------
-- Remove existing function because its return type has changed.
drop function if exists public.assign_lease_to_unit(uuid, uuid);

create or replace function public.assign_lease_to_unit(
  p_lease_id uuid,
  p_unit_id uuid
)
returns uuid
language plpgsql
as $$
declare
  v_lease record;
  v_movement_id uuid;
begin
  -- 1. Fetch and lock lease
  select *
  into v_lease
  from public.leases
  where id = p_lease_id
    and deleted_at is null
  for update;

  if not found then
    raise exception 'Lease not found';
  end if;

  -- 2. Validate lease status
  if v_lease.status <> 'draft' then
    raise exception 'Only draft leases can be assigned to a unit';
  end if;

  -- 3. Validate lease fields before inviting tenant
  if v_lease.number_of_cheques < 1 then
    raise exception 'Number of installments must be at least 1';
  end if;

  if v_lease.annual_rent <= 0 then
    raise exception 'Annual rent must be greater than zero';
  end if;

  if v_lease.start_date is null or v_lease.end_date < v_lease.start_date then
    raise exception 'Invalid lease dates';
  end if;

  -- 4. Ensure target unit does not already have an active or awaiting_move_in lease
  if exists (
    select 1
    from public.leases
    where unit_id = p_unit_id
      and id <> p_lease_id
      and status in ('awaiting_move_in', 'active')
      and deleted_at is null
  ) then
    raise exception 'Unit already has an active or awaiting move-in lease';
  end if;

  -- 5. Move lease to awaiting_move_in
  update public.leases
  set
    unit_id = p_unit_id,
    status = 'awaiting_move_in',
    updated_at = now()
  where id = p_lease_id;

  -- 6. Create initial move_in record (not_started) if one does not already exist
  select id
  into v_movement_id
  from public.lease_movements
  where lease_id = p_lease_id
    and movement_type = 'move_in'
    and status <> 'cancelled'
  order by created_at desc
  limit 1;

  if v_movement_id is null then
    insert into public.lease_movements (
      lease_id,
      movement_type,
      status,
      requested_by,
      requested_at,
      invited_at
    )
    values (
      p_lease_id,
      'move_in',
      'not_started',
      v_lease.resident_id,
      now(),
      now()
    )
    returning id into v_movement_id;
  else
    update public.lease_movements
    set
      invited_at = coalesce(invited_at, now()),
      updated_at = now()
    where id = v_movement_id;
  end if;

  return v_movement_id;
end;
$$;

grant execute on function public.assign_lease_to_unit(uuid, uuid)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 6. RPC: approve_move_in_onboarding
--    Manager approves submitted onboarding -> move-in = 'approved',
--    lease = 'active', and payment schedules are auto-generated.
-- ----------------------------------------------------------------------------
create or replace function public.approve_move_in_onboarding(
  p_movement_id uuid,
  p_manager_id uuid
)
returns void
language plpgsql
as $$
declare
  v_movement record;
  v_lease record;
  v_interval_months integer;
  v_regular_amount numeric(12,2);
  v_last_amount numeric(12,2);
  v_due_date date;
  i integer;
begin
  -- 1. Fetch and lock movement
  select *
  into v_movement
  from public.lease_movements
  where id = p_movement_id
  for update;

  if not found then
    raise exception 'Move-in request not found';
  end if;

  if v_movement.movement_type <> 'move_in' then
    raise exception 'Only move-in onboarding can be approved via this action';
  end if;

  if v_movement.status <> 'submitted' then
    raise exception 'Only submitted onboarding requests can be approved';
  end if;

  -- 2. Fetch and lock lease
  select *
  into v_lease
  from public.leases
  where id = v_movement.lease_id
    and deleted_at is null
  for update;

  if not found then
    raise exception 'Associated lease not found';
  end if;

  if v_lease.status <> 'awaiting_move_in' then
    raise exception 'Lease must be awaiting_move_in to be activated';
  end if;

  -- 3. Validate lease financial & date terms
  if v_lease.number_of_cheques < 1 then
    raise exception 'Number of installments must be at least 1';
  end if;

  if v_lease.annual_rent <= 0 then
    raise exception 'Annual rent must be greater than zero';
  end if;

  if v_lease.start_date is null or v_lease.end_date < v_lease.start_date then
    raise exception 'Invalid lease dates';
  end if;

  case v_lease.payment_frequency
    when 'monthly'     then v_interval_months := 1;
    when 'quarterly'   then v_interval_months := 3;
    when 'semi_annual' then v_interval_months := 6;
    when 'annual'      then v_interval_months := 12;
    else
      raise exception 'Invalid payment frequency: %', v_lease.payment_frequency;
  end case;

  -- 4. Approve move-in onboarding
  update public.lease_movements
  set
    status = 'approved',
    manager_reviewed_by = p_manager_id,
    manager_reviewed_at = now(),
    manager_rejection_reason = null,
    updated_at = now()
  where id = p_movement_id;

  -- 5. Activate lease
  update public.leases
  set
    status = 'active',
    updated_at = now()
  where id = v_lease.id;

  -- 6. Auto-generate payment schedule (guarded against duplicate generation)
  if not exists (
    select 1
    from public.payments
    where lease_id = v_lease.id
      and deleted_at is null
  ) then
    -- Security deposit payment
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

    -- Rent installment payments
    v_regular_amount := trunc(
      v_lease.annual_rent / v_lease.number_of_cheques,
      2
    );

    v_last_amount := v_lease.annual_rent -
      (v_regular_amount * (v_lease.number_of_cheques - 1));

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
        case
          when i = v_lease.number_of_cheques then v_last_amount
          else v_regular_amount
        end,
        'cheque',
        'draft',
        'Rent Installment ' || i || ' of ' || v_lease.number_of_cheques,
        v_lease.org_id
      );
    end loop;
  end if;
end;
$$;

grant execute on function public.approve_move_in_onboarding(uuid, uuid)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 7. RPC: reject_move_in_onboarding
--    Manager rejects / requests changes on submitted onboarding with reason.
--    Lease stays 'awaiting_move_in' so tenant can update and resubmit.
-- ----------------------------------------------------------------------------
create or replace function public.reject_move_in_onboarding(
  p_movement_id uuid,
  p_manager_id uuid,
  p_reason text
)
returns void
language plpgsql
as $$
declare
  v_trimmed_reason text := btrim(coalesce(p_reason, ''));
begin
  if v_trimmed_reason = '' then
    raise exception 'Rejection reason is required';
  end if;

  update public.lease_movements
  set
    status = 'rejected',
    manager_reviewed_by = p_manager_id,
    manager_reviewed_at = now(),
    manager_rejection_reason = v_trimmed_reason,
    updated_at = now()
  where id = p_movement_id
    and status = 'submitted';

  if not found then
    raise exception 'Submitted movement request not found';
  end if;
end;
$$;

grant execute on function public.reject_move_in_onboarding(uuid, uuid, text)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 8. RPC: complete_movement_by_security
--    Security confirms physical move-in (or move-out) -> 'completed'.
--    For move_out, lease is transitioned to 'terminated'.
-- ----------------------------------------------------------------------------
create or replace function public.complete_movement_by_security(
  p_movement_id uuid,
  p_security_id uuid
)
returns void
language plpgsql
as $$
declare
  v_movement record;
begin
  select *
  into v_movement
  from public.lease_movements
  where id = p_movement_id
    and status = 'approved'
  for update;

  if not found then
    raise exception 'Approved movement request not found';
  end if;

  update public.lease_movements
  set
    status = 'completed',
    security_reviewed_by = p_security_id,
    security_reviewed_at = now(),
    completed_at = now(),
    updated_at = now()
  where id = p_movement_id;

  if v_movement.movement_type = 'move_out' then
    update public.leases
    set
      status = 'terminated',
      updated_at = now()
    where id = v_movement.lease_id;
  end if;
end;
$$;

grant execute on function public.complete_movement_by_security(uuid, uuid)
  to authenticated, service_role;

-- ----------------------------------------------------------------------------
-- 9. VIEW: resident_list_view
--    Supports ResidentStatus: invited | onboarding | current | exited
--    Exposes latest_lease_id, latest_lease_status, latest_move_in_id,
--    latest_move_in_status, and profile_details document paths.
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

  -- Latest lease & move-in metadata (for manager review badge & navigation)
  latest_lease.id as latest_lease_id,
  latest_lease.status as latest_lease_status,
  latest_move_in.id as latest_move_in_id,
  latest_move_in.status as latest_move_in_status,

  -- Current unit & community (active or awaiting_move_in lease)
  current_lease.unit_id as current_unit_id,
  current_lease.unit_name as current_unit_name,
  current_lease.community_id as community_id,
  current_lease.community_name as community_name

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
      when 'awaiting_move_in' then 2
      when 'draft' then 3
      else 4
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
    and l.end_date >= current_date
  order by
    case l.status when 'active' then 1 else 2 end,
    l.start_date desc,
    l.created_at desc
  limit 1
) current_lease on true

where p.role = 'resident'
  and p.deleted_at is null;

grant select on public.resident_list_view to authenticated;

-- ----------------------------------------------------------------------------
-- 10. VIEW: resident_lease_details
--     Includes latest move_in info so the resident app knows which screen
--     to show (onboarding tabs, waiting approval, move-in logistics, dashboard)
-- ----------------------------------------------------------------------------
drop view if exists public.resident_lease_details;

create view public.resident_lease_details
with (security_invoker = true)
as
select
  -- Lease
  l.id as lease_id,
  l.lease_number,
  l.resident_id,
  l.status as lease_status,
  l.start_date,
  l.end_date,
  l.annual_rent,
  l.security_deposit,
  l.payment_frequency,
  l.number_of_cheques,
  l.description as lease_description,
  l.lease_url,

  -- Unit
  u.id as unit_id,
  u.name as unit_name,

  -- Community
  c.id as community_id,
  c.name as community_name,

  -- Latest move-in state for this lease
  mi.id as move_in_id,
  mi.status as move_in_status,
  mi.manager_rejection_reason,
  mi.onboarding_submitted_at,
  mi.preferred_move_in_at,
  mi.move_in_details_submitted_at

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

where
  l.deleted_at is null
  and u.deleted_at is null
  and c.deleted_at is null;

grant select on public.resident_lease_details to authenticated;

-- ----------------------------------------------------------------------------
-- 11. VIEW: security_lease_movements_view
--     Exposes move-in logistics (vehicles, access cards, preferred date/time,
--     co-occupants) so Security can review and mark check-in completed.
-- ----------------------------------------------------------------------------
drop view if exists public.security_lease_movements_view;

create view public.security_lease_movements_view
with (security_invoker = true)
as
select
  -- Organization
  c.org_id,

  -- Movement request
  lm.id as movement_id,
  lm.lease_id,
  lm.movement_type,
  lm.status,
  lm.requested_by,
  lm.requested_at,

  -- Move-in logistics
  lm.has_vehicle,
  lm.access_cards_count,
  lm.preferred_move_in_at,
  lm.move_in_details_submitted_at,

  -- Normalized vehicles & co-occupants aggregated for single-query Security UI
  coalesce(
    (
      select jsonb_agg(
        jsonb_build_object(
          'id', lv.id,
          'lease_id', lv.lease_id,
          'movement_id', lv.movement_id,
          'vehicle_type', lv.vehicle_type,
          'registration_number', lv.registration_number,
          'created_at', lv.created_at,
          'updated_at', lv.updated_at
        )
        order by lv.created_at asc
      )
      from public.lease_vehicles lv
      where lv.movement_id = lm.id
    ),
    '[]'::jsonb
  ) as vehicles,

  coalesce(
    (
      select jsonb_agg(
        jsonb_build_object(
          'id', lc.id,
          'lease_id', lc.lease_id,
          'movement_id', lc.movement_id,
          'name', lc.name,
          'phone', lc.phone,
          'created_at', lc.created_at,
          'updated_at', lc.updated_at
        )
        order by lc.created_at asc
      )
      from public.lease_co_occupants lc
      where lc.movement_id = lm.id
    ),
    '[]'::jsonb
  ) as co_occupants,

  -- Manager review
  lm.manager_reviewed_by,
  lm.manager_reviewed_at,
  lm.manager_rejection_reason,

  -- Security review
  lm.security_reviewed_by,
  lm.security_reviewed_at,
  lm.security_rejection_reason,

  -- Completion and audit
  lm.completed_at,
  lm.created_at,
  lm.updated_at,

  -- Lease details
  l.lease_number,
  l.start_date,
  l.end_date,
  l.status as lease_status,

  -- Unit details
  u.id as unit_id,
  u.name as unit_name,

  -- Community details
  c.id as community_id,
  c.name as community_name,

  -- Resident details
  resident.id as resident_id,
  resident.name as resident_name,
  resident.phone as resident_phone,

  -- Requester details
  requester.name as requested_by_name

from public.lease_movements lm
join public.leases l
  on l.id = lm.lease_id
join public.units u
  on u.id = l.unit_id
join public.communities c
  on c.id = u.community_id
join public.profiles resident
  on resident.id = l.resident_id
join public.profiles requester
  on requester.id = lm.requested_by;

grant select on public.security_lease_movements_view to authenticated;
