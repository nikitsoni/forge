# FORGE — Prep + Iron Tracker

One page, two programs: the 10-week interview prep plan (14 → 30 LPA) with a DSA problem bank, and a self-optimising PPL training rotation. Runs on GitHub Pages; syncs across devices via Supabase.

## Deploy in ~10 minutes

**1. Supabase (backend)**
1. Create a Supabase project (free tier).
2. SQL Editor → run `schema.sql`.
3. Authentication → Providers → enable **Email** (optionally disable "Confirm email" for instant sign-in).
4. Project Settings → API → copy the **Project URL** and **anon public** key.

**2. Configure + deploy**
1. Open `index.html`, find the `BACKEND CONFIG` block at the top of the `<script>` and paste your URL + key into `SUPABASE_URL` / `SUPABASE_KEY`. (The anon key is safe to ship — RLS locks every row to its owner.)
2. Push to a GitHub repo → Settings → Pages → deploy from `main` / root.
3. Open the site — a sign-in prompt appears once per device. Same account everywhere = synced state. The header chip shows sync status; tap it to sign in/out.

Without the config filled in, the app still works in local-only mode (localStorage).

## Training rules (the rotation engine)

- Strict **PUSH → PULL → LEGS** order; football doesn't advance the cycle.
- Minimum **4** training days/week (football counts), never more than **3** in a row.
- No heavy legs the day right after football.
- Tap any day in the week strip to change it — every later day in the week re-plans itself around your change. Logged sessions and FOOTBALL fixtures are never rewritten.
- Tune the rules in the `TRAINING RULES` constants (`MIN_SESSIONS`, `MAX_CONSEC`).

## The programs

- **Prep**: 5 phases / 10 weeks — Resume defense → Own your story → LLD machine coding → HLD + articulation → Apply + convert.
- **DSA bank**: ~46 curated LeetCode problems in 10 topics, ordered. Ticking a problem auto-counts toward the 5/week target.
- **Weekly review**: LOG tab → write a reflection → "Copy review prompt for Claude" packages the whole week (tasks, problems, sessions, reflection) for a quiz + retro.