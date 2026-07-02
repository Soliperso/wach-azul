# Wach/Azul Quiz

A 3-minute shareable quiz that scores how well diaspora users speak their
heritage language — **Algerian Darja** and **Kabyle (Taqbaylit)**. This is a
validation build: quiz → 9:16 score card → share → optional email capture.
Nothing else (see the scope freeze notes in `STATE.md`).

## Run it

```sh
flutter run          # local stub backend — full quiz works offline
```

With a Supabase project (after applying `supabase/migrations/`):

```sh
flutter run \
  --dart-define=SUPABASE_URL=https://<project>.supabase.co \
  --dart-define=SUPABASE_PUBLISHABLE_KEY=<key>
```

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
docs/METRICS.md SQL for tracking completions / email rate in Supabase Studio
```

Content note: quiz phrases, vocab, and tier names are drafts pending
Ahmed's native-speaker review; audio clips are placeholder chimes.
