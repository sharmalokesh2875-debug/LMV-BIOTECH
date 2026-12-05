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
