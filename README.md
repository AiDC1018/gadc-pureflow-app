# GADC PureFlow — Real Online PWA (Installable) + Supabase Cloud DB

This project is a real online ordering system:
- Customer login (Phone + 4-digit PIN) using Supabase Auth email/password (phone is converted to a hidden email)
- Customer profile saved in cloud
- Orders saved in cloud database
- Admin dashboard with admin-only access
- Installable PWA (Add to Home Screen)

## 1) Create Supabase project
1. Go to Supabase and create a new project
2. Copy:
   - Project URL
   - anon public key

## 2) Create database tables + RLS
Open Supabase SQL Editor and run the SQL in `supabase.sql`.

## 3) Set env vars
Copy `.env.example` to `.env` and fill:
- VITE_SUPABASE_URL=...
- VITE_SUPABASE_ANON_KEY=...

## 4) Run locally
```bash
npm install
npm run dev
```

## 5) Deploy (Vercel/Netlify/Cloudflare Pages)
Build command: `npm run build`
Output folder: `dist`
Add env vars in the hosting dashboard (same as .env).

## Admin setup
After you create your own admin account in the app, go to Supabase Table Editor → `profiles` and set `is_admin = true` for your user.
Then open `/admin`.

## Customer login model
Customers enter:
- Phone number (e.g. 09xxxxxxxxx)
- PIN (4 digits)

App converts phone to email internally like: `09xxxxxxxxx@pureflow.local`
Password = PIN

This enables secure RLS using Supabase Auth, without needing SMS OTP yet.
Later, you can upgrade to Phone OTP.
