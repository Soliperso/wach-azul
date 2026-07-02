# Audio assets — PLACEHOLDERS, replace before launch

Every `comp_N.wav` here is macOS text-to-speech standing in for Ahmed's
real recordings (ROADMAP Week 0): Darja spoken by the Arabic voice
"Majed" from Arabic-script renderings, Kabyle by the French voice
"Thomas" from phonetic Latin spellings. Pronunciation is approximate by
nature — these must not ship. To replace:

1. Record the phrase whose Latin-script transcript is in
   `lib/features/quiz/content/darja_content.dart` / `kabyle_content.dart`
   (`transcript` field of `comp_N`). Phone mic is fine — authenticity > polish.
2. Export as `.wav` (or update the `audioAsset` extension in the content
   file if you use `.m4a` — `audioplayers` handles both).
3. Overwrite the file here, keeping the same name. No code changes needed.
