-- Only for a brand-new project. If you already ran the first setup.sql, run update.sql instead.

create table if not exists public.assets (
  serial     text primary key,            -- one row per serial, so duplicates are rejected
  model      text,
  part       text,
  mac        text,
  cpu        text,
  ram        text,
  storage    text,
  os         text,
  loc        text not null check (loc in ('Mumbai','Bengaluru','Chennai','Gurugram')),
  created_at timestamptz not null default now()
);

alter table public.assets enable row level security;

create policy "view assets" on public.assets for select using (true);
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

-- Let the website read and add rows (needed on newer Supabase projects)
grant usage on schema public to anon, authenticated;
grant select, insert on table public.assets to anon, authenticated;
