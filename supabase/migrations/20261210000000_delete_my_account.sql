-- =========================================================
-- Delete My Account
--
-- Permanently deletes the signed-in person's account, in one
-- transaction: it either deletes everything or nothing.
--
--   Viewer: their membership, profile, devices and
--   notifications go (cascades from auth.users). Orders and
--   expenses they recorded stay with the restaurant, with the
--   "recorded by" link cleared (on delete set null).
--
--   Owner: the restaurant goes too, with everything in it
--   (menu, orders, expenses, wastage, join codes, requests,
--   other members' access). A restaurant has exactly one owner
--   and ownership cannot be handed over, so it cannot outlive
--   them (spec §50 #17). Viewers then land on the join/create
--   screen.
--
-- Storage files cannot be deleted from SQL (storage.objects
-- refuses direct deletes), so the app removes the restaurant's
-- photos, logo, receipts and the person's avatar through the
-- Storage API first, while it still has access.
-- =========================================================

create or replace function public.delete_my_account()
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user_id uuid;
  v_restaurant_id uuid;
  v_role public.restaurant_role;

begin

  v_user_id := auth.uid();

  if v_user_id is null then
    raise exception 'Authentication required';
  end if;


  select rm.restaurant_id, rm.role
  into v_restaurant_id, v_role
  from public.restaurant_memberships rm
  where rm.profile_id = v_user_id;


  -- An owner's restaurant is deleted with them; every table
  -- that belongs to a restaurant cascades from it.
  if v_role = 'owner' then
    delete from public.restaurants
    where id = v_restaurant_id;
  end if;


  -- Cascades to the profile, membership, devices,
  -- notifications and join requests.
  delete from auth.users
  where id = v_user_id;

end;
$$;


-- =========================================================
-- Permissions
-- =========================================================

-- Supabase grants new functions to anon by default; only a
-- signed-in person may call this (it also checks auth.uid()).
revoke all
on function public.delete_my_account()
from public, anon;

grant execute
on function public.delete_my_account()
to authenticated;
