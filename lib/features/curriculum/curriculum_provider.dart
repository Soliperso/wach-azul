import 'content/darja_units.dart';
import 'content/kabyle_units.dart';
import 'models/curriculum.dart';

/// All units for a chosen track, in journey order. The `both` track walks
/// theme-by-theme, alternating languages (family in Darja, family in
/// Kabyle, greetings in Darja, …) so siblings of mixed households meet
/// both words for each concept together.
List<CurriculumUnit> unitsForTrack(LanguageTrack track) {
  switch (track) {
    case LanguageTrack.darja:
      return darjaUnits;
    case LanguageTrack.kabyle:
      return kabyleUnits;
    case LanguageTrack.both:
      return [
        for (var i = 0; i < darjaUnits.length; i++) ...[
          darjaUnits[i],
          kabyleUnits[i],
        ],
      ];
  }
}

/// Look up a unit by id across all content (routing uses string ids).
CurriculumUnit? unitById(String id) {
  for (final unit in [...darjaUnits, ...kabyleUnits]) {
    if (unit.id == id) return unit;
  }
  return null;
}
