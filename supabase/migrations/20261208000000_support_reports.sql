-- =========================================================
-- Support reports
--
-- "Report a problem" in the app (Profile → Help & Support).
-- Members can send reports; nobody can read them back from
-- the app (the team reads them in the dashboard). Who sent it
-- and from which restaurant is filled in by the database,
-- never trusted from the client.
-- =========================================================

create table public.support_reports (
  id uuid primary key default gen_random_uuid(),

  -- Sender. Kept if their account is deleted later.
  profile_id uuid
    default auth.uid()
    references public.profiles(id)
    on delete set null,

  -- The sender's restaurant at the time, when they have one.
  restaurant_id uuid
    default public.current_user_restaurant_id()
    references public.restaurants(id)
    on delete set null,

  -- App area: sales, costs, menu, insights, home, account, other.
  category varchar not null,

  subject varchar not null,

  description text not null,

  created_at timestamptz not null default now(),

  constraint support_reports_category_valid
    check (
      category in (
        'sales',
        'costs',
        'menu',
        'insights',
        'home',
        'account',
        'other'
      )
    ),

  constraint support_reports_subject_length
    check (char_length(btrim(subject)) between 1 and 120),

  constraint support_reports_description_length
    check (char_length(btrim(description)) between 1 and 2000)
);

create index support_reports_created_at_idx
  on public.support_reports (created_at desc);


alter table public.support_reports enable row level security;


-- Signed-in users can send a report as themselves only.
create policy "Users can send support reports"
on public.support_reports
for insert
to authenticated
with check (
  profile_id = auth.uid()
  and (
    restaurant_id is null
    or restaurant_id = public.current_user_restaurant_id()
  )
);


grant insert (category, subject, description)
on public.support_reports
to authenticated;
