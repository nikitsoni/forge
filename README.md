# FORGE — Prep + Iron Tracker

One page, two programs: the 10-week interview prep plan (14 → 30 LPA) and the PPL training rotation. Works instantly on any device from the browser; add Supabase for cross-device sync.

## Deploy in ~10 minutes (your usual flow)

**1. GitHub Pages**
1. Create a repo (e.g. `forge`), push `index.html`.
2. Settings → Pages → Deploy from branch → `main` / root.
3. Open `https://<username>.github.io/forge/`. It already works in local-only mode (localStorage).

**2. Supabase (for multi-device sync)**
1. Create a new Supabase project (free tier is fine).
2. SQL Editor → paste and run `schema.sql`.
3. Authentication → Providers → make sure **Email** is enabled.
   - Optional: turn off "Confirm email" under Auth settings if you want instant sign-in.
4. Project Settings → API → copy the **Project URL** and **anon public** key.
5. Open the site → SYNC tab → paste both → Connect → create an account.

Sign in with the same email on your phone and laptop; state syncs on every change (debounced, last-write-wins).

## How it works

- All app state is one JSON blob per user in `app_state` (tasks, workout logs, day overrides). RLS restricts every row to its owner — the anon key is safe to ship in the HTML.
- localStorage is the always-on fallback; on first sign-in, local state is pushed up.
- Tap any day in the week strip to cycle its session type (PUSH → PULL → LEGS → REST → FOOTBALL) — for rain-moved football, deload days, etc.

## The seeded programs

- **Prep**: 4 phases / 10 weeks — Own your story → LLD machine coding → HLD + articulation → Apply + convert.
- **Training**: PPL weekly template — Sun PULL · Mon LEGS · Tue REST · Wed PUSH · Thu PULL · Fri REST · Sat FOOTBALL (override Saturday when football is off).