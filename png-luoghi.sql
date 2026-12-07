-- Esegui nell'SQL Editor di Supabase. Si può rieseguire.
create table if not exists entities(id uuid primary key default gen_random_uuid(), kind text default 'png', name text default '', body text default '', hex text default '', img text, shared boolean default false, created_at timestamptz default now());
alter table entities enable row level security;
drop policy if exists open_all on entities;
create policy open_all on entities for all to anon using (true) with check (true);
grant all on entities to anon;
do $$ begin alter publication supabase_realtime add table entities; exception when others then null; end $$;
