-- Jalankan di Supabase SQL Editor.
create table if not exists public.kitchen_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  data jsonb not null default '{"stock":[],"meals":[],"shopping":[],"favorites":[]}'::jsonb,
  updated_at timestamptz not null default now()
);
alter table public.kitchen_state enable row level security;
drop policy if exists "Users can read own kitchen data" on public.kitchen_state;
create policy "Users can read own kitchen data" on public.kitchen_state for select using (auth.uid() = user_id);
drop policy if exists "Users can insert own kitchen data" on public.kitchen_state;
create policy "Users can insert own kitchen data" on public.kitchen_state for insert with check (auth.uid() = user_id);
drop policy if exists "Users can update own kitchen data" on public.kitchen_state;
create policy "Users can update own kitchen data" on public.kitchen_state for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
