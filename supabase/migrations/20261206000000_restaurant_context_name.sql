-- =========================================================
-- get_restaurant_context(): also return the restaurant's name
-- and logo path, which every main screen's header shows
-- (UI redesign, spec §51). The return type changes, so the
-- function is dropped and created again.
-- =========================================================

drop function if exists public.get_restaurant_context();

create function public.get_restaurant_context()
returns table (
  restaurant_id uuid,
  restaurant_name varchar,
  logo_path varchar,
  local_date date,
  currency_code varchar,
  timezone varchar
)
language plpgsql
stable
security definer
set search_path = public
as $$
declare
  v_user_id uuid;
begin

  v_user_id := auth.uid();

  if v_user_id is null then
    raise exception 'Authentication required';
  end if;

  return query
  select
    r.id,
    r.name,
    r.logo_path,
    (now() at time zone r.timezone)::date,
    r.currency_code,
    r.timezone
  from public.restaurant_memberships rm
  join public.restaurants r
    on r.id = rm.restaurant_id
  where rm.profile_id = v_user_id;

  if not found then
    raise exception 'User does not belong to a restaurant';
  end if;

end;
$$;

revoke all
on function public.get_restaurant_context()
from public;

grant execute
on function public.get_restaurant_context()
to authenticated;
