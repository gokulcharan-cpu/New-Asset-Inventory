-- Run this ONCE in Supabase: SQL Editor > New query > paste > Run
-- It adds the new columns (part no, MAC, CPU, RAM, storage, OS) to your existing table.
-- Your existing rows are kept.

alter table public.assets
  add column if not exists part    text,
  add column if not exists mac     text,
  add column if not exists cpu     text,
  add column if not exists ram     text,
  add column if not exists storage text,
  add column if not exists os      text;

-- Same rules as before (anyone with the link can view and add, nobody can edit or delete from the site),
-- plus a length limit on the new fields.
drop policy if exists "add assets" on public.assets;
create policy "add assets" on public.assets for insert with check (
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

-- Let the website read and add rows (needed on newer Supabase projects)
grant usage on schema public to anon, authenticated;
grant select, insert on table public.assets to anon, authenticated;
