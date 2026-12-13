# Dr Pocket: handoff

Where the project stands, how it fits together, and what comes next. README.md covers running the
3D app and rebuilding the models; this file adds the rest. Current as of 24 Nov 2026.

## At a glance

- **Live:** https://dr-pocket-two.vercel.app
  - `/health/` is **My health**, the personal health journal (the main product now; installable on the phone).
  - `/` is the 3D body and scan-report explainer; `/shoulder/` is the shoulder walkthrough.
- **Repo:** `septumusrex69/Dr-Pocket`. Every push to `main` deploys automatically. Work happens on branch
  `claude/exciting-shannon-bia9g9` and is fast-forwarded into `main` when the user says "push to main".
- **Hosting:** Vercel, team "Team Raptor", project `dr-pocket`
  (team `team_NqhNnG5PYU2gClsXdgoQMbOE`, project `prj_o7cwssWLQt53fCWMZcvzEJ8cFOTw`).
- **Database:** Supabase project "Dr Pocket" (`lpdvppqtpatbzvrrgdnr`, eu-west-3, org Team Raptor, Pro plan).
- **Vercel environment variables (all sensitive):** `ANTHROPIC_API_KEY`, `VAPID_PRIVATE_KEY`, `CRON_SECRET`
  (also guards usage logging). Optional, set by the owner: `ANTHROPIC_ADMIN_KEY` (credit view for all software).
  The same `CRON_SECRET` is stored in the database table `private.app_secrets` (name `cron`).
- **Live on main (12 Dec):** `6cb9475`, Clean time (substances, counter, uses and cravings, reasons to stop, report) and `.claude/settings.json` allowing Supabase SQL without prompts.
- **Earlier, live on main (as of 24 Nov):** `834aa1e`, offline mode (first version), one report + For you card, petrol app
  icon, Claude usage and credit, routines, the report-format fix.
- **Waiting on the work branch (`cbe9ff4`), not live until the owner says "push to main":** the 22 Nov offline fix
  for a dead-but-connected signal (time limits, instant start, self-hosted font, never a blank page). The owner hit
  a white page in the Kruger with the live version; this is the fix. After it goes live the owner must open the
  app once with good signal (open, wait ~10 s, close, open again, tap Timeline) before going without signal.
- **The user's account:** one user so far (the owner). One problem, "Right Sholder" (the typo is the user's own title).

## Open items

1. **Supabase dashboard (no tool for it here):**
   - Authentication → URL Configuration: Site URL `https://dr-pocket-two.vercel.app/health/`; Redirect URLs
     `https://dr-pocket-two.vercel.app/**` and `https://*-team-raptor.vercel.app/**`. Until then, confirmation,
     sign-in-link and password-reset emails point at localhost.
   - Authentication → SMTP: Resend (`smtp.resend.com`, port 465, user `resend`, a Resend API key), sender
     `drpocket@bredellferreira.co.za` (chosen 16 Nov). The built-in mailer sends only a few emails an hour.
2. **Evening reminder not yet switched on by the user:** `push_subscriptions` was empty on 17 Nov. The user has
   step-by-step instructions (open from the Home Screen icon → Settings → Evening reminder → Allow). The first real
   send (cron + web push to an iPhone) has not happened yet; if it fails, check the Vercel function logs for
   `api/evening`.
3. **Not checked on a real iPhone yet:** pinch-to-zoom on the pain chart, the full-width fix (pages used to be
   shrunk by Safari; see Gotchas), and the sideways (landscape) layout.
4. **Older plan points not built:** optional auto-delete of data (never / 6 months / 1 year).
5. **Claude usage and credit (live):** to count other software
   too, the owner must create an Admin API key in the Claude Console (Settings → Admin keys; organisation admins
   only) and add it in Vercel as `ANTHROPIC_ADMIN_KEY`. Until then the credit estimate subtracts Dr Pocket's spend
   only and says so. The owner also types the balance from the Anthropic billing page once.
6. **Reports:** 12 Dec: a third Last 30 days draft (13 Nov – 12 Dec, 118 entries, id `3aa11507-…`) saved in one SQL
   insert. The owner wants as few approval prompts as possible: Claude may not add permission allow rules itself;
   the owner can choose Auto mode or allow `mcp__Supabase__execute_sql` themselves. 10 Dec: a second Last 30 days draft (11 Nov – 10 Dec, 106 entries, id `e2fe3234-…`) saved the same
   way; the owner added a 14:07 entry while it was being made, so its narrative was updated to include E106. 4 Dec: a Last 30 days report (5 Nov – 4 Dec, 96 entries) was saved in the app as a Draft
   (`reports` id `5d3affea-…`), source read from the database by SQL, narrative written in-session to the app's
   rules and checked with the same `clean()`; the owner reviews and confirms it in the app. 25 Nov: a November monthly PDF (draft, not saved in the app) was made for the owner from their
   journal in the sandbox, with the narrative written in-session to the same rules and schema. Claude has written a real report (weekly, 13–19 Nov, 19 Nov) and the wording stayed inside the
   rules. Vercel Chromium PDF works (`GET /api/report-pdf?check=1`). The owner has not yet made, reviewed and
   downloaded a report from the app itself on the phone.
