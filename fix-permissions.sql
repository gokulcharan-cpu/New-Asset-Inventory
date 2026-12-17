-- Run this ONCE in Supabase: SQL Editor > New query > paste > Run
-- Fixes "permission denied for table assets" on both saving and loading, and adds the new columns.
-- This one script is all you need: you do not have to run update.sql as well.
-- Safe to run more than once. Gives the website view + add access only (no edit, no delete).

-- Step 1: make sure all columns exist (this is what update.sql does; safe if they already exist)
alter table public.assets
  add column if not exists part    text,
  add column if not exists mac     text,
  add column if not exists cpu     text,
  add column if not exists ram     text,
  add column if not exists storage text,
  add column if not exists os      text;

-- Step 2: permissions
grant usage on schema public to anon, authenticated;
grant select, insert on table public.assets to anon, authenticated;

alter table public.assets enable row level security;

drop policy if exists "view assets" on public.assets;
create policy "view assets" on public.assets for select to anon, authenticated using (true);

drop policy if exists "add assets" on public.assets;
create policy "add assets" on public.assets for insert to anon, authenticated with check (
  length(serial) between 4 and 40
  and length(coalesce(model,''))   <= 100
  and length(coalesce(part,''))    <= 100
  and length(coalesce(mac,''))     <= 40
  and length(coalesce(cpu,''))     <= 100
  and length(coalesce(ram,''))     <= 40
  and length(coalesce(storage,'')) <= 60
  and length(coalesce(os,''))      <= 60
);

notify pgrst, 'reload schema';
