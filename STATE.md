# STATE — Wach & Azul (kids app)

## Session 2026-07-03 (pivot) — full rebuild as kids app

### What changed
- **Product pivot executed**: repo rebuilt as the PRD Phase 1 kids app
  (docs/PRD.md — ages 3–8, Darja + Kabyle, games/voice/celebrations).
  Final adult-quiz state preserved in checkpoint commit d608a5b, then
  quiz/results/waitlist code deleted.
- **Foundation**: playful token overhaul (brighter palette + tints, chunky
  type scale, emoji size tokens, kidTapTarget), Fenni fennec mascot
  (CustomPaint, 4 moods), BouncyCard pressable surface, curriculum models
  + DRAFT content (5 units × 6 words × 2 languages, shared concept ids),
  ProgressStore (local JSON via path_provider; profile, completed units,
  stickers, word counts, daily time limit with date rollover), parental
  gate challenge, new GoRouter map with profile redirect.
- **Audio**: 60 placeholder TTS clips generated via
  tool/gen_placeholder_audio.sh (Majed/Arabic for Darja, Thomas/French
  for Kabyle) — DRAFT, must not ship (assets/audio/README.md).
- **Screens** built by three parallel agents: onboarding + parent zone
  (gate, progress, time limits), lesson flow (meet words → tap-what-you-
  hear → memory match → say-it-with-Fenni → night celebration + sticker),
  home journey map + sticker book + test suite.
- Supabase untouched (client wiring reserved for later phases; app is
  fully offline/on-device — PRD §7).

### Launch blockers (unchanged discipline)
- Ahmed: native-speaker review of all DRAFT words/spellings; real
  recordings to replace TTS placeholders; then TestFlight.

## Session 2026-07-03 (later) — visual polish pass

### What changed
- **Score card redesign** (first pass of the roadmap's Week-2 iteration):
  score now rendered inside a static CustomPaint arc gauge (amazighYellow
  on a faint track), badge moved into a pill chip, oversized faint yaz
  watermark behind the content, hairline card border + footer divider,
  breakdown chips get a translucent fill. New night tokens
  (`nightDeep`, `onNightFaint`, `onNightFill`); results screen background
  darkened to `nightDeep` so the card gradient pops, status bar forced
  light there.
- **Quiz-screen depth**: OptionTile states get tinted fills
  (`terracottaTint`/`successTint`/`errorTint`) + soft shadow + selected
  radio glyph; play/record buttons get a tint halo ring + elevation;
  round label sits in a sandDeep pill chip; CTAs are now pill-shaped.
- **Language pick**: two-tone headline ("Azul!" in terracotta), fixed-size
  colored badge chips per language. Listening round labels the revealed
  transcript ("IT SAID"). Waitlist success icon in a successTint circle.
- **Haptics**: selection click on answer taps, medium impact on record
  start/stop (no new dependencies; animation budget untouched — no new
  animations anywhere).
- Tokens-only rule re-verified by grep (hex only in app_colors.dart,
  fontSize only in app_typography.dart). `flutter analyze` clean,
  12/12 unit tests pass.

## Session 2026-07-03 — Supabase live + launch cosmetics

### What changed
- **Supabase provisioned and wired**: project `wach-azul-quiz`
  (ref `fvkgqtvlvldepguyyfhy`, eu-west-3, free tier), `init` migration
  applied, both tables live with RLS. Security advisors: one expected WARN
  (waitlist INSERT `with check (true)` — the documented write-only design).
  Anonymous sign-ins enabled via `supabase/config.toml` + `config push`
  (other auth settings pinned to hosted defaults so pushes don't downgrade
  them). Keys live in gitignored `env.json`; run with
  `flutter run --dart-define-from-file=env.json` (README updated).
- **App icon**: replaced stock Flutter icon with generated branding —
  amazigh-yellow yaz + terracotta DZ pill on the night score-card gradient.
  Master at `assets/icon/icon.png`, applied via `flutter_launcher_icons`.
- **iOS polish**: iPad orientations → portrait-only, `TARGETED_DEVICE_FAMILY`
  → iPhone-only, launch screen tinted sand.
- **Docs**: `docs/ROADMAP.md` created (reconstructed roadmap + backlog —
  the PRD/roadmap previously lived outside the repo). Audio note: clips are
  now macOS TTS placeholders (commit 6fc0668), no longer chimes.

### Still blocked on Ahmed (launch blockers)
- Native-speaker review of DRAFT content + tier names; real audio
  recordings; then TestFlight archive/upload (signing team already set).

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
