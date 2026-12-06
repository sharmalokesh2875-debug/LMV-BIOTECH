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

## Automatic risk scores (protocol Annexure D)
GRACE, TIMI (STEMI 0-14 or UA/NSTEMI 0-7, chosen from Type of ACS) and HEART are now calculated automatically from the data on the CRF, plus a few extra inputs on the "Risk scores" step (creatinine, cardiac arrest, weight, time to treatment, risk factors, history items, HEART history).
- GRACE uses the published in-hospital point nomogram with the protocol's bands (<=108 / 109-140 / >140). It is an estimate: verify against the official GRACE 2.0 calculator and use "Manual override" if they differ.
- HEART "History" is a clinician judgement and must be selected manually.
- Troponin I upper limit is taken as 12 ng/mL (CRF reference range).
