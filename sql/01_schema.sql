-- Issue Tracker schema (already run 24 Dec 2026 on project tkltpkizaxbeqlotvplj)
-- Project created under chandan.yadav@shadowfax.in.
-- Site mapping: fields + system/physical serials are stored inside `data` jsonb;
-- main serial list is stored in `serials` jsonb. See site/index.html fromRow/persist.

create table if not exists public.issue_entries (
  id uuid primary key default gen_random_uuid(),
  category text not null,
  store_name text not null,
  status text not null default 'Pending',
  data jsonb not null default '{}'::jsonb,
  serials jsonb not null default '[]'::jsonb,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create index if not exists issue_entries_category_idx on public.issue_entries(category);
create index if not exists issue_entries_store_idx on public.issue_entries(store_name);

alter table public.issue_entries enable row level security;

drop policy if exists "anon all" on public.issue_entries;
create policy "anon all" on public.issue_entries for all to anon using (true) with check (true);
