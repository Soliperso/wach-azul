import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/data/quiz_repository.dart';
import '../../../core/data/repository_provider.dart';
import '../../quiz/providers/quiz_controller.dart';
import '../../results/providers/results_providers.dart';

enum WaitlistStatus { idle, submitting, success, failure }

/// Email capture. The one place PII is allowed (CLAUDE.md) — a single
/// INSERT, no reads, no account.
class WaitlistController extends Notifier<WaitlistStatus> {
  @override
  WaitlistStatus build() => WaitlistStatus.idle;

  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  bool isValidEmail(String email) => _emailPattern.hasMatch(email.trim());

  Future<void> submit(String email) async {
    if (state == WaitlistStatus.submitting) return;
    state = WaitlistStatus.submitting;

    final session = ref.read(quizControllerProvider);
    final score = ref.read(quizScoreProvider);

    try {
      await ref
          .read(quizRepositoryProvider)
          .saveWaitlistEntry(
            email: email.trim(),
            language: session.language?.dbValue ?? 'unknown',
            finalLevel: score.tier.nameFor(session.language!),
          );
      ref.read(analyticsProvider).log(AnalyticsEvents.emailCaptured);
      state = WaitlistStatus.success;
    } on QuizRepositoryException {
      state = WaitlistStatus.failure;
    }
  }
}

final waitlistControllerProvider =
    NotifierProvider<WaitlistController, WaitlistStatus>(
      WaitlistController.new,
    );
