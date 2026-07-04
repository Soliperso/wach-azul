# Audio assets — PLACEHOLDERS, replace before launch

Every `<concept_id>.wav` here is macOS text-to-speech standing in for real
native recordings (PRD §9 Phase 1 blocker — placeholder TTS must never
ship to kids). Darja is spoken by the Arabic voice "Majed" from
Arabic-script renderings, Kabyle by the French voice "Thomas" from
French-phonetic spellings. Pronunciation is approximate by nature.

Regenerate all clips: `bash tool/gen_placeholder_audio.sh` (the id → TTS
text mapping lives in that script).

To replace with real recordings:
1. Record the word whose Latin transcript is in
   `lib/features/curriculum/content/darja_units.dart` /
   `kabyle_units.dart` (`latin` field; the file name is the word's `id`).
   Phone mic is fine — authenticity > polish. A grandparent's voice is
   even better (PRD §3.7).
2. Export as `.wav` (or change the extension in
   `CurriculumUnit.audioAsset` if you use `.m4a` — audioplayers handles
   both).
3. Overwrite the file here, keeping the same name. No code changes needed.
