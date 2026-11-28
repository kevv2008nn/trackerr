-- Run this once in Supabase: SQL Editor > New query > paste > Run

create table public.tasks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null,
  unit text not null default '',
  target numeric not null default 1,
  step numeric not null default 1,
  start_date date not null,
  archived boolean not null default false,
  created_at timestamptz not null default now()
);

create table public.logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  task_id uuid not null references public.tasks(id) on delete cascade,
  log_date date not null,
  value numeric not null default 0,
  unique (task_id, log_date)
);

alter table public.tasks enable row level security;
alter table public.logs enable row level security;

-- Each person can only see and change their own rows
create policy "own tasks" on public.tasks for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own logs" on public.logs for all
  using (user_id = auth.uid()) with check (user_id = auth.uid());
