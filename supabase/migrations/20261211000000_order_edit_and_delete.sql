-- =========================================================
-- Edit and delete saved orders
--
-- An owner can fix a mistyped order or remove one that
-- should not exist, so sales, profit and insights stay
-- right. Viewers cannot (spec §50 #18).
--
-- update_order keeps what an order was sold at:
--   - A dish already on the order keeps its item name,
--     selling price and cost snapshot; only its quantity
--     changes. It stays editable even if the dish has since
--     been deleted from the menu.
--   - A dish added while editing is priced from the menu
--     now, like create_order, and must be active and
--     available.
--   - A line whose dish no longer exists at all (menu item
--     id cleared) cannot be addressed, so it is kept as is.
-- The order number and order time do not change.
--
-- delete_order removes the order and its lines (cascade).
-- Its number is not reused while a later order exists.
--
-- Example p_items for update_order (same shape as
-- create_order):
--   [{"menu_item_id": "uuid", "quantity": 2}, ...]
-- =========================================================

create or replace function public.update_order(
  p_order_id uuid,
  p_channel public.order_channel,
  p_items jsonb,
  p_discount_amount numeric default 0,
  p_notes text default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user_id uuid;
  v_restaurant_id uuid;
  v_subtotal numeric(12,2);

begin

  v_user_id := auth.uid();

  if v_user_id is null then
    raise exception 'Authentication required';
  end if;


  select rm.restaurant_id
  into v_restaurant_id
  from public.restaurant_memberships rm
  where rm.profile_id = v_user_id
    and rm.role = 'owner';

  if not found then
    raise exception 'Only a restaurant owner can edit orders';
  end if;


  -- Lock the order so two edits cannot interleave.
  perform 1
  from public.orders o
  where o.id = p_order_id
    and o.restaurant_id = v_restaurant_id
  for update;

  if not found then
    raise exception 'Order not found';
  end if;


  -- =======================================================
  -- Validate the payload (same rules as create_order).
  -- =======================================================

  if p_items is null
     or jsonb_typeof(p_items) <> 'array'
     or jsonb_array_length(p_items) = 0 then
    raise exception 'Order must contain at least one item';
  end if;

  if exists (
    select 1
    from jsonb_array_elements(p_items) item
    where
      not (item ? 'menu_item_id')
      or not (item ? 'quantity')
      or (item ->> 'quantity')::integer <= 0
  ) then
    raise exception
      'Every order item must have a valid menu item and positive quantity';
  end if;

  if exists (
    select 1
    from jsonb_array_elements(p_items) item
    group by item ->> 'menu_item_id'
    having count(*) > 1
  ) then
    raise exception 'Duplicate menu items are not allowed';
  end if;

  -- A dish not already on the order must be sellable now.
  if exists (
    select 1
    from jsonb_array_elements(p_items) item
    where not exists (
        select 1
        from public.order_items oi
        where oi.order_id = p_order_id
          and oi.menu_item_id = (item ->> 'menu_item_id')::uuid
      )
      and not exists (
        select 1
        from public.menu_items mi
        where mi.id = (item ->> 'menu_item_id')::uuid
          and mi.restaurant_id = v_restaurant_id
          and mi.is_active = true
          and mi.is_available = true
      )
  ) then
    raise exception 'One or more menu items are invalid or unavailable';
  end if;


  -- =======================================================
  -- Rewrite the lines.
  -- =======================================================

  -- Dishes taken off the order.
  delete from public.order_items oi
  where oi.order_id = p_order_id
    and oi.menu_item_id is not null
    and not exists (
      select 1
      from jsonb_array_elements(p_items) item
      where (item ->> 'menu_item_id')::uuid = oi.menu_item_id
    );

  -- Dishes kept: new quantity, same price snapshot.
  update public.order_items oi
  set
    quantity = (item ->> 'quantity')::integer,
    line_total = oi.unit_price * (item ->> 'quantity')::integer
  from jsonb_array_elements(p_items) item
  where oi.order_id = p_order_id
    and oi.menu_item_id = (item ->> 'menu_item_id')::uuid;

  -- Dishes added: priced from the menu now.
  insert into public.order_items (
    order_id,
    menu_item_id,
    item_name,
    quantity,
    unit_price,
    unit_cost,
    line_total
  )
  select
    p_order_id,
    mi.id,
    mi.name,
    (item ->> 'quantity')::integer,
    mi.selling_price,
    mi.cost_price,
    mi.selling_price * (item ->> 'quantity')::integer
  from jsonb_array_elements(p_items) item
  join public.menu_items mi
    on mi.id = (item ->> 'menu_item_id')::uuid
  where mi.restaurant_id = v_restaurant_id
    and not exists (
      select 1
      from public.order_items oi
      where oi.order_id = p_order_id
        and oi.menu_item_id = mi.id
    );


  -- =======================================================
  -- Totals from the lines as they now stand.
  -- =======================================================

  select coalesce(sum(oi.line_total), 0)
  into v_subtotal
  from public.order_items oi
  where oi.order_id = p_order_id;

  p_discount_amount := coalesce(p_discount_amount, 0);

  if p_discount_amount < 0 then
    raise exception 'Discount cannot be negative';
  end if;

  if p_discount_amount > v_subtotal then
    raise exception 'Discount cannot exceed order subtotal';
  end if;

  update public.orders
  set
    channel = p_channel,
    subtotal = v_subtotal,
    discount_amount = p_discount_amount,
    total_amount = v_subtotal - p_discount_amount,
    notes = nullif(trim(p_notes), '')
  where id = p_order_id;

end;
$$;


create or replace function public.delete_order(p_order_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_user_id uuid;
  v_restaurant_id uuid;

begin

  v_user_id := auth.uid();

  if v_user_id is null then
    raise exception 'Authentication required';
  end if;


  select rm.restaurant_id
  into v_restaurant_id
  from public.restaurant_memberships rm
  where rm.profile_id = v_user_id
    and rm.role = 'owner';

  if not found then
    raise exception 'Only a restaurant owner can delete orders';
  end if;


  delete from public.orders
  where id = p_order_id
    and restaurant_id = v_restaurant_id;

  if not found then
    raise exception 'Order not found';
  end if;

end;
$$;


-- =========================================================
-- Permissions
-- =========================================================

revoke all
on function public.update_order(
  uuid,
  public.order_channel,
  jsonb,
  numeric,
  text
)
from public, anon;

grant execute
on function public.update_order(
  uuid,
  public.order_channel,
  jsonb,
  numeric,
  text
)
to authenticated;

revoke all
on function public.delete_order(uuid)
from public, anon;

grant execute
on function public.delete_order(uuid)
to authenticated;
