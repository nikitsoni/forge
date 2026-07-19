-- FORGE tracker · Supabase schema
-- Run this once in Supabase Dashboard → SQL Editor

create table if not exists public.app_state (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.app_state enable row level security;

create policy "own state select" on public.app_state
  for select using (auth.uid() = user_id);

create policy "own state insert" on public.app_state
  for insert with check (auth.uid() = user_id);

create policy "own state update" on public.app_state
  for update using (auth.uid() = user_id);