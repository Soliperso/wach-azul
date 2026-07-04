# Wach/Azul Quiz

> **Direction pivot (2026-07-03):** the product is now a kids' (3–8)
> heritage-language learning app — see `docs/PRD.md`. The code in this repo
> is the pre-pivot quiz prototype; its foundations (stack, theme tokens,
> audio/recording, repositories) carry forward.

A 3-minute shareable quiz that scores how well diaspora users speak their
heritage language — **Algerian Darja** and **Kabyle (Taqbaylit)**. This was
the original validation build: quiz → 9:16 score card → share → optional
email capture.

## Run it

```sh
flutter run          # local stub backend — full quiz works offline
```

Against the live Supabase project (keys live in the gitignored `env.json`,
never in source):

```sh
flutter run --dart-define-from-file=env.json
```

`env.json` holds `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` for the
`wach-azul-quiz` project (ref `fvkgqtvlvldepguyyfhy`, eu-west-3). If it's
missing, copy the URL and publishable key from Supabase Studio → Settings →
API Keys. Plain `--dart-define=...` still works too.

iOS only, portrait only. Requires the microphone for the speaking round
(recordings are scored as attempt-vs-skip and deleted immediately).

## Test

```sh
flutter test                                      # unit tests
flutter test integration_test -d <simulator-id>  # full-flow E2E
```

## Structure

```
lib/
  core/         theme tokens · routing · repositories · analytics
  features/
    quiz/       screens 1–5 (language, self-ID, listening, speaking, speed)
    results/    scoring · tier names · 9:16 score card · share
    waitlist/   email capture
assets/audio/   darja/ kabyle/ clips (placeholders — see assets/audio/README.md)
supabase/       migrations (RLS inline) · score-production stub
docs/PRD.md     current product doc — the kids' app the repo is pivoting to
docs/METRICS.md SQL for tracking completions / email rate in Supabase Studio
```

Content note: quiz phrases, vocab, and tier names are drafts pending
Ahmed's native-speaker review; audio clips are placeholder chimes.