7. **SQL approval prompts:** the owner wants Supabase SQL to run without asking. Claude may not add a standing allow
   rule itself (the safety check refuses it as undermining oversight). The owner can choose **Auto** in the mode
   menu, or commit `.claude/settings.json` with `{"permissions":{"allow":["mcp__Supabase__execute_sql",
   "mcp__Supabase__apply_migration"]}}` themselves. The Supabase connector's own confirmation for SQL that deletes
   data stays either way.
8. **Logo options (20 Nov):** seven directions shown (A current, B pocket, C D-plus monogram, D pulse cross, E flat
   cross, F talk bubble, G word mark); the owner has not chosen. Suggested B, or E to keep the current look.
9. **Journal edits made by Claude on request:** 20 Nov the merged 08:52/09:03 notes were split; 23 Nov a date-only
   driving note was added and extended with the owner's collarbone/neck-stretch notes (24 Nov). 4 Dec: four entries
   added for that night and morning (02:00 woke from pain 3; 06:00 "1.5 to 2" stored as 2, pain is a whole number;
   07:00 after exercises 0; 08:54 still 0). 10 Dec: four more (9 Dec date-only: 3 km walk, pain 0; 9 Dec
   date-only: carried 5 kg water 40 m and the washing; 10 Dec 08:00 pain 2; 13:02 overview of the pain-free days since
   6 Dec, walking with the shoulder-blade muscle, and possible causes in `triggers`). 12 Dec: 14:00 exercise, pain 0; 16:08 after 30 min sitting at a coffee
   shop on the phone, pain 1 and stiffness ("stiff for 2 or 3 days"). The owner's interrupted 11 Dec note (sharp pings
   during a new physio exercise, good night's sleep on the back) was added on 12 Dec at 11 Dec 07:45, when it was sent. Keep the owner's
   wording when doing this; the edit history keeps earlier versions.

## My health (`/health/`)

The user asked (16 Nov) for: log in, create problems tied to a body area, document everything about each one (dated
notes, X-rays and files, dictation like Raptor/Remus), log exercise, use it on the phone like Remus, and draw a
report over a chosen period that Claude analyses. Then: an end-of-day check-in with a 21:00 reminder, and two
kinds of report (for themselves, and for a clinician).

### Design source of truth

The user's **"Dr Pocket Complete Brand + App Guide"** (16 Nov 2026, 13 pages). Key rules:
- Four-part folded cross (turquoise top, teal left, navy bottom, red right) with transparent seams; wordmark in
  Montserrat italic; palette #0B2342 navy / #006F7F petrol teal / #00C7D9 turquoise / #EF2B3F red / #E6F8F8 mint /
  #F6FAFB off-white; red only for critical emphasis; **no tagline** ("Healthcare in Your Pocket" is not approved).
- Appearance: Light (default) / Dark / High contrast / System; same layout in all.
- Trust: never invent times or pain scores (missing is unknown, never zero); charts show recorded data only;
  summaries cite dated entries; patient-reported language; no diagnosis; AI only after explicit consent.
- The guide also says "no Supabase/login without approval". That line came from the old handoff; the user had
  already asked for phone login, so it was kept (and the user was told).

The user is particular about look and feel and rejected several rounds (six "skins", then many icon options).
Show screenshots of visual changes before going live, and keep explanations plain.

### Screens and features

- **Navigation:** Home | Problems | Add Note (centre) | Timeline | Reports. The gear (top right) is Settings:
  Appearance, Evening reminder, account, install help, Tools (3D body, scan explanation, shoulder walkthrough),
  privacy, delete account.
- **Home** (reordered 13 Dec): greeting and today's line, Add note / New problem (Log exercise moved into each
  problem), your problems (each card shows up to two of its goals with bars), check-in, Clean time, end-of-day check-in card, active problems with stats,
  recent entries, doctor summary link, tools.
