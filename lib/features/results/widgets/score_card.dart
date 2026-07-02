import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../quiz/models/quiz_language.dart';
import '../logic/score_calculator.dart';

/// The product (per CLAUDE.md): a 9:16 Instagram-story card. Rendered
/// on-screen and captured via RepaintBoundary for sharing — keep it
/// self-contained and free of interactive widgets.
class ScoreCard extends StatelessWidget {
  const ScoreCard({
    super.key,
    required this.score,
    required this.language,
  });

  final QuizScore score;
  final QuizLanguage language;

  /// Fixed design canvas: the card is laid out at 360×640 (9:16) and
  /// scaled by FittedBox, so it can never overflow regardless of how
  /// small it renders on screen.
  static const Size designSize = Size(360, 640);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 9 / 16,
      child: FittedBox(
        child: Container(
          width: designSize.width,
          height: designSize.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.nightIndigo, AppColors.nightTeal],
            ),
          ),
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: _CardContent(score: score, language: language),
        ),
      ),
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent({required this.score, required this.language});

  final QuizScore score;
  final QuizLanguage language;

  @override
  Widget build(BuildContext context) {
    return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              language.badge,
              style: AppTypography.headline.copyWith(
                color: AppColors.amazighYellow,
              ),
            ),
            const SizedBox(height: AppSpacing.s),
            Text(
              'HERITAGE LANGUAGE SCORE',
              style: AppTypography.label
                  .copyWith(color: AppColors.onNightSoft),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Text(score.tier.emoji, style: AppTypography.cardEmoji),
            const SizedBox(height: AppSpacing.l),
            Text(
              score.tier.nameFor(language),
              style: AppTypography.cardLevel,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.m),
            Text(
              score.tier.tagline,
              style:
                  AppTypography.bodySoft.copyWith(color: AppColors.onNightSoft),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Text('${score.finalScore}', style: AppTypography.cardScore),
            Text(
              'OUT OF 100',
              style:
                  AppTypography.label.copyWith(color: AppColors.onNightSoft),
            ),
            const SizedBox(height: AppSpacing.xl),
            _BreakdownRow(score: score),
            const Spacer(),
            Text(
              'Wach/Azul Quiz · how\'s YOUR mother tongue?',
              style:
                  AppTypography.caption.copyWith(color: AppColors.onNightSoft),
              textAlign: TextAlign.center,
            ),
      ],
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.score});

  final QuizScore score;

  @override
  Widget build(BuildContext context) {
    final chips = [
      ('👂', '${score.comprehensionCorrect}/${score.comprehensionTotal}'),
      ('🎤', score.productionAttempted ? 'spoke up' : 'quiet'),
      ('⚡', '${score.vocabCorrect}/${score.vocabTotal}'),
    ];
    // scaleDown so the three chips can never overflow the card, whatever
    // the breakdown text lengths end up being.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (emoji, value) in chips)
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.m,
                  vertical: AppSpacing.s,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: AppColors.onNightSoft),
                ),
                child: Text(
                  '$emoji $value',
                  style: AppTypography.caption
                      .copyWith(color: AppColors.onNight),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
