import 'package:flutter_test/flutter_test.dart';
import 'package:wach_azul_quiz/features/quiz/content/quiz_content.dart';
import 'package:wach_azul_quiz/features/quiz/models/quiz_language.dart';
import 'package:wach_azul_quiz/features/quiz/providers/quiz_controller.dart';
import 'package:wach_azul_quiz/features/results/logic/level_tiers.dart';
import 'package:wach_azul_quiz/features/results/logic/score_calculator.dart';

QuizSessionState _session({
  required QuizContent content,
  required bool allCorrect,
  required bool allAttempted,
}) {
  return QuizSessionState(
    language: QuizLanguage.darja,
    comprehensionAnswers: [
      for (final item in content.comprehension)
        allCorrect ? item.correctIndex : _wrongIndex(item.correctIndex),
    ],
    vocabAnswers: [
      for (final item in content.vocab)
        allCorrect ? item.correctIndex : _wrongIndex(item.correctIndex),
    ],
    productionAttempts: [
      for (var i = 0; i < content.production.length; i++) allAttempted,
    ],
  );
}

int _wrongIndex(int correct) => correct == 0 ? 1 : 0;

void main() {
  final darja = QuizContent.forLanguage(QuizLanguage.darja);

  group('computeScore', () {
    test('perfect run scores 100 and lands the top tier', () {
      final score = computeScore(
        content: darja,
        session:
            _session(content: darja, allCorrect: true, allAttempted: true),
      );
      expect(score.finalScore, 100);
      expect(score.tier, levelTiers.first);
      expect(score.productionAttempted, isTrue);
    });

    test('all wrong, all skipped scores 0 and lands the bottom tier', () {
      final score = computeScore(
        content: darja,
        session:
            _session(content: darja, allCorrect: false, allAttempted: false),
      );
      expect(score.finalScore, 0);
      expect(score.tier, levelTiers.last);
      expect(score.productionAttempted, isFalse);
    });

    test('vocab timeouts (-1 sentinel) never count as correct', () {
      final session = QuizSessionState(
        language: QuizLanguage.darja,
        comprehensionAnswers: [
          for (final item in darja.comprehension) item.correctIndex,
        ],
        vocabAnswers: List.filled(darja.vocab.length, -1),
        productionAttempts: const [true, true, true],
      );
      final score = computeScore(content: darja, session: session);
      expect(score.vocabCorrect, 0);
      // 40 (comprehension) + 0 (vocab) + 20 (production) = 60.
      expect(score.finalScore, 60);
    });

    test('single production attempt still counts as attempted', () {
      final session = QuizSessionState(
        language: QuizLanguage.darja,
        comprehensionAnswers:
            List.filled(darja.comprehension.length, -1),
        vocabAnswers: List.filled(darja.vocab.length, -1),
        productionAttempts: const [false, true, false],
      );
      final score = computeScore(content: darja, session: session);
      expect(score.productionAttempted, isTrue);
      expect(score.productionAttempts, 1);
    });
  });

  group('tier mapping', () {
    LevelTier tierFor(int finalScore) =>
        levelTiers.firstWhere((t) => finalScore >= t.minScore);

    test('boundaries are inclusive at each minScore', () {
      expect(tierFor(0), levelTiers[4]);
      expect(tierFor(19), levelTiers[4]);
      expect(tierFor(20), levelTiers[3]);
      expect(tierFor(40), levelTiers[2]);
      expect(tierFor(60), levelTiers[1]);
      expect(tierFor(79), levelTiers[1]);
      expect(tierFor(80), levelTiers[0]);
      expect(tierFor(100), levelTiers[0]);
    });

    test('tiers are ordered high to low with a 0 floor', () {
      for (var i = 0; i < levelTiers.length - 1; i++) {
        expect(levelTiers[i].minScore, greaterThan(levelTiers[i + 1].minScore));
      }
      expect(levelTiers.last.minScore, 0);
    });
  });

  group('content invariants (PRD lengths)', () {
    for (final language in QuizLanguage.values) {
      test('${language.name} has 5 comprehension / 7 vocab / 3 production',
          () {
        final content = QuizContent.forLanguage(language);
        expect(content.comprehension.length, 5);
        expect(content.vocab.length, 7);
        expect(content.production.length, 3);
      });

      test('${language.name} correct indexes are in range', () {
        final content = QuizContent.forLanguage(language);
        for (final item in content.comprehension) {
          expect(item.correctIndex,
              inInclusiveRange(0, item.options.length - 1));
        }
        for (final item in content.vocab) {
          expect(item.correctIndex,
              inInclusiveRange(0, item.options.length - 1));
        }
      });
    }
  });
}
