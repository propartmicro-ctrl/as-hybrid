-- AS Hybrid : réglages, plan et séances (une ligne par compte)
create table if not exists public.as_hybrid_profils (
  user_id    uuid primary key references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.as_hybrid_profils enable row level security;
drop policy if exists "mon profil hybrid" on public.as_hybrid_profils;
create policy "mon profil hybrid" on public.as_hybrid_profils for all using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update, delete on public.as_hybrid_profils to authenticated;
-- le niveau AS accepte désormais les séances AS Hybrid
alter table public.as_events drop constraint if exists as_events_app_check;
alter table public.as_events add constraint as_events_app_check check (app in ('lift','run','ride','swim','multi','hybrid','other'));
