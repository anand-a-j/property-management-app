drop view if exists public.resident_list_view;

create view public.resident_list_view
with (security_invoker = true)
as
select
    p.org_id,
    p.name as resident_name,
    p.created_at as resident_created_at,

    -- Main profile information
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

    -- Personal details
    jsonb_build_object(
        'first_name', coalesce(pd.first_name, ''),
        'last_name', coalesce(pd.last_name, ''),
        'nickname', pd.nickname,
        'emirates_id', pd.emirates_id,
        'created_at', pd.created_at,
        'updated_at', pd.updated_at
    ) as profile_details,

    -- Resident status based on latest lease
    case
        when latest_lease.id is null
            then 'onboarding'

        when latest_lease.status = 'active'
             and current_date between latest_lease.start_date
                                  and latest_lease.end_date
            then 'current'

        when latest_lease.status in ('expired', 'terminated')
             or (
                 latest_lease.status = 'active'
                 and latest_lease.end_date < current_date
             )
            then 'exited'

        else 'onboarding'
    end as resident_status,

    -- Selection mode sorting priority
    case
        when latest_lease.id is null
            then 1

        when latest_lease.status = 'active'
             and current_date between latest_lease.start_date
                                  and latest_lease.end_date
            then 3

        when latest_lease.status in ('expired', 'terminated')
             or (
                 latest_lease.status = 'active'
                 and latest_lease.end_date < current_date
             )
            then 2

        else 1
    end as resident_status_priority,

    -- Current unit
    current_lease.unit_id as current_unit_id,
    current_lease.unit_name as current_unit_name,

    -- Current community
    current_lease.community_id as community_id,
    current_lease.community_name as community_name

from public.profiles p

left join public.profile_details pd
    on pd.profile_id = p.id

-- Find latest lease for resident status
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
        l.start_date desc,
        l.created_at desc
    limit 1
) latest_lease on true

-- Find current valid lease for unit/community details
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
      and l.status = 'active'
      and current_date between l.start_date and l.end_date
    order by
        l.start_date desc,
        l.created_at desc
    limit 1
) current_lease on true

where p.role = 'resident'
  and p.deleted_at is null;