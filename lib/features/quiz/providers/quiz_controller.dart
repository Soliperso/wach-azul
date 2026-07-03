import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../content/quiz_content.dart';
import '../models/quiz_language.dart';
import '../models/self_rating.dart';

/// Immutable snapshot of one quiz run. All answer state lives here so
/// screens stay logic-free (CLAUDE.md code standards).
class QuizSessionState {
  const QuizSessionState({
    this.language,
    this.selfRating,
    this.comprehensionAnswers = const [],
    this.vocabAnswers = const [],
    this.productionAttempts = const [],
  });

  final QuizLanguage? language;
  final SelfRating? selfRating;

  /// Chosen option index per comprehension item (grows as items are answered).
  final List<int> comprehensionAnswers;

  /// Chosen option index per vocab item; -1 means the timer ran out.
  final List<int> vocabAnswers;

  /// One entry per production prompt: true = spoke, false = skipped.
  final List<bool> productionAttempts;

  QuizSessionState copyWith({
    QuizLanguage? language,
    SelfRating? selfRating,
    List<int>? comprehensionAnswers,
    List<int>? vocabAnswers,
    List<bool>? productionAttempts,
  }) {
    return QuizSessionState(
      language: language ?? this.language,
      selfRating: selfRating ?? this.selfRating,
      comprehensionAnswers: comprehensionAnswers ?? this.comprehensionAnswers,
      vocabAnswers: vocabAnswers ?? this.vocabAnswers,
      productionAttempts: productionAttempts ?? this.productionAttempts,
    );
  }
}

class QuizController extends Notifier<QuizSessionState> {
  @override
  QuizSessionState build() => const QuizSessionState();

  void pickLanguage(QuizLanguage language) {
    // Restart cleanly if the user backs out and picks again.
    state = QuizSessionState(language: language);
  }

  void pickSelfRating(SelfRating rating) {
    state = state.copyWith(selfRating: rating);
  }

  void answerComprehension(int optionIndex) {
    state = state.copyWith(
      comprehensionAnswers: [...state.comprehensionAnswers, optionIndex],
    );
  }

  void answerVocab(int optionIndex) {
    state = state.copyWith(vocabAnswers: [...state.vocabAnswers, optionIndex]);
  }

  /// -1 sentinel: the speed-round timer expired before a pick.
  void timeOutVocab() => answerVocab(-1);

  void recordProductionOutcome({required bool attempted}) {
    state = state.copyWith(
      productionAttempts: [...state.productionAttempts, attempted],
    );
  }

  void reset() => state = const QuizSessionState();
}

final quizControllerProvider =
    NotifierProvider<QuizController, QuizSessionState>(QuizController.new);

/// Content for the picked language. Language is briefly null while a
/// retake resets the session — fall back to darja; nothing meaningful
/// reads content in that window.
final quizContentProvider = Provider<QuizContent>((ref) {
  final language =
      ref.watch(quizControllerProvider.select((s) => s.language));
  return QuizContent.forLanguage(language ?? QuizLanguage.darja);
});
