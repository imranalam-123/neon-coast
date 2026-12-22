-- NEON COAST cloud save slots
create table if not exists public.player_saves (
  user_id uuid not null references auth.users(id) on delete cascade,
  slot_id text not null check (slot_id in ('slot-1','slot-2','slot-3')),
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now(),
  primary key (user_id, slot_id)
);
alter table public.player_saves enable row level security;
drop policy if exists "Players can read their own saves" on public.player_saves;
create policy "Players can read their own saves" on public.player_saves
  for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Players can create their own saves" on public.player_saves;
create policy "Players can create their own saves" on public.player_saves
  for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Players can update their own saves" on public.player_saves;
create policy "Players can update their own saves" on public.player_saves
  for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
