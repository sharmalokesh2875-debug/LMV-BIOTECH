# Supabase Authentication Setup

1. Create a project at https://supabase.com.
2. In Project Settings → API, copy the Project URL and anon/publishable public key.
3. In `index.html`, replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_ANON_PUBLIC_KEY`.
4. In Supabase Authentication → URL Configuration, set the Site URL and Redirect URL to your GitHub Pages address, e.g. `https://YOUR-GITHUB-USERNAME.github.io/LMV-BIOTECH/`.
5. In Authentication → Users, create the three team accounts using their real email addresses and strong temporary passwords. Disable public email sign-ups.
6. Set each user's user metadata:
   - Lokesh: `{"full_name":"Lokesh Sharma","role":"Administrator"}`
   - Vishal: `{"full_name":"Vishal Vasita","role":"Researcher"}`
   - Megh: `{"full_name":"Megh Patel","role":"Researcher"}`
7. Ask each user to change their temporary password.
8. Commit the updated `index.html` and `README.md` to the GitHub Pages branch.

Only the anon/publishable key belongs in frontend code. Never expose the service-role key.

## Critical data-protection limitation
This update authenticates access to the app interface, but patient records remain in browser `localStorage`. They are not shared across devices and are not protected by Supabase database Row Level Security. A person with access to that browser profile may still access its local records. Do not enter identifiable patient data.

Before real clinical use, migrate patient records to a server-side database with appropriate Row Level Security, study-team access rules, audit logging, backup/retention controls, and institutional approval. The app's displayed role is not a substitute for database authorization.
