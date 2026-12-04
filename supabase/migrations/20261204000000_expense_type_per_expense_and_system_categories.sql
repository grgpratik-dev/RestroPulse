-- =========================================================
-- Expense type per expense + default system categories
--
-- Product decisions (2026-12-04, RESTROPULSE_PRODUCT_SPEC.md §28, §27):
--
--   1. Each expense stores its own fixed/variable type.
--      It is copied from the category when the expense is
--      saved (the Owner may override it), so changing a
--      category's type later never rewrites history.
--
--   2. Every restaurant starts with the same shared
--      RestroPulse system categories (is_system = true,
--      restaurant_id null). They are not copied per
--      restaurant and cannot be edited or deleted by users.
-- =========================================================


-- =========================================================
-- 1. expenses.expense_type
-- =========================================================

alter table public.expenses
add column if not exists expense_type public.expense_type;

-- Existing rows take their category's current type.
update public.expenses e
set expense_type = ec.expense_type
from public.expense_categories ec
where ec.id = e.category_id
  and e.expense_type is null;

alter table public.expenses
alter column expense_type set not null;


-- Fill the type from the category when the client does not
-- send one. Runs before RLS checks on insert, and touches
-- only NEW, so it needs no extra privileges.
create or replace function public.set_expense_type_from_category()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  if new.expense_type is null then
    select ec.expense_type
    into new.expense_type
    from public.expense_categories ec
    where ec.id = new.category_id;
  end if;

  return new;
end;
$$;

drop trigger if exists expenses_set_expense_type on public.expenses;

create trigger expenses_set_expense_type
before insert on public.expenses
for each row
execute function public.set_expense_type_from_category();


-- =========================================================
-- 2. Expenses by category uses the expense's own type
--
-- Same signature and columns as before. Grouping by the
-- expense's type means an overridden expense shows as its
-- own row instead of being counted under the category's
-- default.
-- =========================================================

create or replace function public.get_expenses_by_category(
  p_start_date date,
  p_end_date date
)
returns table (
  category_id uuid,
  category_name varchar,
  expense_type public.expense_type,
  total_amount numeric,
  transaction_count bigint,
  expense_share_percent numeric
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

  v_period_total numeric := 0;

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

  v_start_at := p_start_date::timestamp at time zone v_timezone;
  v_end_at := p_end_date::timestamp at time zone v_timezone;

  select coalesce(sum(e.amount), 0)
  into v_period_total
  from public.expenses e
  where e.restaurant_id = v_restaurant_id
    and e.expense_at >= v_start_at
    and e.expense_at < v_end_at;

  return query

  select
    ec.id,
    ec.name,
    e.expense_type,

    round(sum(e.amount), 2) as total_amount,

    count(*)::bigint as transaction_count,

    case
      when v_period_total = 0 then 0
      else round((sum(e.amount) / v_period_total) * 100, 1)
    end as expense_share_percent

  from public.expenses e
  join public.expense_categories ec
    on ec.id = e.category_id

  where e.restaurant_id = v_restaurant_id
    and e.expense_at >= v_start_at
    and e.expense_at < v_end_at

  group by
    ec.id,
    ec.name,
    e.expense_type

  order by
    total_amount desc,
    ec.name asc;

end;
$$;


-- =========================================================
-- 3. Default system expense categories
--
-- Idempotent: a name that already exists as a system
-- category is left alone.
-- =========================================================

insert into public.expense_categories (
  restaurant_id,
  name,
  expense_type,
  is_system,
  is_active
)
select
  null,
  defaults.name,
  defaults.expense_type::public.expense_type,
  true,
  true
from (
  values
    ('Ingredients / Stock', 'variable'),
    ('Salaries / Wages', 'fixed'),
    ('Rent', 'fixed'),
    ('Electricity', 'variable'),
    ('Water', 'variable'),
    ('Gas', 'variable'),
    ('Packaging', 'variable'),
    ('Delivery Fees', 'variable'),
    ('Marketing', 'variable'),
    ('Repairs & Maintenance', 'variable'),
    ('Equipment', 'fixed'),
    ('Cleaning Supplies', 'variable'),
    ('Internet / Phone', 'fixed'),
    ('Miscellaneous', 'variable')
) as defaults(name, expense_type)
where not exists (
  select 1
  from public.expense_categories ec
  where ec.is_system = true
    and ec.name = defaults.name
);
