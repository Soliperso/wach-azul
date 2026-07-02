# STATE — Wach/Azul Quiz

## Session 2026-07-02 — initial build

### What changed
- Full v1 app built from scratch (Flutter 3.44, iOS-only, portrait-locked):
  language pick → self-ID → listening (5) → speaking (3, attempt/skip,
  audio discarded immediately) → vocab speed round (7, 7s timer) →
  animated 9:16 score card → share_plus export → optional email capture.
- Modular, feature-first structure: `features/quiz|results|waitlist` +
  `core/` (theme tokens, routing, data, analytics). All colors/font sizes
  live in `core/theme/` only.
- Backend behind `QuizRepository`: local stub by default; Supabase
  implementation activates when `SUPABASE_URL` / `SUPABASE_PUBLISHABLE_KEY`
  are passed via `--dart-define`. No live Supabase project yet (Ahmed's
  call: wire later).
- `supabase/migrations/20260702000000_init.sql`: quiz_results + waitlist,
  RLS inline (insert/select own rows; waitlist insert-only). Edge Function
  stub `score-production` returns 501, not wired to UI.
- Draft quiz content (Darja + Kabyle) and 5 tier names in single const
  files; placeholder chime audio in `assets/audio/` — **all marked for
  Ahmed's review/re-record before launch**.
- Tests: 12 unit tests (scoring, tiers, content invariants) + an
  end-to-end integration test driving the whole flow on the simulator.
  The E2E run caught and led to two real fixes: `record` upgraded
  5.x → 7.x (5.x shipped a broken record_linux that failed the iOS
  build), and the score card was rebuilt on a fixed 360×640 design
  canvas scaled with FittedBox after overflow errors at small sizes.
- GitHub publishing skipped for now (Ahmed's call, 2026-07-02); repo is
  local-only on `main`.

### Checker pass
1. `flutter analyze` — clean, no ignores added.
2. RLS — no RLS-checker skill installed in this environment; migration
   manually reviewed against CLAUDE.md policy spec instead.
3. Secrets grep in `lib/` — clean.
4. Scope — no extra tables or screens. Three packages beyond the
   CLAUDE.md list were needed: `go_router` (core/routing), `audioplayers`
   (playing bundled clips), `path_provider` (temp files for share/record).
5. ui-ux-pro-max skill not installed in this environment — design tokens
   were hand-built in `core/theme/`; tokens-only rule verified by grep
   (raw hex only in app_colors.dart, fontSize only in app_typography.dart).

### What's next
- Ahmed: review/replace draft content + record real audio (Week 0 items).
- Provision the Supabase project, run the migration, pass the two
  dart-defines, verify RLS with the checker skill.
- Week 2: score card design iteration, TestFlight to 5 friends.

### Open questions for Ahmed
- "Both" track currently mixes 3 Darja + 2 Kabyle listening items (4+3
  vocab, 2+1 speaking) and shows the Darja tier name — OK?
- Tier names/taglines are drafts (roadmap says draft 10, keep 5 — these
  are 5; want 5 more to choose from?).
- Admin dashboard decision (2026-07-02): use Supabase Studio +
  docs/METRICS.md queries; no in-app admin (keeps CLAUDE.md scope freeze).
