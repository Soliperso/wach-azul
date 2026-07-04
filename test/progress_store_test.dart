import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:wach_azul_quiz/core/data/kid_profile.dart';
import 'package:wach_azul_quiz/core/data/progress_store.dart';
import 'package:wach_azul_quiz/features/curriculum/models/curriculum.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Directory dir;

  const profile = KidProfile(
    nickname: 'Nora',
    ageBand: AgeBand.preReader,
    track: LanguageTrack.kabyle,
  );

  setUp(() {
    dir = Directory.systemTemp.createTempSync('wach_azul_test');
  });

  tearDown(() => dir.deleteSync(recursive: true));

  test('profile and progress survive a reopen', () async {
    final store = await ProgressStore.open(dir);
    await store.saveProfile(profile);
    await store.completeUnit('kabyle_family', sticker: '🏠');
    await store.addWordsHeard(6);
    await store.addWordAttempt();

    final reopened = await ProgressStore.open(dir);
    expect(reopened.state.profile?.nickname, 'Nora');
    expect(reopened.state.profile?.track, LanguageTrack.kabyle);
    expect(reopened.state.completedUnitIds, {'kabyle_family'});
    expect(reopened.state.stickers, ['🏠']);
    expect(reopened.state.wordsHeard, 6);
    expect(reopened.state.wordsAttempted, 1);
  });

  test('replaying a unit does not duplicate its sticker', () async {
    final store = await ProgressStore.open(dir);
    await store.completeUnit('darja_food', sticker: '🍽️');
    await store.completeUnit('darja_food', sticker: '🍽️');
    expect(store.state.stickers, ['🍽️']);
    expect(store.state.completedUnitIds, hasLength(1));
  });

  test('daily limit counts minutes and rolls over on a new day', () async {
    final store = await ProgressStore.open(dir);
    await store.setDailyLimit(10);
    final day1 = DateTime(2026, 7, 3);
    for (var i = 0; i < 10; i++) {
      await store.addPlayMinutes(1, today: day1);
    }
    expect(store.state.minutesToday, 10);
    expect(store.state.limitReached, isTrue);

    await store.addPlayMinutes(1, today: DateTime(2026, 7, 4));
    expect(store.state.minutesToday, 1);
    expect(store.state.limitReached, isFalse);

    await store.setDailyLimit(null);
    expect(store.state.limitReached, isFalse);
  });

  test('resetProgress clears play data but keeps profile and limit', () async {
    final store = await ProgressStore.open(dir);
    await store.saveProfile(profile);
    await store.setDailyLimit(15);
    await store.completeUnit('kabyle_family', sticker: '🏠');
    await store.addWordsHeard(12);

    await store.resetProgress();
    expect(store.state.profile?.nickname, 'Nora');
    expect(store.state.dailyLimitMinutes, 15);
    expect(store.state.completedUnitIds, isEmpty);
    expect(store.state.stickers, isEmpty);
    expect(store.state.wordsHeard, 0);
  });

  test('a corrupt store file starts fresh instead of crashing', () async {
    File('${dir.path}/wach_azul_progress.json').writeAsStringSync('{oops');
    final store = await ProgressStore.open(dir);
    expect(store.state.hasProfile, isFalse);
    expect(store.state.completedUnitIds, isEmpty);
  });
}
