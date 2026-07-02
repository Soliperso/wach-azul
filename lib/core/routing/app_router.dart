import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/quiz/screens/comprehension_screen.dart';
import '../../features/quiz/screens/language_pick_screen.dart';
import '../../features/quiz/screens/production_screen.dart';
import '../../features/quiz/screens/self_id_screen.dart';
import '../../features/quiz/screens/vocab_screen.dart';
import '../../features/results/screens/results_screen.dart';
import '../../features/waitlist/screens/email_capture_screen.dart';

/// Linear quiz flow. All state lives in Riverpod, so routes carry no
/// arguments and deep-linking mid-quiz is intentionally unsupported.
abstract final class AppRoutes {
  static const String languagePick = '/';
  static const String selfId = '/self-id';
  static const String comprehension = '/comprehension';
  static const String production = '/production';
  static const String vocab = '/vocab';
  static const String results = '/results';
  static const String waitlist = '/waitlist';
}

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.languagePick,
    routes: [
      GoRoute(
        path: AppRoutes.languagePick,
        builder: (context, state) => const LanguagePickScreen(),
      ),
      GoRoute(
        path: AppRoutes.selfId,
        builder: (context, state) => const SelfIdScreen(),
      ),
      GoRoute(
        path: AppRoutes.comprehension,
        builder: (context, state) => const ComprehensionScreen(),
      ),
      GoRoute(
        path: AppRoutes.production,
        builder: (context, state) => const ProductionScreen(),
      ),
      GoRoute(
        path: AppRoutes.vocab,
        builder: (context, state) => const VocabScreen(),
      ),
      GoRoute(
        path: AppRoutes.results,
        builder: (context, state) => const ResultsScreen(),
      ),
      GoRoute(
        path: AppRoutes.waitlist,
        builder: (context, state) => const EmailCaptureScreen(),
      ),
    ],
  );
});
