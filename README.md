# LMV Bio Tech — Clinical Data Hub (Supabase sign-in edition)

This package adds Supabase email/password authentication to the existing single-file app.

## Important status
- The old local PIN login screen has been replaced with Supabase email/password sign-in.
- Configure the Supabase project URL and anon/publishable public key in `index.html`.
- Create team accounts in Supabase Authentication and set user metadata (`full_name`, `role`).
- Patient records are STILL stored in this browser's localStorage. This update does not synchronize records between researchers or provide server-side patient-data authorization.
- Do not enter identifiable patient data until a secure shared database, Row Level Security policies, institutional approval, and backup arrangements are implemented and reviewed.
- Never put a Supabase service-role key or database password in frontend code.

See `SETUP-AUTH.md` for setup steps.

## Risk scores (protocol Annexure D)
- **TIMI** (STEMI 0-14 or UA/NSTEMI 0-7, chosen from Type of ACS) and **HEART** are calculated automatically from CRF data plus a few extra inputs on the "Risk scores" step. HEART "History" is a clinician judgement and is selected manually. Both can be manually overridden.
- **GRACE 2.0 is NOT calculated by the app.** Per the protocol it must be taken from the official GRACE 2.0 calculator / validated nomogram and typed into the "GRACE 2.0 score" field. The app only assigns the Low (<=108) / Intermediate (109-140) / High (>140) band from that value.
- Troponin I upper limit is taken as 12 ng/mL (CRF reference range).
- Validate TIMI/HEART results on a sample of patients against a manual calculation before using the data in analysis.
- TIMI and HEART are only calculated after the researcher ticks "ECG findings complete" / "Risk factors and history complete" on the Risk scores step, so unassessed items are never silently scored as absent.
- The troponin I upper limit (default 12 ng/mL, from the CRF) can be changed by the administrator in Settings to match the hospital laboratory assay.
- Patient records are still stored in browser localStorage; Supabase login does not sync them (see top of this file).