- **Problem:** header (title, clinician diagnosis or area, status), tabs:
  - **Overview** (default since 13 Dec, at the owner's request: "everything about the problem is in the problem"):
    Log exercise and Add a goal buttons, that problem's goals with progress bars, pain (latest, 7-day average and
    the week before), the pain chart, and the latest three entries.
  - **Timeline:** stats (tracking days, entries, average pain), the **pain chart**, then the timeline.
  - **Insights:** descriptive counts only, worked out on the device (symptom frequency, pain distribution with
    "not recorded", activities recorded together, triggers/relief written down). Export PDF.
  - **Exercise**, **Media** (files grid, upload), **Details** (edit, archive, delete).
- **Pain chart** (17 Nov, like a stock chart): drag to move through time, pinch or scroll to zoom, double-tap a day
  to see just that day by the hour, tap a dot for its entry. Buttons Day / Week / Month / 3 months / All, ‹ › arrows,
  Today, Pick a day, − / +. Can move back at least 30 days; "All" starts at the first score. Day names and midnight
  lines when a few days are visible. Up to ~10 days joins every score; longer joins the daily average. Scores with
  no recorded time are hollow dots. The overview strip that was under it was removed at the user's request.
- **Timeline:** one heading per day ("Today", "Yesterday", "Saturday, 14 November"); that day's entries are rows in
  one card showing only the time ("No time" if only the date is known). Today open, earlier days folded. Search,
  filter (notes / exercise / with pain), day picker.
- **Works without signal (20 Nov, for a 3-day trip to the Kruger):**
  - `public/sw.js` keeps the app's own files on the phone (network first with a 5 s limit, so it is never stuck on
    an old version) and the last copy of every database read (8 s limit). Open the app once with signal after a
    release so the phone has it.
  - `src/health/db.js`: notes, exercise, routines logged and check-ins saved offline go into an IndexedDB outbox
    (`drpocket` db, store `outbox`; files as blobs on a note saved offline). New entries get their id on the phone,
    and upload uses upsert on id, so a retry can't make a duplicate. Edits and deletes are queued too. `sync()`
    runs on the `online` event, when the app comes back to the screen, every 45 s while something waits, and from
    Settings → No signal? → Upload now.
  - While online, `warmOffline()` keeps a full copy of the journal, problems and routines (store `snap`), so any
    screen works offline. Lists merge in what is waiting ("Not uploaded yet" tag). A banner says when there is no
    signal and how many changes wait.
  - Sign-in: without signal an expired session is kept (`auth.session()` falls back to the saved one; a refresh
    failure is not treated as a sign-out); it refreshes when signal returns. Supabase retries are off
    (`db: { retry: false, timeout: 15000 }`) because they made each offline screen wait about 7 s.
  - **22 Nov fix (white page in the Kruger):** the phone said "online" with no usable signal, so requests hung
    instead of failing (airplane mode fails instantly, which is why the first test worked). Now: every Supabase
    request and sign-in call has a time limit (`timedFetch`: 9 s data, 6 s sign-in, 90 s file uploads); after a
    failure the app works from the phone for 60 s (`net.down()`); copies served by the service worker carry
    `x-dp-offline: 1` so the app knows; the app starts at once from the sign-in saved on the phone and checks it
    in the background; Montserrat is served from `/public/fonts` (no Google stylesheet that can block the page);
    `health/index.html` shows "Opening Dr Pocket…" and, after 10 s without a start, a message with "Open without
    signal" (sets `drpocket.forceOffline` for 10 minutes) and "Try again". The service worker only keeps genuine
    copies (camp Wi-Fi login pages are refused) and drops older copies only once the new one has the app.
    Sync clears auth-js's 60 s refresh-failure cooldown (`lastRefreshFailure`) so uploads start as soon as signal
    returns. `window.__dp` exposes `sb`, `sync`, `net`, `outbox` for checking from a console.
  - Not offline: creating or editing problems and routines, adding files to existing entries, reports, AI.
- **One save, one note (20 Nov):** the old rule that joined a note saved within 15 minutes onto the previous
  note is gone (it merged two observations and overwrote the first pain score). Only an identical repeat within
  2 minutes (double tap) is ignored. The 20 Nov 08:52 / 09:03 notes it had merged were split back by SQL.
- **Add note:** own words first, with dictation. When: Just now / Date and time / Date only (`time_known=false`).
  Optional pain 0–10, symptom chips, **activities (several at once)** from a list (Computer work, Sitting,
  Standing, Walking, Driving, Phone use, Housework, Lifting / carrying, Exercise, Sport, Gardening, Sleeping,
  Lying down, Resting, + Other) with a free-text **"How long, how far?"**, then triggers / relief / impact, files.
  Each save is its own note (the 15-minute merge was removed on 20 Nov; see above).
