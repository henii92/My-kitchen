
-- MY KITCHEN V1.0
-- Database and security configuration

create table if not exists public.kitchen_state (
  user_id uuid primary key
    references auth.users(id) on delete cascade,

  data jsonb not null default
    '{"stock":[],"meals":[],"shopping":[],"favorites":[]}'::jsonb,

  updated_at timestamptz not null default now()
);

-- Enable Row Level Security
alter table public.kitchen_state
enable row level security;

-- Users can only access their own data

create policy "Users can read own kitchen data"
on public.kitchen_state
for select
using (auth.uid() = user_id);

create policy "Users can insert own kitchen data"
on public.kitchen_state
for insert
with check (auth.uid() = user_id);

create policy "Users can update own kitchen data"
on public.kitchen_state
for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);
