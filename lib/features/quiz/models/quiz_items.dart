/// Immutable content models for the three quiz rounds.

/// Comprehension round: play a clip, pick what it means.
class ComprehensionItem {
  const ComprehensionItem({
    required this.audioAsset,
    required this.transcript,
    required this.options,
    required this.correctIndex,
  });

  /// Bundled asset path, e.g. `assets/audio/darja/comp_1.wav`.
  final String audioAsset;

  /// Latin-script transcript of the clip (shown after answering).
  final String transcript;

  /// Four English meanings; exactly one is right.
  final List<String> options;
  final int correctIndex;
}

/// Vocab speed round: timed, pick the right word.
class VocabItem {
  const VocabItem({
    required this.prompt,
    required this.options,
    required this.correctIndex,
  });

  /// English prompt, e.g. 'the kitchen'.
  final String prompt;

  /// Four words in the target language (Latin script).
  final List<String> options;
  final int correctIndex;
}

/// Production round: say something out loud. v1 scores attempt vs. skip
/// only — the recording is discarded (see CLAUDE.md privacy constraint).
class ProductionPrompt {
  const ProductionPrompt({required this.instruction, required this.example});

  /// What to say, in English, e.g. 'Tell yema the food was amazing'.
  final String instruction;

  /// A sample answer in the target language, revealed after the attempt.
  final String example;
}
