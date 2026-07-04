import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/quiz_scaffold.dart';
import '../../../core/widgets/round_header.dart';
import '../providers/attempt_recorder.dart';
import '../providers/quiz_controller.dart';
import '../widgets/record_button.dart';

/// Round 2 — speaking. v1 scores attempt vs. skip only; the recording is
/// deleted the moment it stops (CLAUDE.md privacy constraint).
class ProductionScreen extends ConsumerStatefulWidget {
  const ProductionScreen({super.key});

  @override
  ConsumerState<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends ConsumerState<ProductionScreen> {
  int _itemIndex = 0;
  bool _isRecording = false;
  bool? _attempted; // null = still open, true/false = outcome locked
  bool _micDenied = false;

  Future<void> _toggleRecording() async {
    final recorder = ref.read(attemptRecorderProvider);
    if (_isRecording) {
      final captured = await recorder.stopAndDiscard();
      if (!mounted) return;
      setState(() {
        _isRecording = false;
        _attempted = captured;
      });
      if (captured) {
        ref
            .read(quizControllerProvider.notifier)
            .recordProductionOutcome(attempted: true);
      }
      return;
    }

    if (!await recorder.hasPermission) {
      if (!mounted) return;
      setState(() => _micDenied = true);
      return;
    }
    await recorder.start();
    if (!mounted) return;
    setState(() => _isRecording = true);
  }

  void _skip() {
    ref
        .read(quizControllerProvider.notifier)
        .recordProductionOutcome(attempted: false);
    setState(() => _attempted = false);
  }

  void _next() {
    final total = ref.read(quizContentProvider).production.length;
    if (_itemIndex + 1 >= total) {
      ref.read(analyticsProvider).log(AnalyticsEvents.productionDone);
      context.go(AppRoutes.vocab);
      return;
    }
    setState(() {
      _itemIndex++;
      _attempted = null;
    });
  }

  @override
  void dispose() {
    if (_isRecording) {
      ref.read(attemptRecorderProvider).cancel();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final prompts = ref.watch(quizContentProvider).production;
    final prompt = prompts[_itemIndex];
    final done = _attempted != null;

    return QuizScaffold(
      header: RoundHeader(
        roundLabel: 'Round 2 · Speaking',
        current: _itemIndex + 1,
        total: prompts.length,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: AppColors.outline),
            ),
            child: Column(
              children: [
                Text(
                  prompt.instruction,
                  style: AppTypography.title,
                  textAlign: TextAlign.center,
                ),
                if (done) ...[
                  const SizedBox(height: AppSpacing.l),
                  Text('One way to say it:', style: AppTypography.caption),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    prompt.example,
                    style: AppTypography.bodyStrong.copyWith(
                      color: AppColors.teal,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (!done)
            RecordButton(isRecording: _isRecording, onTap: _toggleRecording),
          if (done)
            Text(
              _attempted!
                  ? 'Respect — you went for it. 🎤'
                  : 'Skipped. No judgment. (Some judgment.)',
              style: AppTypography.bodySoft,
              textAlign: TextAlign.center,
            ),
          if (_micDenied) ...[
            const SizedBox(height: AppSpacing.l),
            Text(
              'Mic access is off — you can enable it in Settings, or skip '
              'this round. Nothing you say is ever stored.',
              style: AppTypography.caption.copyWith(color: AppColors.error),
              textAlign: TextAlign.center,
            ),
          ],
        ],
      ),
      bottomAction: done
          ? ElevatedButton(
              onPressed: _next,
              child: Text(
                _itemIndex + 1 >= prompts.length ? 'Next round' : 'Continue',
              ),
            )
          : TextButton(
              onPressed: _isRecording ? null : _skip,
              child: const Text('Skip this one'),
            ),
    );
  }
}
