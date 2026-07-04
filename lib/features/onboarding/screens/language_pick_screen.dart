import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../../curriculum/models/curriculum.dart';
import '../providers/onboarding_controller.dart';

/// Onboarding step 1: the family picks its language track
/// (Darja / Kabyle / both). One oversized card per track.
class LanguagePickScreen extends ConsumerWidget {
  const LanguagePickScreen({super.key});

  /// Accent tint per track — keeps the three cards distinct at a glance.
  static Color _tintFor(LanguageTrack track) => switch (track) {
    LanguageTrack.darja => AppColors.terracottaTint,
    LanguageTrack.kabyle => AppColors.yellowTint,
    LanguageTrack.both => AppColors.tealTint,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.contentMaxWidth,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Which words are yours?',
                    style: AppTypography.headline,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.s),
                  Text(
                    'Pick the language your family speaks — you can change it later.',
                    style: AppTypography.bodySoft,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  for (final track in LanguageTrack.values) ...[
                    _TrackCard(
                      track: track,
                      tint: _tintFor(track),
                      onTap: () {
                        ref
                            .read(onboardingControllerProvider.notifier)
                            .pickTrack(track);
                        context.go(AppRoutes.profileSetup);
                      },
                    ),
                    if (track != LanguageTrack.values.last)
                      const SizedBox(height: AppSpacing.l),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One tappable track option: badge(s) + label + sublabel.
class _TrackCard extends StatelessWidget {
  const _TrackCard({
    required this.track,
    required this.tint,
    required this.onTap,
  });

  final LanguageTrack track;
  final Color tint;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.kidTapTarget),
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(track.label, style: AppTypography.title),
                  const SizedBox(height: AppSpacing.xs),
                  Text(track.sublabel, style: AppTypography.bodySoft),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.l),
            for (final language in track.languages) ...[
              _LanguageBadge(badge: language.badge, tint: tint),
              if (language != track.languages.last)
                const SizedBox(width: AppSpacing.s),
            ],
          ],
        ),
      ),
    );
  }
}

/// Round badge chip showing a heritage-language mark (DZ / ⵣ).
class _LanguageBadge extends StatelessWidget {
  const _LanguageBadge({required this.badge, required this.tint});

  final String badge;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSpacing.xxxl,
      height: AppSpacing.xxxl,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
      child: Text(badge, style: AppTypography.bodyStrong),
    );
  }
}
