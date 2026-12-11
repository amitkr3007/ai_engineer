# AI Engineer OS — 150-Day Challenge

A dark, responsive study dashboard built with Next.js, TypeScript and Supabase. It includes daily study logs, subject-hour tracking, LeetCode/NeetCode problem logging, project tracking, assessments and basic analytics.

## Requirements
- Node.js 20.9 or newer
- npm
- GitHub account
- Supabase account

## 1. Create a Supabase project
1. Create a project at https://supabase.com/dashboard.
2. Open **SQL Editor** and run the complete contents of `supabase/schema.sql`.
3. In Project Settings / API (or Connect), copy the Project URL and publishable/anon key.
4. In Authentication > URL Configuration, add your local URL `http://localhost:3000` to allowed redirect URLs. Add your Vercel URL after deployment.

## 2. Run locally
```bash
npm install
cp .env.example .env.local
```
On Windows PowerShell, use `Copy-Item .env.example .env.local` instead of `cp`.

Edit `.env.local`:
```env
NEXT_PUBLIC_SUPABASE_URL=https://YOUR_PROJECT.supabase.co
NEXT_PUBLIC_SUPABASE_ANON_KEY=YOUR_SUPABASE_PUBLISHABLE_OR_ANON_KEY
```

Then:
```bash
npm run dev
```
Open http://localhost:3000. Create your account from the sign-in screen.

## 3. Deploy to Vercel
1. Push this folder to a **private GitHub repository**.
2. In https://vercel.com, choose Add New > Project and import the repository.
3. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` under Environment Variables.
4. Deploy.
5. Copy the Vercel URL and add it to Supabase Authentication > URL Configuration > Redirect URLs.
6. Open the deployed app on your phone and use the browser's **Add to Home Screen** option.

## 4. Important security notes
- Never put a Supabase `service_role` or secret key in a `NEXT_PUBLIC_` variable or browser code.
- The app uses the public/publishable key and Row Level Security policies. Each signed-in user can access only their own rows.
- Keep the GitHub repository private if you prefer not to publish your study data structure and personal notes.
- Supabase Free projects may pause after a week of low activity. Your data remains stored; restore the project from the Supabase dashboard if paused.
- Vercel Hobby is intended for personal, non-commercial projects. Check current plan terms and usage limits before relying on it for a public/commercial product.

## Current MVP scope
- Email/password sign-in and account creation
- Cloud-synced daily logs
- Subject-hour totals against Phase 1 targets
- LeetCode / NeetCode problem log with patterns and difficulty
- Six starter projects with progress and GitHub URL fields
- Assessment history
- Weekly reviews with wins, weak areas and next actions
- Cloud-synced challenge start date
- Weekly study-hour visualization
- Responsive dark layout and installable PWA shell

## Planned next iterations
- Editable 150-day calendar with study / revision / rest day types
- Daily task checklist and recurring weekly review
- Topic-level syllabus and course lesson tracking
- Project milestones and evidence links
- Interview question bank and job application tracker
- CSV export, backup and PWA offline queue

## Phase 1 target allocation
The tracker uses 468 hours (39 study days × 12 hours) for Phase 1. Approximate subject targets across 6.5 weeks:
- GenAI: 117 h
- UiPath: 78 h
- Azure: 78 h
- Python + DSA: 65 h
- Power Automate: 58.5 h
- Docker: 19.5 h
- SQL: 19.5 h
- System Design / interview / revision: 32.5 h
