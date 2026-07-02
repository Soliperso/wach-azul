import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Event names — keep in sync with anything downstream that parses logs.
abstract final class AnalyticsEvents {
  static const String quizStarted = 'quiz_started';
  static const String languagePicked = 'language_picked';
  static const String selfIdPicked = 'self_id_picked';
  static const String comprehensionDone = 'comprehension_done';
  static const String productionDone = 'production_done';
  static const String vocabDone = 'vocab_done';
  static const String quizCompleted = 'quiz_completed';
  static const String cardShared = 'card_shared';
  static const String emailCaptured = 'email_captured';
  static const String saveFailed = 'save_failed';
}

/// v1 analytics: structured debug logging only. No third-party SDK —
/// completions and email rate are measured in Supabase (see docs/METRICS.md).
class Analytics {
  const Analytics();

  void log(String event, [Map<String, Object?> props = const {}]) {
    debugPrint('[analytics] $event ${props.isEmpty ? '' : props}');
  }
}

final analyticsProvider = Provider<Analytics>((ref) => const Analytics());
