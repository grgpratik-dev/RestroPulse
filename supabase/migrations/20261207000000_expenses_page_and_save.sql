-- =========================================================
-- Costs tab: expense list and expense save
--
--   get_expenses_page(...)  expenses for restaurant-local
--                           dates, newest first, one page at
--                           a time, with local date and time
--   save_expense(...)       create or update one expense; the
--                           chosen date is placed on the
--                           restaurant's clock
--
-- Both work in the restaurant's timezone, which the app does
-- not have to know. Same date convention as get_expense_*:
-- p_start_date inclusive, p_end_date exclusive.
-- =========================================================


-- =========================================================
-- 1. get_expenses_page
-- p_limit is capped at 100.
-- =========================================================

create or replace function public.get_expenses_page(
  p_start_date date,
  p_end_date date,
  p_category_id uuid default null,
  p_limit integer default 30,
  p_offset integer default 0
)
returns table (
  id uuid,
  amount numeric,
  description varchar,
  notes text,
  receipt_path varchar,
  expense_type public.expense_type,
  category_id uuid,
  category_name varchar,
  expense_at timestamptz,
  local_expense_at timestamp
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
    raise exception 'Expense period boundaries are required';
  end if;

  if p_start_date >= p_end_date then
    raise exception 'Start must be before end';
  end if;

  v_limit := least(greatest(coalesce(p_limit, 30), 1), 100);

  v_start_at := p_start_date::timestamp at time zone v_timezone;
  v_end_at := p_end_date::timestamp at time zone v_timezone;

  return query
  select
    e.id,
    e.amount,
    e.description,
    e.notes,
    e.receipt_path,
    e.expense_type,
    e.category_id,
    ec.name,
    e.expense_at,
    e.expense_at at time zone v_timezone
  from public.expenses e
  join public.expense_categories ec
    on ec.id = e.category_id
  where e.restaurant_id = v_restaurant_id
    and e.expense_at >= v_start_at
    and e.expense_at < v_end_at
    and (p_category_id is null or e.category_id = p_category_id)
  order by
    e.expense_at desc,
    e.id desc
  limit v_limit
  offset greatest(coalesce(p_offset, 0), 0);

end;
$$;

revoke all
on function public.get_expenses_page(date, date, uuid, integer, integer)
from public;

grant execute
on function public.get_expenses_page(date, date, uuid, integer, integer)
to authenticated;


-- =========================================================
-- 2. save_expense
--
-- p_id null creates, otherwise updates that expense.
-- p_expense_type null takes the category's default type.
-- p_expense_date is a restaurant-local date:
--   - today          -> now()
--   - unchanged date -> the stored time is kept (edit)
--   - any other date -> noon that day, restaurant time
-- Owners only. Returns the expense id.
-- =========================================================

create or replace function public.save_expense(
  p_category_id uuid,
  p_amount numeric,
  p_description varchar,
  p_expense_date date,
  p_id uuid default null,
  p_expense_type public.expense_type default null,
  p_notes text default null
)
returns uuid
language plpgsql
volatile
security definer
set search_path = public
as $$
declare
  v_user_id uuid;
  v_restaurant_id uuid;
  v_timezone text;
  v_today date;
  v_description varchar;
  v_type public.expense_type;
  v_existing_at timestamptz;
  v_expense_at timestamptz;
  v_id uuid;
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
  where rm.profile_id = v_user_id
    and rm.role = 'owner';

  if not found then
    raise exception 'Only the owner can record expenses';
  end if;

  v_description := nullif(btrim(p_description), '');

  if v_description is null then
    raise exception 'Expense description is required';
  end if;

  if p_amount is null or p_amount <= 0 then
    raise exception 'Expense amount must be greater than zero';
  end if;

  if p_expense_date is null then
    raise exception 'Expense date is required';
  end if;

  v_today := (now() at time zone v_timezone)::date;

  if p_expense_date > v_today then
    raise exception 'Expense date cannot be in the future';
  end if;

  select coalesce(p_expense_type, ec.expense_type)
  into v_type
  from public.expense_categories ec
  where ec.id = p_category_id
    and ec.is_active
    and (ec.is_system or ec.restaurant_id = v_restaurant_id);

  if not found then
    raise exception 'Expense category not found';
  end if;

  if p_id is not null then
    select e.expense_at
    into v_existing_at
    from public.expenses e
    where e.id = p_id
      and e.restaurant_id = v_restaurant_id
    for update;

    if not found then
      raise exception 'Expense not found';
    end if;
  end if;

  v_expense_at := case
    when v_existing_at is not null
         and (v_existing_at at time zone v_timezone)::date = p_expense_date
      then v_existing_at
    when p_expense_date = v_today
      then now()
    else (p_expense_date + time '12:00') at time zone v_timezone
  end;

  if p_id is null then
    insert into public.expenses (
      restaurant_id,
      category_id,
      recorded_by_profile_id,
      amount,
      description,
      notes,
      expense_type,
      expense_at
    )
    values (
      v_restaurant_id,
      p_category_id,
      v_user_id,
      p_amount,
      v_description,
      nullif(btrim(p_notes), ''),
      v_type,
      v_expense_at
    )
    returning expenses.id into v_id;
  else
    update public.expenses
    set
      category_id = p_category_id,
      amount = p_amount,
      description = v_description,
      notes = nullif(btrim(p_notes), ''),
      expense_type = v_type,
      expense_at = v_expense_at
    where expenses.id = p_id
    returning expenses.id into v_id;
  end if;

  return v_id;

end;
$$;

revoke all
on function public.save_expense(
  uuid,
  numeric,
  varchar,
  date,
  uuid,
  public.expense_type,
  text
)
from public;

grant execute
on function public.save_expense(
  uuid,
  numeric,
  varchar,
  date,
  uuid,
  public.expense_type,
  text
)
to authenticated;
