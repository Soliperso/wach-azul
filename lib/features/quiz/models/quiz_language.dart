/// The two heritage languages of v1, plus the mixed track.
/// Scope is frozen — do not add languages (see CLAUDE.md).
enum QuizLanguage {
  darja(dbValue: 'darja', label: 'Darja', flag: '🇩🇿'),
  kabyle(dbValue: 'kabyle', label: 'Kabyle · Taqbaylit', flag: 'ⵣ'),
  both(dbValue: 'both', label: 'Both — test me', flag: '🇩🇿ⵣ');

  const QuizLanguage({
    required this.dbValue,
    required this.label,
    required this.flag,
  });

  /// Value stored in `quiz_results.language`.
  final String dbValue;
  final String label;

  /// Display glyph: Algerian flag, Tifinagh yaz (decorative only per
  /// CLAUDE.md — Latin script for all content), or both.
  final String flag;
}
