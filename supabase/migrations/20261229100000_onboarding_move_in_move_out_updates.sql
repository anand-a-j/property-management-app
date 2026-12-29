-- ============================================================================
-- TENANT ONBOARDING, MOVE-IN FINAL APPROVAL & MOVE-OUT INSPECTION UPDATES
-- ============================================================================
-- 1. lease_co_occupants: replace required phone with relationship dropdown value
-- 2. lease_movements: add 'security_approved' status + final manager approval
--    RPC so entire move-in is completed ONLY after manager final approval
-- 3. lease_move_outs: add simplified MVP inspection fields
--    (damage_found, damage_description, all_keys_and_access_items_returned)
--    and allow lease termination once inspection is completed while security
--    deposit return is processed separately on the payments side
-- 4. Update views: security_lease_movements_view, get_recent_activities
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. LEASE CO-OCCUPANTS: Relationship replaces Phone Number
-- ----------------------------------------------------------------------------
alter table public.lease_co_occupants
  add column if not exists relationship text;

alter table public.lease_co_occupants
  alter column phone drop not null;

-- ----------------------------------------------------------------------------
-- 2. LEASE MOVEMENTS: Security check-in -> Final Manager Move-In Approval
-- ----------------------------------------------------------------------------
alter table public.lease_movements
  drop constraint if exists lease_movements_status_check;

alter table public.lease_movements
  add constraint lease_movements_status_check
  check (
    status in (
      'not_started',
      'in_progress',
      'submitted',
      'approved',
      'security_approved',
      'rejected',
      'completed',
      'cancelled'
    )
  );

alter table public.lease_movements
  add column if not exists move_in_final_approved_by uuid
    references public.profiles(id)
    on delete set null,
  add column if not exists move_in_final_approved_at timestamptz;

-- Update Security check-in RPC:
-- For move_in: marks status = 'security_approved' (NOT completed).
-- Entire move-in is completed ONLY after final manager approval.
-- For move_out: blocks lease termination unless move-out inspection is completed.
create or replace function public.complete_movement_by_security(
  p_movement_id uuid,
  p_security_id uuid
)
returns void
language plpgsql
as $$
declare
  v_movement record;
  v_move_out record;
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

  if v_movement.movement_type = 'move_in' then
    if v_movement.move_in_details_submitted_at is null then
      raise exception 'Tenant must submit move-in schedule details before security check-in';
    end if;

    update public.lease_movements
    set
      status = 'security_approved',
      security_reviewed_by = p_security_id,
      security_reviewed_at = now(),
      security_rejection_reason = null,
      updated_at = now()
    where id = p_movement_id;
  else
    -- Ensure move-out inspection has been completed before any move-out completion
    select *
    into v_move_out
    from public.lease_move_outs
    where lease_id = v_movement.lease_id
      and status <> 'cancelled'
    order by created_at desc
    limit 1;

    if v_move_out is null or v_move_out.inspection_completed_at is null then
      raise exception 'Move-out inspection must be completed before approving move-out';
    end if;

    update public.lease_movements
    set
      status = 'completed',
      security_reviewed_by = p_security_id,
      security_reviewed_at = now(),
      completed_at = now(),
      updated_at = now()
    where id = p_movement_id;
  end if;
end;
$$;

grant execute on function public.complete_movement_by_security(uuid, uuid)
  to authenticated, service_role;

-- New RPC: Final Manager Move-In Approval -> completes entire move-in
create or replace function public.complete_move_in_by_manager(
  p_movement_id uuid,
  p_manager_id uuid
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
    and movement_type = 'move_in'
    and status = 'security_approved'
  for update;

  if not found then
    raise exception 'Security-approved move-in request not found';
  end if;

  update public.lease_movements
  set
    status = 'completed',
    move_in_final_approved_by = p_manager_id,
    move_in_final_approved_at = now(),
    completed_at = now(),
    updated_at = now()
  where id = p_movement_id;
end;
$$;

grant execute on function public.complete_move_in_by_manager(uuid, uuid)
  to authenticated, service_role;

-- Update security_lease_movements_view to expose co-occupant relationship
-- and final manager move-in approval audit columns
drop view if exists public.security_lease_movements_view;

create view public.security_lease_movements_view
with (security_invoker = true)
as
select
  c.org_id,
  lm.id as movement_id,
  lm.lease_id,
  lm.movement_type,
  lm.status,
  lm.requested_by,
  lm.requested_at,

  lm.has_vehicle,
  lm.access_cards_count,
  lm.preferred_move_in_at,
  lm.move_in_details_submitted_at,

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
          'relationship', lc.relationship,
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

  lm.manager_reviewed_by,
  lm.manager_reviewed_at,
  lm.manager_rejection_reason,

  lm.security_reviewed_by,
  lm.security_reviewed_at,
  lm.security_rejection_reason,

  lm.move_in_final_approved_by,
  lm.move_in_final_approved_at,

  lm.completed_at,
  lm.created_at,
  lm.updated_at,

  l.lease_number,
  l.start_date,
  l.end_date,
  l.status as lease_status,

  u.id as unit_id,
  u.name as unit_name,

  c.id as community_id,
  c.name as community_name,

  resident.id as resident_id,
  resident.name as resident_name,
  resident.phone as resident_phone,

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

-- ----------------------------------------------------------------------------
-- 3. LEASE MOVE-OUTS: Simplified MVP Inspection & Separate Deposit Return Flow
-- ----------------------------------------------------------------------------
alter table public.lease_move_outs
  add column if not exists damage_found boolean not null default false,
  add column if not exists damage_description text,
  add column if not exists all_keys_and_access_items_returned boolean not null default false;

-- Update complete_move_out_and_close_lease:
-- Requires Move-Out Inspection completed BEFORE manager approves move-out
-- and terminates/closes the lease. Security deposit return & deductions are
-- handled separately on the payments side.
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
    raise exception 'Move-out inspection must be completed before approving move-out and terminating the lease';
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
      'damage_found', v_move_out.damage_found,
      'all_keys_and_access_items_returned', v_move_out.all_keys_and_access_items_returned,
      'refundable_amount', v_move_out.refundable_amount,
      'refund_status', v_move_out.refund_status
    )
  );
end;
$$;

grant execute on function public.complete_move_out_and_close_lease(uuid, uuid)
  to authenticated, service_role;
