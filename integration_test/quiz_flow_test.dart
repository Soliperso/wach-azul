import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:wach_azul_quiz/app.dart';
import 'package:wach_azul_quiz/features/quiz/content/darja_content.dart';
import 'package:wach_azul_quiz/main.dart' show bootstrap;

/// End-to-end run of the full quiz on a real device/simulator:
/// darja → self-ID → 5 listening items → skip 3 speaking prompts →
/// 7 speed items → score card. The speaking round is skipped so the test
/// never hits the OS microphone-permission dialog.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('full quiz flow reaches the score card', (tester) async {
    // Same startup as main(): initializes Supabase when dart-defines are
    // set, so the test exercises the live backend end to end.
    await bootstrap();
    await tester.pumpWidget(const ProviderScope(child: WachAzulApp()));
    await tester.pumpAndSettle();

    // Screen 1 — language pick.
    expect(find.text('Wach rak? Azul!'), findsOneWidget);
    await tester.tap(find.text('Darja'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Start the quiz'));
    await tester.pumpAndSettle();

    // Screen 2 — self-ID.
    await tester.tap(find.text('I understand, but can\'t reply'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Screen 3 — listening round: always tap the correct option.
    for (var i = 0; i < darjaComprehension.length; i++) {
      final item = darjaComprehension[i];
      await tester.tap(find.text(item.options[item.correctIndex]));
      await tester.pumpAndSettle();
      final isLast = i == darjaComprehension.length - 1;
      await tester.tap(find.text(isLast ? 'Next round' : 'Continue'));
      await tester.pumpAndSettle();
    }

    // Screen 4 — speaking round: skip all three prompts. The final 'Next
    // round' lands on the speed round, whose timer animates continuously —
    // pumpAndSettle would block until every item times out, so use bounded
    // pumps from there on.
    for (var i = 0; i < darjaProduction.length; i++) {
      await tester.tap(find.text('Skip this one'));
      await tester.pumpAndSettle();
      final isLast = i == darjaProduction.length - 1;
      await tester.tap(find.text(isLast ? 'Next round' : 'Continue'));
      if (isLast) {
        await tester.pump(const Duration(milliseconds: 400));
      } else {
        await tester.pumpAndSettle();
      }
    }

    // Screen 5 — speed round: tap the correct option before the 7s timer.
    for (final item in darjaVocab) {
      await tester.tap(find.text(item.options[item.correctIndex]));
      await tester.pump();
      // Feedback flash (450ms) + advance to the next item.
      await tester.pump(const Duration(milliseconds: 700));
    }

    // Results — perfect listening + vocab, skipped speaking = 80.
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('80'), findsOneWidget);
    expect(find.text('Share your score'), findsOneWidget);
    expect(find.textContaining('Cha3bi Certified'), findsWidgets);

    // Waitlist screen is reachable and validates input.
    await tester.tap(find.text('Want the full app? Join the waitlist'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'not-an-email');
    await tester.tap(find.text('Join the waitlist'));
    await tester.pumpAndSettle();
    expect(find.text('That email doesn’t look right.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'test@example.com');
    await tester.tap(find.text('Join the waitlist'));
    await tester.pumpAndSettle(const Duration(seconds: 2));
    expect(find.text('You’re on the list!'), findsOneWidget);

    // Retake: back to the card, then reset to a fresh quiz without
    // crashing (regression test — reset used to race the results screen).
    await tester.tap(find.text('Back to your score card'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Retake the quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Wach rak? Azul!'), findsOneWidget);
    await tester.tap(find.text('Darja'));
    await tester.pumpAndSettle();
    expect(find.text('Start the quiz'), findsOneWidget);
  });
}
