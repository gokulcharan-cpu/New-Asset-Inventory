-- Run this once in Supabase: SQL Editor > New query > paste > Run

create table if not exists public.assets (
  serial     text primary key,            -- one row per serial, so duplicates are rejected
  model      text,
  loc        text not null check (loc in ('Mumbai','Bengaluru','Chennai','Gurugram')),
  created_at timestamptz not null default now()
);

alter table public.assets enable row level security;

-- Anyone with the site link can view and add assets.
-- Nobody can edit or delete from the website (do that in the Supabase dashboard).
create policy "view assets" on public.assets for select using (true);
create policy "add assets"  on public.assets for insert with check (
  length(serial) between 4 and 40 and length(coalesce(model,'')) <= 100
);
  