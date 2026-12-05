-- =========================================================
-- Restaurant context + paged orders
--
-- The app must decide "today", "this month" and order dates
-- by the restaurant's timezone (RESTROPULSE_PRODUCT_SPEC.md
-- §11), never the phone's. Flutter has no timezone database,
-- so the server answers both questions:
--
--   get_restaurant_context()  the restaurant's current local
--                             date, currency and timezone
--   get_orders_page(...)      orders for restaurant-local
--                             dates, newest first, one page
--                             at a time, with local times
-- =========================================================


-- =========================================================
-- 1. get_restaurant_context
-- =========================================================

create or replace function public.get_restaurant_context()
returns table (
  restaurant_id uuid,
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


-- =========================================================
-- 2. get_orders_page
--
-- p_start_date / p_end_date are restaurant-local calendar
-- dates, end exclusive (same convention as get_sales_*).
-- local_ordered_at is the order time on the restaurant's
-- clock, so the app can group and display it as is.
-- p_limit is capped at 100.
-- =========================================================

create or replace function public.get_orders_page(
  p_start_date date,
  p_end_date date,
  p_channel public.order_channel default null,
  p_limit integer default 30,
  p_offset integer default 0
)
returns table (
  id uuid,
  order_number bigint,
  ordered_at timestamptz,
  local_ordered_at timestamp,
  channel public.order_channel,
  subtotal numeric,
  discount_amount numeric,
  total_amount numeric,
  notes text,
  items jsonb
)
language plpgsql
stable
security definer
set search_path = public
as $$
declare
  v_user_id uuid;
  v_restaurant_id uuid;
  v_timezone text;
  v_start_at timestamptz;
  v_end_at timestamptz;
  v_limit integer;
begin

  v_user_id := auth.uid();

  if v_user_id is null then
    raise exception 'Authentication required';
  end if;

  select
    rm.restaurant_id,
    r.timezone
  into
    v_restaurant_id,
    v_timezone
  from public.restaurant_memberships rm
  join public.restaurants r
    on r.id = rm.restaurant_id
  where rm.profile_id = v_user_id;

  if not found then
    raise exception 'User does not belong to a restaurant';
  end if;

  if p_start_date is null
     or p_end_date is null then
    raise exception 'Sales period boundaries are required';
  end if;

  if p_start_date >= p_end_date then
    raise exception 'Start must be before end';
  end if;

  v_limit := least(greatest(coalesce(p_limit, 30), 1), 100);

  v_start_at := p_start_date::timestamp at time zone v_timezone;
  v_end_at := p_end_date::timestamp at time zone v_timezone;

  return query
  select
    o.id,
    o.order_number,
    o.ordered_at,
    o.ordered_at at time zone v_timezone,
    o.channel,
    o.subtotal,
    o.discount_amount,
    o.total_amount,
    o.notes,
    coalesce(
      (
        select jsonb_agg(
          jsonb_build_object(
            'id', oi.id,
            'menu_item_id', oi.menu_item_id,
            'item_name', oi.item_name,
            'quantity', oi.quantity,
            'unit_price', oi.unit_price,
            'unit_cost', oi.unit_cost,
            'line_total', oi.line_total
          )
          order by oi.created_at, oi.id
        )
        from public.order_items oi
        where oi.order_id = o.id
      ),
      '[]'::jsonb
    )
  from public.orders o
  where o.restaurant_id = v_restaurant_id
    and o.ordered_at >= v_start_at
    and o.ordered_at < v_end_at
    and (p_channel is null or o.channel = p_channel)
  order by
    o.ordered_at desc,
    o.id desc
  limit v_limit
  offset greatest(coalesce(p_offset, 0), 0);

end;
$$;

revoke all
on function public.get_orders_page(
  date,
  date,
  public.order_channel,
  integer,
  integer
)
from public;

grant execute
on function public.get_orders_page(
  date,
  date,
  public.order_channel,
  integer,
  integer
)
to authenticated;