- **Entry page:** original words, all fields, written-down time, edit history ("earlier versions").
- **Log exercise** (`#/exercise`): two ways. **A routine** (default): pick one of your routines, untick anything
  skipped, optional total minutes. **One exercise**: name (remembers previous names), sets, reps, kg, min, km.
  Both: when, pain during/after, notes with dictation.
- **Routines** (`#/routine/new`, `#/routine/<id>`; added 18 Nov): a named set of exercises or stretches, built once
  ("Stretching routine": hand behind the back, fingers up the wall…, each with optional sets/reps/hold), or just a
  name with no list ("Jannie exercises", "Biokinetics exercises"). Reorder, remove, notes. Removing a routine
  archives it; logged sessions stay. A logged routine is an ordinary `kind='exercise'` entry with
  `exercise = { name, routine_id, items: [{ name, detail, done }], minutes }`, so reports and the timeline read it.
- **Clean time** (`#/clean`, added 12 Dec at the owner's request): substances the person wants to stop, cut down
  or keep track of (presets Alcohol, Vape, Cigarettes, Cannabis, or any name; unit such as drinks / sessions; goal
  Stop completely / Cut down / Just keep track; "when did you last use it" sets `clean_since`). The counter runs from
  the latest use (or `clean_since`) and ticks every 30 s; longest stretch, days used of the last 30, cravings got
  through, a 30-day strip (clean / craving got through / used). Log **I used** (when, how much, what was going on,
  notes) or **I had a craving** (strength 0–10, reasons, notes) at `#/sub/<id>/log?t=use|craving`; history per day
  with delete; edit or stop tracking at `#/sub/<id>/edit`. **Clean time report** (`#/clean/report?d=7|30|60|90`):
  worked out on the phone, Save as PDF (print) or Share as text; not part of the Claude-written report. Home shows
  a Clean time card with each counter. A "Need to talk to someone?" card (SADAG 0800 567 567, SADAG substance line
  0800 12 13 14, Lifeline 0861 322 322, 112) is on these screens. Tables `substances` and `substance_logs`
  (migration `0007_clean_time.sql`, applied 12 Dec, RLS own rows). Read offline from the saved copy; logging needs
  signal (not in the outbox yet). Wording is kind on purpose: logging a use says starting again is part of it.
  **Reasons to stop** (added 12 Dec, migration `0008_clean_time_reasons.sql`, column `substances.reasons`): ticked
  from a list (My health, Healing my shoulder, A clear head, Better sleep, My mood, Family, Save money, Fitness, Work,
  Feel in control, + Other) plus "In your own words" (`why`). Shown under the counter, at the top of the I used /
  craving screens, and in the clean time report.
- **Goals** (`#/goals`, added 13 Dec at the owner's request; migration `0009_goals.sql`, tables `goals` and
  `goal_logs`): what the person wants to be able to do again, as a **Realistic target** or a **Big goal** (may not be
  realistic; to ask the doctor). Measured as a number with a unit and a goal value (km, kg, minutes; "lower is
  better" option) or as yes / no ("Can I lift my arm above my head?"). Optional problem, date, why it matters, and
  what the doctor or physio says (Not discussed yet / Realistic / Not yet, maybe later / Not realistic, plus their
  words) and "Ask about this at my next appointment". Each "Where are you now?" is a `goal_logs` row; the first is
  the starting point. Detail shows now vs goal, % of the way (now ÷ goal; for lower-is-better, from the start), to
  go, best, a line over time with the goal line, and history. **For your next appointment** (`#/goals/discuss`):
  each goal to ask about with where the person is now, what the doctor said, and a suggested question; Save as PDF
  (print) or share as text. Home card shows up to three goals with bars. Ideas list: Walk, Run, Lift, Carry, Swim,
  Computer work without pain, Drive, Lift my arm above my head, Sleep on my right side, Sleep through the night.
  13 Dec: two goals added for the owner from their own words: "Walk 10 km" (Big goal, starting point 3 km, "I can walk
  2–3 km, not more") and "Lift 10 kg" (Big goal, starting point not recorded); then three realistic targets: "Computer
  work for 2 hours without pain" (start 20 min, from the journal's 10–40 min), "Sleep through the night without waking
  from pain" and "Sleep on my right side" (yes / no, not checked yet). Not offline for saving yet.
- **End-of-day check-in** (`#/checkin`): "your day so far" summary (on the device), day rating 1–5, overall pain,
  sleep hours and quality, energy, mood, a line of words. Saved as a `kind='day'` entry (General, no problem).
- **Evening reminder:** 21:00 South African time. Vercel cron `0 19 * * *` → `api/evening.js` calls the database
  function `evening_digest(secret)` (per device: today's counts only, never words; skips people who already did
  the check-in) and sends web push (`web-push`, VAPID). The notification opens the check-in. Devices subscribe in
  Settings (rows in `push_subscriptions`). iPhone: only from the Home Screen app, iOS 16.4+.
- **Reports** (rebuilt 18 Nov to the owner's reporting brief; reference PDFs were "Improved doctor/personal report"):
  - **Rolling periods (3 Dec):** the picker is Day | 7 days | 30 days | 60 days | 90 days | Year. 7/30/60/90 are
    the N days ending on a chosen day (default today); types `week`, `d30`, `d60`, `d90` (`SPAN_DAYS`, `isSpan()` in
    `report.js`). They use the day-by-day chart (date labels, no per-day reading counts above 45 days), the last 7
    days hour by hour, and the compact Record section. The calendar-month type `month` is no longer offered, but old
    monthly reports still open.
  - **Picker (older notes):** About (problem or all), Daily / Weekly / Monthly / Yearly, a date (day; week ending on a day =
    the 7 days up to it; calendar month; calendar year). A live box shows the period, start and end, and coverage
    ("Entries recorded on 5 of 7 days · 12 days still to come") worked out on the device before anything is sent.
  - **One report** (changed 18 Nov at the owner's request; it used to have "For my doctor" / "For me" versions):
    the report itself is concise and neutral, for the person and their doctor alike, and is what the PDF holds.
    A short **For you** card under it (in the app only, never in the PDF) gives easier-after / harder-with,
    questions to ask and what to track next. One Claude call writes both (`narrative.doctor`, `narrative.for_you`).
    Older two-version reports open as one report; their "For me" text fills the For you card.
  - **Order:** identity and range → pain graphs → summary and stat cards → activities, symptoms and events →
    questions and missing information → patient additions and clarifications → chronological source table.
  - **Graphs** (SVG, 0–10 always): daily = 00–24 h with real times; weekly = seven day panels ("No entries",
    "Pain not scored", "Still to come"); monthly = daily average recorded pain with lowest–highest bar, readings per
    day and a coverage row, then (25 Nov) **the last 7 days of the month hour by hour** in the weekly day-panel style
    (the last 7 days that have happened, so a month in progress shows the 7 days up to today); yearly = monthly average (mean of daily averages) with coverage per month and a
    monthly detail table (plus a daily chart per month on screen). Lines break across missing days and gaps over
    6 h; untimed readings sit in a "No time" column; check-ins are square markers.
  - **Record section, monthly and yearly (25 Nov):** instead of every entry, a **Day by day** table (month only: one
    row per day with entries, its E-number range, pain low–high and average, top activities, the day's highest reading
    and the lowest after it with the start of the note) and **Key entries in full** (entries behind the significant
    events, the "mention promptly" points and corrections). On screen a folded "All N entries" list keeps every
    E-number reachable (tapping a ref opens it); the PDF leaves it out and says the full journal is in the app. The
    section no longer forces a new PDF page. November went from 13 to 7 pages. Daily and weekly reports still list
    every entry.
  - **Significant events** are found in code, max 4 on the charts with numbered orange badges, explained right
    below: first-ever notable symptom (tingling, numbness, weakness, swelling, spreading pain, locking), highest
    recorded pain (with what came before it, or "timing unclear" for untimed same-day activities), sleep
    disturbance (grouped when on many days), biggest rise of 3+ points within 24 h (the title names both dates when the rise spans midnight; fixed 25 Nov).
  - **Report format (19 Nov fix):** the JSON schema Claude fills in defines its repeated item shapes once
    (`$defs` claim/act/seq). Written out in full, the report plus For you schema was refused by Anthropic with
    "The compiled grammar is too large" (400, shown to the user as a generic error). If that ever happens again,
    `write()` falls back to two calls (report, then For you).
  - **Grounding:** every number is calculated in `src/health/report.js`; Claude only writes explanations, each with
    E-number refs; the server drops any statement whose refs do not exist. Tapping an E-number scrolls to the row.
  - **Patient review:** after reading: "Does this report accurately reflect your experience? Is there anything
    you'd like your doctor to know?" → "Looks accurate — finish" or "Add or correct something" (typed or dictated).
    Added context goes straight into section 05. A correction names an entry (optionally with a corrected pain
    score) or a report statement; it waits as "pending" until the person taps "Confirm and update report", which
    recalculates the stats and charts and asks Claude to rewrite (old wording kept in `content.versions`). The
    original entry is never changed; the table shows both values. Reports are Drafts until confirmed; download and
    share are only allowed once confirmed ("reviewed by the patient, not verified by a clinician").
  - **PDF:** `api/report-pdf.js` renders the very same HTML in headless Chromium (`@sparticuz/chromium` +
    `puppeteer-core`, Montserrat and the logo embedded), A4, table headers repeat on each page, rows kept whole,
    footer with report type, range and page numbers. On iPhone the PDF opens the share sheet (Save to Files, Mail,
    WhatsApp); elsewhere it downloads.
  - **Storage:** `reports.content.v = 2` holds the period, time zone, generation time, a snapshot of the entries
    used (`source`), the narrative, the review (additions, corrections) and earlier versions. Older reports
    (feedback / doctor summary from 16–17 Nov) still open in their old layout.
- **Claude usage and credit** (`#/usage`, from Settings; added 18 Nov): every Claude call (report, report update,
  scan explanation, body question) is logged with its tokens and an estimated cost from list prices
  (`api/_usage.js`, table `ai_usage`). Everyone sees their own Dr Pocket spend this month by action, and recent
  calls. The owner (row in `private.owners`) also sees **Claude credit**: Anthropic has no API for the remaining
  balance, so the owner enters the balance from the billing page (saved with its time) and `api/credits.js`
  subtracts everything spent since. With `ANTHROPIC_ADMIN_KEY` set it reads Anthropic's cost report (all software
  on the account, by API key, 4-24 h behind; Dr Pocket's own later calls are added on top) and names each API key,
  marking Dr Pocket's. The Reports screen shows what recent reports cost each.
- **Dictation** (`src/health/dictate.js`): the browser's own speech recognition (free; en-ZA, af-ZA, en-GB), keeps
  listening through pauses. Fixed 17 Nov: on iPhone Safari words are rarely marked "final" until the session ends,
  and Stop used to keep only the final words (2–3 words). Now the text on screen is what is kept, pauses carry on,
  and repeated phrases are de-duplicated. Remus has the older version of this code and likely the same bug.

### Database (Supabase, all migrations applied; files in `supabase/migrations/`)

- `0001_health_journal.sql`: `problems`, `entries`, `files` (private bucket `health`, path
  `uid/<problem>/<uuid>-name`), `reports`; RLS owner-only on every table; `delete_my_account()`.
- `0002_structured_entries.sql`: `problems.diagnosis` (clinician-confirmed), status `archived`; `entries.time_known`,
  `symptoms[]`, `activity`, `triggers`, `relief`, `impact`, `updated_at`, `edits` (history trigger).
- `0003_checkin_push_feedback.sql`: entry kind `day` + `checkin` jsonb; `reports.kind`; `push_subscriptions`;
  schema `private` with `app_secrets`; functions `evening_digest`, `drop_push_subscription` (secret-checked).
- `0004_activities.sql`: `entries.activities[]` and `activity_detail`; `activity` kept as the joined text so older
  code still reads it; history trigger includes them.
- `0005_routines.sql`: `routines` (name, problem, `items` jsonb [{name, detail}], note, archived), RLS owner-only.
- `0006_ai_usage.sql`: `ai_usage` (read own; written only through `log_ai_usage(secret, …)` with the cron secret),
  `private.owners`, `private.credit_baseline`, and owner-only functions `is_owner`, `owner_ai_usage`,
  `get_credit_baseline`, `set_credit_baseline`. Applied; the owner's account is in `private.owners`.
- The 8 entries copied from the user's phone notes (14–16 Nov) have `time_known=false` (the notes had dates only).

### Code (`health/index.html`, `src/health/`, `api/`)

| Path | What it is |
|---|---|
| `health/index.html` | Page shell, manifest and icons, Montserrat, pre-paint appearance script |
| `src/health/app.js` | All screens and routing (hash routes), the pain chart, timeline, forms, reports, settings, push sign-up |
| `src/health/db.js` | Every Supabase read and write; `reports.draw` calls `/api/progress`, `reports.pdf` calls `/api/report-pdf`; `routines` |
| `src/health/report.js` | Reports, the deterministic half: periods and time zones, the model (days, months, stats, events, activities), SVG charts, the report HTML and its CSS. Used by the app, `api/progress.js` and `api/report-pdf.js` alike |
| `src/health/config.js` | Supabase URL and publishable key, storage bucket, VAPID public key (all public by design) |
| `src/health/dictate.js` | Dictation |
| `src/health/icons.js` | Line icons; `mark()` and `lockup()` use the logo files in `public/brand/` |
| `src/health/appearance.js` | Light / Dark / High contrast / System |
| `src/health/health.css` | All My health styles, tokens per appearance |
| `api/progress.js` | Creates a report (both versions in one Claude Opus 5.5 call, structured output, consent required) or rewrites one after confirmed corrections (`action: 'regenerate'`) |
| `api/report-pdf.js`, `api/_pdf.js`, `api/_font.js`, `api/_logo.js` | PDF export of confirmed reports; Chromium launcher; embedded Montserrat and logo. `vercel.json` gives it 60 s, 2 GB and includes the Chromium files |
| `api/evening.js` | The 21:00 reminder sender |
| `api/_usage.js`, `api/credits.js` | Logs each Claude call's tokens and estimated cost (`askForJson({ track })`); the owner's credit overview (Admin API cost report when `ANTHROPIC_ADMIN_KEY` is set) |
| `public/manifest.webmanifest`, `public/sw.js`, `public/offline.html` | Installable app; the service worker caches no app code (as in Remus), shows an offline page, and handles push |
| `public/brand/` | Logo master files and their README |
| `public/icons/` | Phone icons `icon-180` (iPhone, square), `icon-192`, `icon-512`, `icon-maskable` |

### Logo and app icon

- `public/brand/` holds the **vector master** rebuilt on 16–17 Nov from ChatGPT's low-resolution originals: the
  outline was measured from the image and rebuilt as clean geometry (~95% overlap), with transparent gaps, brand
  colours, gradients fitted to the original's shading, and a soft shadow where the arms fold. Wordmark: Montserrat
  Bold Italic converted to outlines ("Dr" #0B2342, "Pocket" #17465E). Files: symbol (colour / white / navy),
  horizontal (navy text / white text / one-colour navy / one-colour white), stacked, app icons, PNGs, README.
- The app header uses the horizontal SVGs (white-text version in dark mode); sign-in screen and favicon use the
  symbol; the 3D body page header uses it too.
- **App icon (changed 18 Nov):** petrol background (#6FC9D3 bottom-left to #0C7E8E top-right) with faint white
  flowing lines; the glossy cross 20% bigger than before, with a medium white outline and a soft white glow behind
  it so the teal arm stands out. Built by editing the three `dr-pocket-app-icon*.svg` files (a white-stroked copy
  and a blurred copy of the cross under the cross); PNGs rendered from them. The previous silver set is described
  below.
- **Previous app icon (17 Nov):** silver background (#F7F9FA → #C9D3DA, top to bottom) with very faint navy flowing
  lines and a glossy version of the cross (sheen, edge highlight, soft shadow). iPhone version has square corners
  (iOS rounds them); Android's maskable version keeps the cross in the safe zone. The Android start-up colour is
  `#EEF2F4`. The user tried and rejected: dark navy, light-to-teal, a dozen flat variants, petrol teal with lines.
- The Python and Playwright scripts that built the logo and icons live in the session scratchpad, not the repo.

## The 3D app (`/`)

1. **3D body** from BodyParts3D, one compressed model per body system in `public/models/`: turn, zoom to the cursor,
   double-tap to zoom, tap a part to name it, search, show/hide/see-through each system, one-tap views and regions.
2. **Man / Woman** switch (the woman is the male model reshaped in code, with drawn female organs and vulva).
3. **Explain my scan report:** paste text, photos or a PDF (up to 8 pages); Claude returns findings mapped to model
   parts, plain explanations, quotes, a glossary and questions; follow-up questions.
4. **Narrated walkthrough** of the findings (camera director, pins, subtitles, browser speech).
5. **My reports:** a device-only IndexedDB archive with backup and restore (separate from the journal).
6. **Shoulder walkthrough** (`/shoulder/?case=healthy|bankart|slap|cuff|oa|tight`).

| Path | What it is |
|---|---|
| `index.html` | Main page (header now shows the logo and a My health button) |
| `src/main.js` | Viewer core, camera director, Man/Woman reshaping |
| `src/report.js`, `src/film.js`, `src/archive.js` | Scan report flow, walkthrough player, archive |
| `src/style.css` | Styles for the 3D app |
| `api/explain.js`, `api/ask.js`, `api/_shared.js` | Claude Opus 5.5 with structured output, prompt caching, per-IP rate limit, server-side fallback; logs sizes and outcomes only |
| `api/_vocab.js`, `public/models/vocab.json` | The only structure names Claude may use (`tools/build_vocab.mjs`) |
| `tools/` | Model pipeline (see README.md); `build_added.py` draws 90+ structures and the female organs |
| `shoulder/`, `public/shoulder/` | Shoulder walkthrough |
| `vite.config.js` | Three pages (`/`, `/shoulder/`, `/health/`) and `__MODELS_VERSION__` |
| `vercel.json` | Function limits (explain 300 s, ask 120 s, progress 300 s, evening 60 s), the cron, model caching, service worker headers |

## Conventions and gotchas

- **Going live:** the user says "push to main"; a fast-forward of `main` to the branch. The session's safety check
  blocks pushes to `main` unless the user's latest message clearly asks for it.
- **iPhone Safari width:** Safari shrinks the whole page if anything pokes past the screen edge. Date inputs used to
  do that (they ignore width unless `appearance:none`). `html,body` and `.page` use `overflow-x:clip` (not
  `hidden`, which would break the sticky header and scrolling).
- **Landscape:** the app may rotate (manifest `orientation: any`). A phone on its side (landscape, height ≤ 520px)
  gets the full width, a compact full-width bottom bar, cards side by side, and no big Add Note button where the
  bottom bar's Add Note already does the job. The floating bottom pill is only for screens ≥ 820 wide and ≥ 600 tall.
- **Test accounts:** none left (all deleted 18 Nov). Make a fresh one with SQL for screenshots and delete it after.
- **Web push on iPhone** works only from the Home Screen app. Notification permission is per device.
- **Secrets:** the cron secret and VAPID private key exist only in Vercel and in `private.app_secrets`; local copies
  were deleted. To rotate: generate new values, update both places (and VAPID: the public key in `config.js`; every
  device then has to turn the reminder on again).
- **3D viewer:** Y-up metres, front is +z, the body's right side is −x; renders on demand (call the redraw helpers);
  the groin cut-out (`clipSkin`, `vShape`) must stay in step with the drawn vulva; `curve()` is Catmull-Rom; drawn
  parts use `depthWrite`; model changes mean re-running the pipeline and committing `public/models/`.
  BodyParts3D quirks: the central canal only covers the neck; `classify.py` fixes bladder/gallbladder and
  oral/temporal mix-ups.
- **Testing** (scripts are in the session scratchpad, not the repo):
  - Build with `npm run build`, serve `dist/` and run `api/progress.js` behind a local stand-in server, with a fake
    Anthropic endpoint (`ANTHROPIC_BASE_URL`) that answers in the right JSON shape.
  - Playwright at iPhone sizes against the real Supabase project, signed in as the test account.
  - The sandbox needs `lpdvppqtpatbzvrrgdnr.supabase.co` allowed (done) and `NODE_USE_ENV_PROXY=1` for Node.
  - Dictation was tested with a fake recogniser that behaves like iPhone Safari (nothing final, repeated phrases,
    a pause that restarts the session).
  - Check a deploy with the Vercel deployments list.
  - Reports (18 Nov): a Node script renders every report type to PDF from the owner's real journal (read-only copy)
    and from 137 synthetic entries (gaps, long notes, untimed readings, check-ins, routines, a 00:30 entry), using
    local Chromium (`CHROME_PATH`); the PDFs were inspected as images. The API was run with stubbed Supabase and
    Anthropic (`fetch` intercepted). The app was driven in Playwright (iPhone 13, light and dark) with Supabase
    calls answered by Playwright routes, so no test account was needed: create → add context → correct a score →
    confirm and update → finish → download, plus building and logging routines.

## Ideas not yet built

- AI help to fill in symptom/activity fields from the user's own words (the guide leaves this to a later release).
- More joint walkthroughs (knee, hip, spine); a dedicated female model.
- Committing the test scripts to the repo.

## Sample input

A sample shoulder MRI report with mixed findings, for testing **Explain my scan report**: a partial supraspinatus
tear, a SLAP tear, biceps tenosynovitis, AC arthrosis and bursitis, plus normal subscapularis, cartilage and bone.
- Goal page: a clear **Edit** button now sits at the top of each goal (the old "Edit goal" link was hidden in the doctor box). Edit flow tested: changes save.
- Problem Overview: goals are now one compact list (dot = realistic target green / big goal amber, short "20/120 min" figure, thin bar), realistic targets first, then pain right under it.
- Owner's goals (13 Dec): added "Play guitar for an hour without pain" (target, 60 min, start 7) and "Run 5 km" (big goal, no start). "Sleep on my right side" is now "…for an hour" (60 min, start 5, about 5–10 min; not essential). "Sleep through the night…" is now % of nights (target 100, start 75, about 70–80%).
