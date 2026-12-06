-- LMV BIO TECH shared patient database
-- Run once in Supabase Dashboard > SQL Editor.
-- Team membership is fixed to the three verified Auth user IDs.

create table if not exists public.lmv_team_members (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null,
  created_at timestamptz not null default now()
);

insert into public.lmv_team_members (user_id, display_name) values
  ('d3026b07-cb91-42a9-b4a5-266820187cfa', 'Lokesh Sharma'),
  ('1f67e9fb-e8e8-4d3f-b20b-ee553b3f4a83', 'Megh Patel'),
  ('fa764c73-3af4-4f05-a32e-7b047bd2d25f', 'Vishal Vasita')
on conflict (user_id) do update set display_name = excluded.display_name;

create or replace function public.is_lmv_team_member()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1 from public.lmv_team_members
    where user_id = (select auth.uid())
  );
$$;

revoke all on function public.is_lmv_team_member() from public;
grant execute on function public.is_lmv_team_member() to authenticated;

create table if not exists public.patient_records (
  id text primary key,
  record jsonb not null,
  updated_by uuid not null references auth.users(id),
  updated_at timestamptz not null default now()
);

alter table public.lmv_team_members enable row level security;
alter table public.patient_records enable row level security;

drop policy if exists "Team members can view own membership" on public.lmv_team_members;
create policy "Team members can view own membership"
on public.lmv_team_members for select to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "LMV team can read patient records" on public.patient_records;
create policy "LMV team can read patient records"
on public.patient_records for select to authenticated
using (public.is_lmv_team_member());

drop policy if exists "LMV team can insert patient records" on public.patient_records;
create policy "LMV team can insert patient records"
on public.patient_records for insert to authenticated
with check (public.is_lmv_team_member() and updated_by = (select auth.uid()));

drop policy if exists "LMV team can update patient records" on public.patient_records;
create policy "LMV team can update patient records"
on public.patient_records for update to authenticated
using (public.is_lmv_team_member())
with check (public.is_lmv_team_member() and updated_by = (select auth.uid()));

drop policy if exists "LMV team can delete patient records" on public.patient_records;
create policy "LMV team can delete patient records"
on public.patient_records for delete to authenticated
using (public.is_lmv_team_member());

grant select, insert, update, delete on public.patient_records to authenticated;
grant select on public.lmv_team_members to authenticated;

-- Enable Supabase Realtime for live changes.
do $$
begin
  if not exists (
    select 1
    from pg_publication_tables
    where pubname = 'supabase_realtime'
      and schemaname = 'public'
      and tablename = 'patient_records'
  ) then
    alter publication supabase_realtime add table public.patient_records;
  end if;
end $$;

-- Verify team membership and empty table before importing the JSON backup.
select
  (select count(*) from public.lmv_team_members) as team_members,
  (select count(*) from public.patient_records) as patient_records;
