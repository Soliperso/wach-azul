import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wach_azul_quiz/app.dart';
import 'package:wach_azul_quiz/core/data/kid_profile.dart';
import 'package:wach_azul_quiz/core/data/progress_store.dart';
import 'package:wach_azul_quiz/features/curriculum/models/curriculum.dart';
import 'package:wach_azul_quiz/features/home/screens/home_screen.dart';
import 'package:wach_azul_quiz/features/onboarding/screens/splash_screen.dart';
import 'package:wach_azul_quiz/features/onboarding/screens/welcome_screen.dart';

/// Boot smoke tests: splash forwards new families to onboarding and
/// returning families to the journey map. Assertions are by widget type
/// only — screen internals are free to change.
void main() {
  late Directory dir;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('wach_azul_smoke');
  });

  tearDown(() => dir.deleteSync(recursive: true));

  Future<void> pumpApp(WidgetTester tester, ProgressStore store) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [progressStoreProvider.overrideWith((ref) => store)],
        child: const WachAzulApp(),
      ),
    );
  }

  /// Splash lasts 1400 ms, then entrance animations play.
  Future<void> passSplash(WidgetTester tester) async {
    expect(find.byType(SplashScreen), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 1500));
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump(const Duration(milliseconds: 900));
  }

  testWidgets('new family: splash → welcome', (tester) async {
    // Real file I/O must run outside the test's FakeAsync zone.
    final store = (await tester.runAsync(() => ProgressStore.open(dir)))!;
    await pumpApp(tester, store);
    await passSplash(tester);
    expect(find.byType(WelcomeScreen), findsOneWidget);
  });

  testWidgets('returning family: splash → journey map', (tester) async {
    final store = (await tester.runAsync(() async {
      final store = await ProgressStore.open(dir);
      await store.saveProfile(
        const KidProfile(
          nickname: 'Nora',
          ageBand: AgeBand.preReader,
          track: LanguageTrack.both,
        ),
      );
      return store;
    }))!;
    await pumpApp(tester, store);
    await passSplash(tester);
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
