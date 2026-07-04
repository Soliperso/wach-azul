import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wach_azul_quiz/features/curriculum/content/darja_units.dart';
import 'package:wach_azul_quiz/features/curriculum/content/kabyle_units.dart';
import 'package:wach_azul_quiz/features/curriculum/curriculum_provider.dart';
import 'package:wach_azul_quiz/features/curriculum/models/curriculum.dart';

/// Content invariants the games and journey map rely on. `flutter test`
/// runs from the repo root, so asset paths resolve directly.
void main() {
  final allUnits = [...darjaUnits, ...kabyleUnits];

  test('each language ships 5 units of exactly 6 words', () {
    expect(darjaUnits, hasLength(5));
    expect(kabyleUnits, hasLength(5));
    for (final unit in allUnits) {
      expect(unit.words, hasLength(6), reason: unit.id);
    }
  });

  test('concept ids and order match 1:1 across languages', () {
    for (var u = 0; u < darjaUnits.length; u++) {
      final darja = darjaUnits[u];
      final kabyle = kabyleUnits[u];
      expect(
        darja.words.map((w) => w.id).toList(),
        kabyle.words.map((w) => w.id).toList(),
        reason: '${darja.id} vs ${kabyle.id}',
      );
      expect(darja.title, kabyle.title);
      expect(darja.emoji, kabyle.emoji);
      expect(darja.accent, kabyle.accent);
    }
  });

  test('unit ids are unique and language-prefixed', () {
    final ids = allUnits.map((u) => u.id).toSet();
    expect(ids, hasLength(allUnits.length));
    for (final unit in allUnits) {
      expect(unit.id, startsWith('${unit.language.name}_'));
    }
  });

  test('every word has emoji, latin, english, and a real audio file', () {
    for (final unit in allUnits) {
      for (final word in unit.words) {
        expect(word.emoji, isNotEmpty, reason: word.id);
        expect(word.latin, isNotEmpty, reason: word.id);
        expect(word.english, isNotEmpty, reason: word.id);
        final file = File(unit.audioAsset(word));
        expect(
          file.existsSync(),
          isTrue,
          reason: 'missing clip ${file.path}',
        );
        expect(file.lengthSync(), greaterThan(0), reason: file.path);
      }
    }
  });

  test('single-language tracks return their own 5 units', () {
    expect(unitsForTrack(LanguageTrack.darja), darjaUnits);
    expect(unitsForTrack(LanguageTrack.kabyle), kabyleUnits);
  });

  test('both track interleaves darja/kabyle theme by theme', () {
    final both = unitsForTrack(LanguageTrack.both);
    expect(both, hasLength(10));
    for (var i = 0; i < both.length; i++) {
      expect(
        both[i].language,
        i.isEven ? HeritageLanguage.darja : HeritageLanguage.kabyle,
      );
    }
    // Adjacent pairs cover the same theme in both languages.
    for (var i = 0; i < both.length; i += 2) {
      expect(both[i].title, both[i + 1].title);
    }
  });

  test('unitById resolves every unit and rejects unknown ids', () {
    for (final unit in allUnits) {
      expect(unitById(unit.id), same(unit));
    }
    expect(unitById('nope'), isNull);
  });
}
