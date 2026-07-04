# Wach & Azul

A playful iOS app for diaspora kids (3–8, parent-supervised) to learn
their heritage languages — **Algerian Darja** and **Kabyle (Taqbaylit)** —
through games, voice play, and a fennec mascot named Fenni. Full product
vision in `docs/PRD.md`; this build is PRD Phase 1 (playable core).

> History: this repo previously held an adult "3-minute quiz" validation
> build. The pivot is documented in `docs/PRD.md`; the final quiz state is
> preserved in the checkpoint commit tagged in `docs/ROADMAP.md`'s banner.

## Run it

```sh
flutter run          # fully offline — progress is stored on-device
```

Supabase keys (gitignored `env.json`, project ref `fvkgqtvlvldepguyyfhy`)
are optional and reserved for later phases:

```sh
flutter run --dart-define-from-file=env.json
```

iOS only, portrait only. The microphone is used for voice play
(recordings are checked for "did they try" and deleted immediately —
never stored, PRD §7).

## Test

```sh
flutter test         # content invariants · progress store · gate · smoke
```

## Structure

```
lib/
  core/           theme tokens · routing · progress store · audio · analytics
  features/
    onboarding/   welcome → language track → kid profile
    home/         journey map · sticker book · session time limit
    lesson/       meet-the-words → tap-what-you-hear → memory match →
                  say-it-with-Fenni → celebration
    curriculum/   models + DRAFT word content (5 units × 6 words × 2 langs)
    parent/       parental gate (math) · parent zone (progress, limits)
assets/audio/     darja/ kabyle/ word clips (TTS placeholders — see README)
tool/             gen_placeholder_audio.sh
docs/PRD.md       the product document (kids app, full vision)
```

Content note: all words, spellings, and TTS clips are DRAFTS pending
Ahmed's native-speaker review — flagged in the content files and
`assets/audio/README.md`. They must not ship to real kids.
