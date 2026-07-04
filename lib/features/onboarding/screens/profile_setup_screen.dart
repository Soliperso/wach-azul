import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/data/kid_profile.dart';
import '../../../core/data/progress_store.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../../curriculum/models/curriculum.dart';
import '../providers/onboarding_controller.dart';

/// Onboarding step 2: nickname + age band, then the profile is saved and
/// the router carries the family home. Privacy rule (PRD §7): a nickname
/// and an age band — nothing else, ever.
class ProfileSetupScreen extends ConsumerStatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  ConsumerState<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends ConsumerState<ProfileSetupScreen> {
  final TextEditingController _nickname = TextEditingController();

  @override
  void dispose() {
    _nickname.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    final draft = ref.read(onboardingControllerProvider);
    final profile = KidProfile(
      nickname: _nickname.text.trim(),
      ageBand: draft.ageBand!,
      // The language screen always sets a track; `both` is a safe fallback
      // if this screen is ever reached out of order.
      track: draft.track ?? LanguageTrack.both,
    );
    await ref.read(progressStoreProvider.notifier).saveProfile(profile);
    ref.read(analyticsProvider).log(AnalyticsEvents.onboardingDone, {
      'track': profile.track.name,
      'ageBand': profile.ageBand.name,
    });
    ref.read(onboardingControllerProvider.notifier).reset();
    if (mounted) context.go(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    final draft = ref.watch(onboardingControllerProvider);
    final canFinish =
        _nickname.text.trim().isNotEmpty && draft.ageBand != null;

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
                    'Who is playing?',
                    style: AppTypography.headline,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.s),
                  Text(
                    'Just a nickname — no real names needed.',
                    style: AppTypography.bodySoft,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  Text('NICKNAME', style: AppTypography.label),
                  const SizedBox(height: AppSpacing.m),
                  TextField(
                    controller: _nickname,
                    maxLength: 12,
                    textCapitalization: TextCapitalization.words,
                    style: AppTypography.bodyStrong,
                    decoration: const InputDecoration(
                      hintText: 'What do we call you?',
                      counterText: '',
                    ),
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text('HOW BIG IS OUR EXPLORER?', style: AppTypography.label),
                  const SizedBox(height: AppSpacing.m),
                  Row(
                    children: [
                      for (final band in AgeBand.values) ...[
                        Expanded(
                          child: _AgeBandCard(
                            band: band,
                            selected: draft.ageBand == band,
                            onTap: () => ref
                                .read(onboardingControllerProvider.notifier)
                                .pickAgeBand(band),
                          ),
                        ),
                        if (band != AgeBand.values.last)
                          const SizedBox(width: AppSpacing.l),
                      ],
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxl),
                  SizedBox(
                    height: AppSpacing.kidTapTarget,
                    child: ElevatedButton(
                      onPressed: canFinish ? _finish : null,
                      child: const Text('Done!'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// One selectable age-band card: big age label + friendly nickname.
class _AgeBandCard extends StatelessWidget {
  const _AgeBandCard({
    required this.band,
    required this.selected,
    required this.onTap,
  });

  final AgeBand band;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return BouncyCard(
      onTap: onTap,
      color: selected ? AppColors.grassTint : AppColors.surface,
      borderColor: selected ? AppColors.grassGreen : null,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.l,
        vertical: AppSpacing.xl,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.kidTapTarget),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(band.label, style: AppTypography.word),
            const SizedBox(height: AppSpacing.xs),
            Text(
              band.nickname,
              style: AppTypography.bodySoft,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
