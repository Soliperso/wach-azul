import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Event names — keep in sync with anything downstream that parses logs.
abstract final class AnalyticsEvents {
  static const String onboardingDone = 'onboarding_done';
  static const String unitStarted = 'unit_started';
  static const String unitCompleted = 'unit_completed';
  static const String gameDone = 'game_done';
  static const String wordAttempted = 'word_attempted';
  static const String stickerEarned = 'sticker_earned';
  static const String parentZoneOpened = 'parent_zone_opened';
  static const String limitReached = 'limit_reached';
}

/// v1 analytics: structured debug logging only. No third-party SDK — the
/// Kids Category forbids third-party tracking outright (PRD §7).
class Analytics {
  const Analytics();

  void log(String event, [Map<String, Object?> props = const {}]) {
    debugPrint('[analytics] $event ${props.isEmpty ? '' : props}');
  }
}

final analyticsProvider = Provider<Analytics>((ref) => const Analytics());
