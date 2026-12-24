-- Sauvegarde en ligne de Betterer : une ligne par utilisateur, lisible par lui seul.
-- À exécuter une fois dans Supabase (SQL Editor). Peut être relancé sans rien effacer.
create table if not exists public.progress (
  user_id    uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  data       jsonb not null check (octet_length(data::text) < 2000000),
  rev        bigint not null default 1,
  updated_at timestamptz not null default now()
);

alter table public.progress enable row level security;

-- Rien pour les visiteurs non connectés. Pas de droit de suppression : l'app ne peut pas effacer la sauvegarde.
revoke all on public.progress from anon, authenticated;
grant select, insert, update on public.progress to authenticated;

drop policy if exists "lire sa sauvegarde" on public.progress;
create policy "lire sa sauvegarde" on public.progress
  for select to authenticated using ((select auth.uid()) = user_id);

drop policy if exists "créer sa sauvegarde" on public.progress;
create policy "créer sa sauvegarde" on public.progress
  for insert to authenticated with check ((select auth.uid()) = user_id);

drop policy if exists "modifier sa sauvegarde" on public.progress;
create policy "modifier sa sauvegarde" on public.progress
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
