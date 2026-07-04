import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// A heritage language a unit is taught in.
enum HeritageLanguage {
  darja('Darja', 'DZ'),
  kabyle('Kabyle', 'ⵣ');

  const HeritageLanguage(this.label, this.badge);

  final String label;
  final String badge;
}

/// The track a family picks at onboarding (PRD §3.1).
enum LanguageTrack {
  darja('Darja', 'Algerian Arabic'),
  kabyle('Kabyle', 'Taqbaylit'),
  both('Both', 'Darja + Kabyle');

  const LanguageTrack(this.label, this.sublabel);

  final String label;
  final String sublabel;

  List<HeritageLanguage> get languages => switch (this) {
    LanguageTrack.darja => const [HeritageLanguage.darja],
    LanguageTrack.kabyle => const [HeritageLanguage.kabyle],
    LanguageTrack.both => const [
      HeritageLanguage.darja,
      HeritageLanguage.kabyle,
    ],
  };
}

/// Kid age band (PRD §2). Only the band is stored, never a birthdate.
enum AgeBand {
  preReader('3–5', 'Little explorer'),
  earlyReader('6–8', 'Big explorer');

  const AgeBand(this.label, this.nickname);

  final String label;
  final String nickname;
}

/// Accent identity of a unit — maps to color tokens so content files never
/// hold raw colors (tokens-only rule).
enum UnitAccent {
  terracotta(AppColors.terracotta, AppColors.terracottaTint),
  yellow(AppColors.amazighYellowDark, AppColors.yellowTint),
  sky(AppColors.skyBlue, AppColors.skyTint),
  grass(AppColors.grassGreen, AppColors.grassTint),
  grape(AppColors.grape, AppColors.grapeTint),
  teal(AppColors.teal, AppColors.tealTint);

  const UnitAccent(this.solid, this.tint);

  final Color solid;
  final Color tint;
}

/// One word a child learns. [id] is the concept id shared across languages
/// (e.g. `family_mom`) — the audio file name derives from it.
class VocabWord {
  const VocabWord({
    required this.id,
    required this.emoji,
    required this.english,
    required this.latin,
  });

  /// Concept id, stable across languages: `<unit>_<concept>`.
  final String id;

  /// Emoji illustration — the v1 art system (PRD §5).
  final String emoji;

  /// Meaning shown small, mostly for the co-playing parent.
  final String english;

  /// Kid-friendly Latin transcription of the word.
  final String latin;
}

/// A curriculum unit: one themed set of words in one language.
class CurriculumUnit {
  const CurriculumUnit({
    required this.id,
    required this.language,
    required this.title,
    required this.emoji,
    required this.accent,
    required this.words,
  });

  final String id;
  final HeritageLanguage language;
  final String title;
  final String emoji;
  final UnitAccent accent;
  final List<VocabWord> words;

  /// Bundled clip for [word] in this unit's language.
  String audioAsset(VocabWord word) =>
      'assets/audio/${language.name}/${word.id}.wav';
}
