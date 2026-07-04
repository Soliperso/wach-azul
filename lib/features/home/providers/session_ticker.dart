import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/data/progress_store.dart';

/// Counts play time while the home journey map is on screen (PRD §3.1:
/// session time limits with a gentle wind-down).
///
/// The home screen watches this provider; while it has a listener a
/// periodic timer adds one play minute per minute to the store. When the
/// screen unmounts the provider auto-disposes and the timer stops.
///
/// Also logs the `limit_reached` analytics event exactly once, when the
/// daily limit flips from not-reached to reached.
final sessionTickerProvider = Provider.autoDispose<void>((ref) {
  final store = ref.read(progressStoreProvider.notifier);

  final timer = Timer.periodic(const Duration(minutes: 1), (_) {
    store.addPlayMinutes(1);
  });
  ref.onDispose(timer.cancel);

  ref.listen<bool>(
    progressStoreProvider.select((p) => p.limitReached),
    (previous, next) {
      if (next && previous != true) {
        ref.read(analyticsProvider).log(AnalyticsEvents.limitReached);
      }
    },
  );
});
