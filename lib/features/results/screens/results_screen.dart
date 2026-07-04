import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../quiz/providers/quiz_controller.dart';
import '../providers/results_providers.dart';
import '../share/share_card_service.dart';
import '../widgets/score_card.dart';

/// The share moment. This screen (and only this screen, plus the share
/// prompt) gets the flutter_animate budget — see CLAUDE.md design rules.
class ResultsScreen extends ConsumerStatefulWidget {
  const ResultsScreen({super.key});

  @override
  ConsumerState<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends ConsumerState<ResultsScreen> {
  final GlobalKey _cardKey = GlobalKey();
  bool _sharing = false;

  Future<void> _share() async {
    setState(() => _sharing = true);
    try {
      await ref.read(shareCardServiceProvider).shareCard(_cardKey);
      ref.read(analyticsProvider).log(AnalyticsEvents.cardShared);
    } on Exception {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sharing failed — try again.')),
        );
      }
    } finally {
      if (mounted) setState(() => _sharing = false);
    }
  }

  void _retake() {
    final controller = ref.read(quizControllerProvider.notifier);
    context.go(AppRoutes.languagePick);
    // Reset only after this screen is off the tree — resetting while its
    // providers still watch the session crashes the score computation.
    WidgetsBinding.instance.addPostFrameCallback((_) => controller.reset());
  }

  @override
  Widget build(BuildContext context) {
    final language = ref.watch(quizControllerProvider).language;
    // Transient during a retake reset; the router is already leaving.
    if (language == null) return const SizedBox.shrink();
    final score = ref.watch(quizScoreProvider);
    final save = ref.watch(saveResultProvider);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.nightDeep,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: AppSpacing.contentMaxWidth,
              ),
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  children: [
                    Expanded(
                      child:
                          Center(
                                child: RepaintBoundary(
                                  key: _cardKey,
                                  child: ScoreCard(
                                    score: score,
                                    language: language,
                                  ),
                                ),
                              )
                              .animate()
                              .fadeIn(duration: 500.ms)
                              .scale(
                                begin: const Offset(0.85, 0.85),
                                duration: 700.ms,
                                curve: Curves.easeOutBack,
                              ),
                    ),
                    if (save.hasError) ...[
                      const SizedBox(height: AppSpacing.s),
                      Text(
                        'Couldn’t save your result (offline?) — sharing still works.',
                        style: AppTypography.caption.copyWith(
                          color: AppColors.onNightSoft,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    const SizedBox(height: AppSpacing.l),
                    Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            ElevatedButton.icon(
                              onPressed: _sharing ? null : _share,
                              icon: const Icon(Icons.ios_share),
                              label: Text(
                                _sharing ? 'Preparing…' : 'Share your score',
                              ),
                            ),
                            const SizedBox(height: AppSpacing.s),
                            TextButton(
                              onPressed: () => context.go(AppRoutes.waitlist),
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.onNight,
                              ),
                              child: const Text(
                                'Want the full app? Join the waitlist',
                              ),
                            ),
                            TextButton(
                              onPressed: _retake,
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.onNightSoft,
                              ),
                              child: const Text('Retake the quiz'),
                            ),
                          ],
                        )
                        .animate()
                        .fadeIn(delay: 600.ms, duration: 400.ms)
                        .slideY(begin: 0.2, delay: 600.ms, duration: 400.ms),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
