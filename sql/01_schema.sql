-- Issue Tracker schema
-- Run in Supabase SQL Editor for the new project created under chandan.yadav@shadowfax.in.

create extension if not exists pgcrypto;

create table if not exists public.issue_entries (
  id uuid primary key default gen_random_uuid(),
  category text not null check (category in ('outward','s2w','mismatch','short','notdelivery','it')),
  store_name text not null,
  status text not null,
  fields jsonb not null default '{}'::jsonb,
  serials text[] not null default '{}',
  system_serials text[] not null default '{}',
  physical_serials text[] not null default '{}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists issue_entries_category_idx on public.issue_entries(category);
create index if not exists issue_entries_store_idx on public.issue_entries(store_name);
create index if not exists issue_entries_status_idx on public.issue_entries(status);
create index if not exists issue_entries_created_idx on public.issue_entries(created_at desc);

alter table public.issue_entries enable row level security;

-- Initial official-link setup: anon can read/write because the static site has no login yet.
-- Tighten these policies before sharing widely: prefer Supabase Auth and authenticated-only policies.
drop policy if exists "issue_entries anon select" on public.issue_entries;
drop policy if exists "issue_entries anon insert" on public.issue_entries;
drop policy if exists "issue_entries anon update" on public.issue_entries;
drop policy if exists "issue_entries anon delete" on public.issue_entries;

create policy "issue_entries anon select" on public.issue_entries for select to anon using (true);
create policy "issue_entries anon insert" on public.issue_entries for insert to anon with check (true);
create policy "issue_entries anon update" on public.issue_entries for update to anon using (true) with check (true);
create policy "issue_entries anon delete" on public.issue_entries for delete to anon using (true);

-- Verify:
-- select count(*) from public.issue_entries;
