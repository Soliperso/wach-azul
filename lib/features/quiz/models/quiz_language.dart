/// The two heritage languages of v1, plus the mixed track.
/// Scope is frozen — do not add languages (see CLAUDE.md).
enum QuizLanguage {
  darja(dbValue: 'darja', label: 'Darja', badge: 'DZ'),
  kabyle(dbValue: 'kabyle', label: 'Kabyle · Taqbaylit', badge: 'ⵣ'),
  both(dbValue: 'both', label: 'Both — test me', badge: 'DZ·ⵣ');

  const QuizLanguage({
    required this.dbValue,
    required this.label,
    required this.badge,
  });

  /// Value stored in `quiz_results.language`.
  final String dbValue;
  final String label;

  /// Display glyph: DZ country code and/or the Tifinagh yaz (decorative
  /// only per CLAUDE.md — Latin script for all content). Flag emoji are
  /// deliberately avoided: regional-indicator pairs don't render reliably
  /// across Flutter font fallbacks.
  final String badge;
}
