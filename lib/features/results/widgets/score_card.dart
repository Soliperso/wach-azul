import 'dart:math' as math;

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
  const ScoreCard({super.key, required this.score, required this.language});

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
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(color: AppColors.onNightFaint),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.nightIndigo, AppColors.nightTeal],
            ),
          ),
          child: Stack(
            children: [
              // Oversized yaz watermark — quiet cultural texture behind
              // the content, cropped by the card's rounded clip.
              Positioned(
                right: -40,
                top: 120,
                child: Text('ⵣ', style: AppTypography.cardWatermark),
              ),
              Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: _CardContent(score: score, language: language),
              ),
            ],
          ),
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
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.m,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: AppColors.onNightFill,
            borderRadius: BorderRadius.circular(AppRadius.pill),
            border: Border.all(color: AppColors.onNightFaint),
          ),
          child: Text(
            language.badge,
            style: AppTypography.label.copyWith(
              color: AppColors.amazighYellow,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.m),
        Text(
          'HERITAGE LANGUAGE SCORE',
          style: AppTypography.label.copyWith(color: AppColors.onNightSoft),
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
          style: AppTypography.bodySoft.copyWith(color: AppColors.onNightSoft),
          textAlign: TextAlign.center,
        ),
        const Spacer(),
        _ScoreRing(score: score.finalScore),
        const SizedBox(height: AppSpacing.xl),
        _BreakdownRow(score: score),
        const Spacer(),
        const Divider(color: AppColors.onNightFaint, height: 1),
        const SizedBox(height: AppSpacing.m),
        Text(
          'Wach/Azul Quiz · how\'s YOUR mother tongue?',
          style: AppTypography.caption.copyWith(color: AppColors.onNightSoft),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

/// Static arc gauge: the 0–100 score drawn as a ring, number centered.
class _ScoreRing extends StatelessWidget {
  const _ScoreRing({required this.score});

  final int score;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 150,
      child: CustomPaint(
        painter: _ScoreRingPainter(fraction: score / 100),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('$score', style: AppTypography.cardScore),
              Text(
                '/ 100',
                style: AppTypography.label.copyWith(
                  color: AppColors.onNightSoft,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScoreRingPainter extends CustomPainter {
  const _ScoreRingPainter({required this.fraction});

  final double fraction;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 8.0;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2);

    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = AppColors.onNightFaint;
    canvas.drawArc(arcRect, 0, 2 * math.pi, false, track);

    final progress = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = AppColors.amazighYellow;
    canvas.drawArc(
      arcRect,
      -math.pi / 2,
      2 * math.pi * fraction.clamp(0.0, 1.0),
      false,
      progress,
    );
  }

  @override
  bool shouldRepaint(_ScoreRingPainter oldDelegate) =>
      oldDelegate.fraction != fraction;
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
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.m,
                  vertical: AppSpacing.s,
                ),
                decoration: BoxDecoration(
                  color: AppColors.onNightFill,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                  border: Border.all(color: AppColors.onNightFaint),
                ),
                child: Text(
                  '$emoji $value',
                  style: AppTypography.caption.copyWith(
                    color: AppColors.onNight,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
