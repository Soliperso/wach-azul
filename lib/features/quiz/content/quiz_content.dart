import '../models/quiz_items.dart';
import '../models/quiz_language.dart';
import 'darja_content.dart';
import 'kabyle_content.dart';

/// One quiz's worth of content. Lengths are fixed by the PRD:
/// 5 comprehension, 7 vocab, 3 production.
class QuizContent {
  const QuizContent({
    required this.comprehension,
    required this.vocab,
    required this.production,
  });

  final List<ComprehensionItem> comprehension;
  final List<VocabItem> vocab;
  final List<ProductionPrompt> production;

  /// The "both" track mixes the two sets deterministically so it still
  /// takes 3 minutes (3+2 comprehension, 4+3 vocab, 2+1 production).
  factory QuizContent.forLanguage(QuizLanguage language) {
    return switch (language) {
      QuizLanguage.darja => const QuizContent(
          comprehension: darjaComprehension,
          vocab: darjaVocab,
          production: darjaProduction,
        ),
      QuizLanguage.kabyle => const QuizContent(
          comprehension: kabyleComprehension,
          vocab: kabyleVocab,
          production: kabyleProduction,
        ),
      QuizLanguage.both => QuizContent(
          comprehension: [
            ...darjaComprehension.take(3),
            ...kabyleComprehension.take(2),
          ],
          vocab: [...darjaVocab.take(4), ...kabyleVocab.take(3)],
          production: [...darjaProduction.take(2), ...kabyleProduction.take(1)],
        ),
    };
  }
}
