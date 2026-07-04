import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/data/progress_store.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/fenni_mascot.dart';
import '../../curriculum/models/curriculum.dart';

/// Stage 5 — celebration: night backdrop, cheering Fenni, and the unit
/// sticker revealed with a one-shot 3D tilt. Persists completion once.
class CelebrationStage extends ConsumerStatefulWidget {
  const CelebrationStage({super.key, required this.unit});

  final CurriculumUnit unit;

  @override
  ConsumerState<CelebrationStage> createState() => _CelebrationStageState();
}

class _CelebrationStageState extends ConsumerState<CelebrationStage> {
  @override
  void initState() {
    super.initState();
    HapticFeedback.mediumImpact();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final unit = widget.unit;
      ref
          .read(progressStoreProvider.notifier)
          .completeUnit(unit.id, sticker: unit.emoji);
      final analytics = ref.read(analyticsProvider);
      analytics.log(AnalyticsEvents.unitCompleted, {'unitId': unit.id});
      analytics.log(AnalyticsEvents.stickerEarned, {'sticker': unit.emoji});
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.nightIndigo, AppColors.nightDeep],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSpacing.contentMaxWidth,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const FenniMascot(size: 130, mood: FenniMood.cheering)
                          .animate()
                          .scale(
                            begin: const Offset(0.7, 0.7),
                            duration: 400.ms,
                            curve: Curves.easeOutBack,
                          )
                          .fade(duration: 300.ms),
                      const SizedBox(height: AppSpacing.xl),
                      Text(
                        'You did it!',
                        style: AppTypography.celebrationTitle,
                        textAlign: TextAlign.center,
                      ).animate(delay: 200.ms).fade(duration: 350.ms),
                      const SizedBox(height: AppSpacing.s),
                      Text(
                        '${widget.unit.title} — new sticker!',
                        style: AppTypography.celebrationSoft,
                        textAlign: TextAlign.center,
                      ).animate(delay: 300.ms).fade(duration: 350.ms),
                      const SizedBox(height: AppSpacing.xxl),
                      _StickerReveal(emoji: widget.unit.emoji),
                      const SizedBox(height: AppSpacing.xxl),
                      SizedBox(
                        width: double.infinity,
                        height: AppSpacing.kidTapTarget,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.amazighYellow,
                            foregroundColor: AppColors.ink,
                          ),
                          onPressed: () => context.go(AppRoutes.home),
                          child: const Text('Back to the map'),
                        ),
                      ).animate(delay: 700.ms).fade(duration: 400.ms),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The earned sticker: glowing ring + one-shot 3D flip-in (X-axis tilt
/// with perspective) so it lands like a real medal.
class _StickerReveal extends StatelessWidget {
  const _StickerReveal({required this.emoji});

  final String emoji;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 1.0, end: 0.0),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutBack,
      builder: (context, t, child) {
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateX(t * 1.2),
          child: Opacity(opacity: (1 - t).clamp(0.0, 1.0), child: child),
        );
      },
      child: Container(
        width: 150,
        height: 150,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.onNightFill,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.amazighYellow, width: 3),
          boxShadow: const [
            BoxShadow(color: AppColors.onNightFaint, blurRadius: 40),
          ],
        ),
        child: Text(emoji, style: AppTypography.emojiHero),
      ),
    );
  }
}
