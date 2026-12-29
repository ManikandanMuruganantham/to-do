create table if not exists public.daymark_planner (
  user_id uuid primary key references auth.users (id) on delete cascade,
  tasks jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.daymark_planner enable row level security;

revoke all on public.daymark_planner from anon;
grant select, insert, update on public.daymark_planner to authenticated;

drop policy if exists "Users can read their own Daymark tasks" on public.daymark_planner;
create policy "Users can read their own Daymark tasks"
  on public.daymark_planner
  for select
  to authenticated
  using (auth.uid() = user_id);

drop policy if exists "Users can create their own Daymark tasks" on public.daymark_planner;
create policy "Users can create their own Daymark tasks"
  on public.daymark_planner
  for insert
  to authenticated
  with check (auth.uid() = user_id);

drop policy if exists "Users can update their own Daymark tasks" on public.daymark_planner;
create policy "Users can update their own Daymark tasks"
  on public.daymark_planner
  for update
  to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
