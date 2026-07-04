import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/curriculum/curriculum_provider.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/home/screens/sticker_book_screen.dart';
import '../../features/lesson/screens/lesson_screen.dart';
import '../../features/onboarding/screens/language_pick_screen.dart';
import '../../features/onboarding/screens/profile_setup_screen.dart';
import '../../features/onboarding/screens/splash_screen.dart';
import '../../features/onboarding/screens/welcome_screen.dart';
import '../../features/parent/screens/parent_gate_screen.dart';
import '../../features/parent/screens/parent_zone_screen.dart';
import '../data/progress_store.dart';

abstract final class AppRoutes {
  static const String home = '/';
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String languagePick = '/language';
  static const String profileSetup = '/profile';
  static const String stickerBook = '/stickers';
  static const String parentGate = '/gate';
  static const String parentZone = '/parent';

  /// Lesson route carries only the unit id; all flow state lives in
  /// Riverpod. Deep-linking mid-lesson is intentionally unsupported.
  static String lesson(String unitId) => '/lesson/$unitId';
}

const _onboardingPaths = {
  AppRoutes.welcome,
  AppRoutes.languagePick,
  AppRoutes.profileSetup,
};

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    redirect: (context, state) {
      // The splash is exempt — it forwards to home itself after its beat.
      if (state.matchedLocation == AppRoutes.splash) return null;
      // Read (not watch): the redirect runs per-navigation, and rebuilding
      // the router mid-flow would reset navigation state.
      final hasProfile = ref.read(
        progressStoreProvider.select((p) => p.hasProfile),
      );
      final inOnboarding = _onboardingPaths.contains(state.matchedLocation);
      if (!hasProfile && !inOnboarding) return AppRoutes.welcome;
      if (hasProfile && inOnboarding) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.languagePick,
        builder: (context, state) => const LanguagePickScreen(),
      ),
      GoRoute(
        path: AppRoutes.profileSetup,
        builder: (context, state) => const ProfileSetupScreen(),
      ),
      GoRoute(
        path: AppRoutes.stickerBook,
        builder: (context, state) => const StickerBookScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentGate,
        builder: (context, state) => const ParentGateScreen(),
      ),
      GoRoute(
        path: AppRoutes.parentZone,
        builder: (context, state) => const ParentZoneScreen(),
      ),
      GoRoute(
        path: '/lesson/:unitId',
        redirect: (context, state) {
          // Unknown unit id (stale link): back to the map.
          final id = state.pathParameters['unitId'];
          return (id == null || unitById(id) == null) ? AppRoutes.home : null;
        },
        builder: (context, state) =>
            LessonScreen(unitId: state.pathParameters['unitId']!),
      ),
    ],
  );
});
