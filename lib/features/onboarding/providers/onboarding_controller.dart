import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../curriculum/models/curriculum.dart';

/// The in-progress onboarding choices, carried between the welcome →
/// language → profile screens. Nothing here is persisted — the profile is
/// only saved once the parent taps Done on the last step.
@immutable
class OnboardingDraft {
  const OnboardingDraft({this.track, this.ageBand});

  final LanguageTrack? track;
  final AgeBand? ageBand;

  OnboardingDraft copyWith({LanguageTrack? track, AgeBand? ageBand}) {
    return OnboardingDraft(
      track: track ?? this.track,
      ageBand: ageBand ?? this.ageBand,
    );
  }
}

/// Holds the draft while the parent walks the onboarding flow.
class OnboardingController extends StateNotifier<OnboardingDraft> {
  OnboardingController() : super(const OnboardingDraft());

  void pickTrack(LanguageTrack track) {
    state = state.copyWith(track: track);
  }

  void pickAgeBand(AgeBand ageBand) {
    state = state.copyWith(ageBand: ageBand);
  }

  /// Clears the draft (after saving, or when onboarding restarts).
  void reset() {
    state = const OnboardingDraft();
  }
}

final onboardingControllerProvider =
    StateNotifierProvider<OnboardingController, OnboardingDraft>(
      (ref) => OnboardingController(),
    );
