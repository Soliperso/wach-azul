import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/data/quiz_result_record.dart';
import '../../../core/data/quiz_repository.dart';
import '../../../core/data/repository_provider.dart';
import '../../quiz/providers/quiz_controller.dart';
import '../logic/score_calculator.dart';

/// Final score, derived once from the finished session.
final quizScoreProvider = Provider<QuizScore>((ref) {
  return computeScore(
    content: ref.watch(quizContentProvider),
    session: ref.watch(quizControllerProvider),
  );
});

/// Persists the result. Watched by the results screen; failure is
/// non-blocking (the share moment must never depend on the network) but
/// surfaced so the UI can show a quiet note.
final saveResultProvider = FutureProvider<void>((ref) async {
  final session = ref.watch(quizControllerProvider);
  final score = ref.watch(quizScoreProvider);
  final analytics = ref.watch(analyticsProvider);

  final record = QuizResultRecord(
    language: session.language?.dbValue ?? 'unknown',
    selfRating: session.selfRating?.dbValue ?? -1,
    comprehensionScore: score.comprehensionCorrect,
    vocabScore: score.vocabCorrect,
    productionAttempted: score.productionAttempted,
    finalLevel: score.tier.nameFor(session.language!),
  );

  try {
    await ref.read(quizRepositoryProvider).saveQuizResult(record);
    analytics.log(AnalyticsEvents.quizCompleted, {
      'score': score.finalScore,
      'level': record.finalLevel,
    });
  } on QuizRepositoryException catch (e) {
    analytics.log(AnalyticsEvents.saveFailed, {'error': e.message});
    rethrow;
  }
});
