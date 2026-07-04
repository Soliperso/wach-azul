import '../../quiz/content/quiz_content.dart';
import '../../quiz/providers/quiz_controller.dart';
import 'level_tiers.dart';

/// Deterministic, on-device scoring (CLAUDE.md scoring rules).
/// Weights: listening 40, speed vocab 40, speaking attempts 20.
class QuizScore {
  const QuizScore({
    required this.comprehensionCorrect,
    required this.comprehensionTotal,
    required this.vocabCorrect,
    required this.vocabTotal,
    required this.productionAttempts,
    required this.productionTotal,
    required this.finalScore,
    required this.tier,
  });

  final int comprehensionCorrect;
  final int comprehensionTotal;
  final int vocabCorrect;
  final int vocabTotal;
  final int productionAttempts;
  final int productionTotal;

  /// 0–100.
  final int finalScore;
  final LevelTier tier;

  bool get productionAttempted => productionAttempts > 0;
}

QuizScore computeScore({
  required QuizContent content,
  required QuizSessionState session,
}) {
  var comprehensionCorrect = 0;
  for (var i = 0; i < session.comprehensionAnswers.length; i++) {
    if (session.comprehensionAnswers[i] ==
        content.comprehension[i].correctIndex) {
      comprehensionCorrect++;
    }
  }

  var vocabCorrect = 0;
  for (var i = 0; i < session.vocabAnswers.length; i++) {
    if (session.vocabAnswers[i] == content.vocab[i].correctIndex) {
      vocabCorrect++;
    }
  }

  final productionAttempts = session.productionAttempts
      .where((attempted) => attempted)
      .length;

  final comprehensionTotal = content.comprehension.length;
  final vocabTotal = content.vocab.length;
  final productionTotal = content.production.length;

  final weighted =
      (comprehensionCorrect / comprehensionTotal) * 40 +
      (vocabCorrect / vocabTotal) * 40 +
      (productionAttempts / productionTotal) * 20;
  final finalScore = weighted.round();

  final tier = levelTiers.firstWhere((tier) => finalScore >= tier.minScore);

  return QuizScore(
    comprehensionCorrect: comprehensionCorrect,
    comprehensionTotal: comprehensionTotal,
    vocabCorrect: vocabCorrect,
    vocabTotal: vocabTotal,
    productionAttempts: productionAttempts,
    productionTotal: productionTotal,
    finalScore: finalScore,
    tier: tier,
  );
}
