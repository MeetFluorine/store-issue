# Issue Tracker

Standalone static site for the official link, like Store View. No build step.

## Files
- `site/index.html` — complete app (dashboard, 6 issue menus, Generate Report)
- `site/config.js` — Supabase URL + anon key placeholder
- `sql/01_schema.sql` — Supabase table, indexes and RLS policies

## Features
- Dashboard KPIs, search, 6 category cards
- Outward Pending, S2W Dispatched MO, Mismatched Deliveries, Short Deliveries, Not Delivery, IT Issue
- Store Name required on every entry and shown clearly
- Add Entry, status change/filter, edit, delete on every menu
- SN manual add or Excel/CSV attach in Outward, S2W and Mismatch; per-entry and consolidated Download SN
- Generate Report tab: store, report type, status, date range, Include SN, Excel/CSV download
- English only, light Store View-style background

## Database setup
1. Create a new Supabase project under `chandan.yadav@shadowfax.in`.
2. Open SQL Editor and run `sql/01_schema.sql`.
3. Project Settings → API: copy Project URL and anon public key.
4. Fill both values in `site/config.js`.
5. Until then the site runs in clearly labelled Demo mode and saves only in the browser.

Security note: initial RLS policies allow anon read/write because there is no login yet. Add Supabase Auth and tighten policies before wide sharing.

## GitHub + Cloudflare deploy (after PAT + repo name)
1. Create a new GitHub repo (name to be confirmed by chandan).
2. Push the contents of `site/` to the repo root, or push this folder and set Cloudflare root directory to `site`.
3. Cloudflare Dashboard → Workers & Pages → Create → Connect to Git → select repo.
4. Framework preset: None. Build command: blank. Build output directory: `/` if repo root is `site/`, otherwise `site`.
5. Deploy, open the `*.workers.dev` / Pages link, add one test entry, refresh and confirm it remains.
6. Optional: attach custom domain later.

Do not push until chandan provides the GitHub PAT and repo name.
