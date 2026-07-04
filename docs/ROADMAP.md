# Roadmap — Wach/Azul Quiz

> **Superseded (2026-07-03):** the product has pivoted to a kids' (3–8)
> heritage-language learning app — see [PRD.md](PRD.md). This file describes
> the pre-pivot adult quiz and is kept for history.

Reconstructed 2026-07-03 (the original PRD/roadmap lived outside the repo;
this file makes it live here). Product: a 3-minute shareable heritage-language
quiz for Algerian Darja and Kabyle. v1 is a validation build — quiz → 9:16
score card → share → optional email capture, nothing else.

## Success gates (4 weeks after launch)

- **500+ quiz completions** (`docs/METRICS.md` → total completions query)
- **≥15% email capture** (waitlist / completions)
- If shares don't happen, rework the hook — don't add features.

## Launch blockers (Ahmed, native-speaker work)

- [ ] Review/replace draft quiz content — `lib/features/quiz/content/darja_content.dart`,
      `kabyle_content.dart` (5 listening / 7 vocab / 3 speaking each, all
      marked `DRAFT`, written by build tooling, not a native speaker).
- [ ] Record real audio for the 10 listening clips — current files are macOS
      TTS placeholders (`assets/audio/README.md`: "must not ship").
- [ ] Tier names: draft 10, keep 5 — current 5 in
      `lib/features/results/logic/level_tiers.dart` are drafts.
- [ ] Decide the "both" track compromise: 3 Darja + 2 Kabyle listening,
      shows the Darja tier name (`level_tiers.dart`, flagged for revisit).

## Launch steps (infra ready as of 2026-07-03)

- [x] Supabase project provisioned (`wach-azul-quiz`, eu-west-3,
      ref `fvkgqtvlvldepguyyfhy`), migration applied, RLS verified via
      advisors, anonymous sign-ins enabled (`supabase/config.toml`).
- [x] Keys wired via gitignored `env.json` → `--dart-define-from-file`.
- [x] Branded app icon (yaz + DZ pill on the night palette), portrait-only
      everywhere, sand launch screen.
- [ ] TestFlight build to ~5 friends (Week 2). Archive from Xcode; signing
      team `LHVP55DRTQ` already set; version `1.0.0+1`.
- [ ] Score-card design iteration from friend feedback (Week 2).
      First visual pass done 2026-07-03 (arc gauge, yaz watermark,
      chip fills — see STATE.md); iterate again once friends react.

## Post-validation backlog (only if the gates pass)

- **Web build for reach** — iOS-only TestFlight caps sharing at ~100
  installs; a Flutter web build (speaking round degrades to skip) removes
  the install wall and lets the score card carry a link.
- **Waitlist hardening** — unique index on `lower(email)` + server-side
  format check (today: client regex only, duplicates possible).
- **Funnel analytics** — only if Supabase SQL proves insufficient; add an
  `events` table or PostHog to see per-screen drop-off. `core/analytics`
  event names are already in place, currently debugPrint-only.
- **Speech scoring** — `supabase/functions/score-production` is a 501 stub
  reserved for real production scoring (v1 scores attempt-vs-skip only).
- **Privacy blurb** near the email field before any public (non-TestFlight)
  launch; App Store metadata + screenshots when moving past TestFlight.
