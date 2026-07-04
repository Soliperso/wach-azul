import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/data/progress_store.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../../curriculum/curriculum_provider.dart';

/// The sticker book: one slot per unit in the kid's track — earned
/// stickers shine, the rest wait as mystery slots (PRD §3.10).
class StickerBookScreen extends ConsumerWidget {
  const StickerBookScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(progressStoreProvider);
    final profile = progress.profile;
    if (profile == null) {
      return const Scaffold(backgroundColor: AppColors.sand);
    }
    final units = unitsForTrack(profile.track);

    return Scaffold(
      backgroundColor: AppColors.sand,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.m,
                AppSpacing.m,
                AppSpacing.xl,
                AppSpacing.s,
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => context.go(AppRoutes.home),
                    icon: const Icon(
                      Icons.arrow_back_rounded,
                      color: AppColors.inkSoft,
                    ),
                    iconSize: AppSpacing.xl,
                    tooltip: 'Back to the map',
                  ),
                  const SizedBox(width: AppSpacing.s),
                  Text('Your stickers!', style: AppTypography.headline),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xl),
              child: Text(
                progress.stickers.isEmpty
                    ? 'Finish a lesson to win your first sticker ⭐'
                    : '${progress.stickers.length} of ${units.length} — keep going!',
                style: AppTypography.bodySoft,
              ),
            ),
            Expanded(
              child: GridView.count(
                padding: const EdgeInsets.all(AppSpacing.xl),
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.l,
                crossAxisSpacing: AppSpacing.l,
                children: [
                  for (final unit in units)
                    progress.completedUnitIds.contains(unit.id)
                        ? _EarnedSticker(emoji: unit.emoji, title: unit.title)
                        : const _EmptySlot(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A won sticker: big emoji on a warm yellow card.
class _EarnedSticker extends StatelessWidget {
  const _EarnedSticker({required this.emoji, required this.title});

  final String emoji;
  final String title;

  @override
  Widget build(BuildContext context) {
    return BouncyCard(
      color: AppColors.yellowTint,
      borderColor: AppColors.amazighYellowDark,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: AppTypography.emojiLarge),
          const SizedBox(height: AppSpacing.m),
          Text(title, style: AppTypography.bodyStrong),
        ],
      ),
    );
  }
}

/// A not-yet-won slot: dashed-feeling muted card with a mystery mark.
class _EmptySlot extends StatelessWidget {
  const _EmptySlot();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.sandDeep,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outline, width: 2),
      ),
      child: Center(
        child: Text(
          '?',
          style: AppTypography.emojiLarge.copyWith(color: AppColors.inkFaint),
        ),
      ),
    );
  }
}
