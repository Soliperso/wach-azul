import '../../quiz/models/quiz_language.dart';

/// ── DRAFT TIER NAMES — AHMED MUST REVIEW BEFORE LAUNCH ───────────────
/// The one const file for tier names (see CLAUDE.md scoring rules).
/// Roadmap says draft 10, keep 5 — these are the current 5. Iterate here
/// freely during the distribution window; nothing else references names.
class LevelTier {
  const LevelTier({
    required this.minScore,
    required this.darjaName,
    required this.kabyleName,
    required this.tagline,
    required this.emoji,
  });

  /// Inclusive lower bound on the 0–100 final score.
  final int minScore;
  final String darjaName;
  final String kabyleName;
  final String tagline;
  final String emoji;

  String nameFor(QuizLanguage language) => switch (language) {
        QuizLanguage.darja => darjaName,
        QuizLanguage.kabyle => kabyleName,
        // Mixed track leads with the Darja name — revisit after launch
        // feedback if "both" takers repost less.
        QuizLanguage.both => darjaName,
      };
}

/// Ordered high → low; first tier whose [LevelTier.minScore] fits wins.
const List<LevelTier> levelTiers = [
  LevelTier(
    minScore: 80,
    darjaName: 'Cha3bi Certified',
    kabyleName: 'Jeddi’s Pride',
    tagline: 'Certified. The elders approve. Weddings want you on the mic.',
    emoji: '👑',
  ),
  LevelTier(
    minScore: 60,
    darjaName: 'Weld el Houma',
    kabyleName: 'Mmi-s n Taddart',
    tagline: 'Kid of the neighborhood. You hold your own, with style.',
    emoji: '🔥',
  ),
  LevelTier(
    minScore: 40,
    darjaName: 'Niveau: Yema’s Kitchen',
    kabyleName: 'Niveau: Axxam n Yemma',
    tagline: 'You understand everything. You reply in French. The classic.',
    emoji: '🍲',
  ),
  LevelTier(
    minScore: 20,
    darjaName: 'Niveau: Wesh rak… bien?',
    kabyleName: 'Niveau: Azul… et voilà',
    tagline: 'Strong greeting game. Then the panic sets in.',
    emoji: '😅',
  ),
  LevelTier(
    minScore: 0,
    darjaName: 'Touriste fi Bladek',
    kabyleName: 'Atourist deg Tmurt',
    tagline: 'A tourist in your own country. Yema is disappointed (lovingly).',
    emoji: '🧳',
  ),
];
