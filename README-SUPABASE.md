# LMV BIO TECH — Supabase Live Sync

## Important
- This build keeps the existing clinical form, scoring, Excel/CSV exports, and Supabase email/password login.
- Patient records are stored in `public.patient_records` and synchronized using Supabase Realtime.
- Only the three verified Auth user IDs embedded in the setup SQL are authorized by RLS.
- The app does not use a service-role key. Do not add one to frontend code.
- Keep the original JSON backup unchanged until migration and verification are complete.

## Setup
1. In Supabase Dashboard > SQL Editor, run `SUPABASE-SETUP.sql` once.
2. Confirm the final query reports `team_members = 3` and `patient_records = 0` (unless you already imported data).
3. Deploy the contents of the `repo` folder to the existing GitHub Pages repository, replacing the old `index.html` only after retaining a copy of the old version.
4. Open the deployed app and sign in using one of the three authorized accounts.
5. On first sign-in, the app loads cloud records. If cloud is empty and this browser has local records, it attempts to upload those local records.
6. To import the downloaded JSON backup, open Settings & Backup > Restore backup, select the JSON file, and confirm. The app upserts records to Supabase.
7. Verify `patient_records` has one row with id `p179654444893467io` and record.sid `CDH-001`. Then sign in from another device to confirm it appears there.

## Live sync behaviour
- Saves are sent to Supabase after a short debounce.
- Realtime INSERT/UPDATE/DELETE events update the patient list on connected clients.
- Internet is required for cloud synchronization. Do not assume offline edits have synced until the app reports no cloud error and the record is visible from another device.
- Keep periodic JSON exports as an independent backup. Supabase Free does not include automatic daily database backups.

## Security and research data
Use coded/de-identified research records wherever possible. Confirm institutional/ethics approval and permitted cloud storage before entering identifiable patient information. Protect downloaded JSON backups; they may contain sensitive information.
