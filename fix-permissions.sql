-- Run this ONCE in Supabase: SQL Editor > New query > paste > Run
-- Fixes "permission denied for table assets" on both saving and loading.
-- Safe to run more than once. Gives the website view + add access only (no edit, no delete).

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
