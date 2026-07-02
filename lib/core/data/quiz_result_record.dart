/// Maps 1:1 to the `quiz_results` table (see CLAUDE.md data model —
/// complete, do not extend without asking Ahmed).
class QuizResultRecord {
  const QuizResultRecord({
    required this.language,
    required this.selfRating,
    required this.comprehensionScore,
    required this.vocabScore,
    required this.productionAttempted,
    required this.finalLevel,
  });

  final String language;
  final int selfRating;
  final int comprehensionScore;
  final int vocabScore;
  final bool productionAttempted;
  final String finalLevel;

  Map<String, dynamic> toJson() => {
        'language': language,
        'self_rating': selfRating,
        'comprehension_score': comprehensionScore,
        'vocab_score': vocabScore,
        'production_attempted': productionAttempted,
        'final_level': finalLevel,
      };
}
