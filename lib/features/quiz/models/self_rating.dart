/// Self-identified ability, asked before the quiz. Stored so we can see
/// which segments convert (see ROADMAP decision gate).
enum SelfRating {
  barelyUnderstand(
    dbValue: 0,
    label: 'I barely understand it',
    detail: 'A few words here and there',
  ),
  understandOnly(
    dbValue: 1,
    label: 'I understand, but can\'t reply',
    detail: 'The classic. You get it all, you answer in French/English',
  ),
  canHoldMyOwn(
    dbValue: 2,
    label: 'I can hold my own',
    detail: 'Conversations work, with some detours',
  ),
  fluent(
    dbValue: 3,
    label: 'Fluent — testing myself',
    detail: 'Here for the score card',
  );

  const SelfRating({
    required this.dbValue,
    required this.label,
    required this.detail,
  });

  /// Value stored in `quiz_results.self_rating`.
  final int dbValue;
  final String label;
  final String detail;
}
