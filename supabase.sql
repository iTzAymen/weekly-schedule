-- My Week: one row per day per person. Run this once in Supabase: SQL Editor > New query > Run.
create table if not exists public.days (
  user_id uuid not null default auth.uid() references auth.users on delete cascade,
  day date not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);
alter table public.days enable row level security;
-- each person can only see and change their own days
create policy "own days: read"   on public.days for select using (auth.uid() = user_id);
create policy "own days: insert" on public.days for insert with check (auth.uid() = user_id);
create policy "own days: update" on public.days for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "own days: delete" on public.days for delete using (auth.uid() = user_id);
-- signed-in users need table access (the policies above still limit them to their own rows)
grant select, insert, update, delete on public.days to authenticated;
