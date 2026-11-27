create table if not exists public.vocab_backup (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null);
alter table public.vocab_backup enable row level security;
create policy "own backup select" on public.vocab_backup for select to authenticated using (auth.uid() = user_id);
create policy "own backup insert" on public.vocab_backup for insert to authenticated with check (auth.uid() = user_id);
create policy "own backup update" on public.vocab_backup for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.vocab_backup to authenticated;
