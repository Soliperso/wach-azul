import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/quiz_scaffold.dart';
import '../../../core/widgets/round_header.dart';
import '../providers/quiz_controller.dart';

const _itemSeconds = 7;
const _feedbackFlash = Duration(milliseconds: 450);

/// Round 3 — vocab speed round. The timer bar is the one animation the
/// quiz screens are allowed (CLAUDE.md animation budget).
class VocabScreen extends ConsumerStatefulWidget {
  const VocabScreen({super.key});

  @override
  ConsumerState<VocabScreen> createState() => _VocabScreenState();
}

class _VocabScreenState extends ConsumerState<VocabScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _timer;
  int _itemIndex = 0;
  int? _selected;
  bool _locked = false;

  @override
  void initState() {
    super.initState();
    _timer =
        AnimationController(
          vsync: this,
          duration: const Duration(seconds: _itemSeconds),
        )..addStatusListener((status) {
          if (status == AnimationStatus.completed) _timeOut();
        });
    _timer.forward();
  }

  @override
  void dispose() {
    _timer.dispose();
    super.dispose();
  }

  void _timeOut() {
    if (_locked) return;
    _locked = true;
    ref.read(quizControllerProvider.notifier).timeOutVocab();
    _advanceAfterFlash();
  }

  void _pick(int optionIndex) {
    if (_locked) return;
    _locked = true;
    _timer.stop();
    setState(() => _selected = optionIndex);
    ref.read(quizControllerProvider.notifier).answerVocab(optionIndex);
    _advanceAfterFlash();
  }

  Future<void> _advanceAfterFlash() async {
    await Future<void>.delayed(_feedbackFlash);
    if (!mounted) return;
    final total = ref.read(quizContentProvider).vocab.length;
    if (_itemIndex + 1 >= total) {
      ref.read(analyticsProvider).log(AnalyticsEvents.vocabDone);
      context.go(AppRoutes.results);
      return;
    }
    setState(() {
      _itemIndex++;
      _selected = null;
      _locked = false;
    });
    _timer
      ..reset()
      ..forward();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(quizContentProvider).vocab;
    final item = items[_itemIndex];

    return QuizScaffold(
      scrollable: false,
      header: RoundHeader(
        roundLabel: 'Round 3 · Speed',
        current: _itemIndex + 1,
        total: items.length,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AnimatedBuilder(
            animation: _timer,
            builder: (context, _) => ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.pill),
              child: LinearProgressIndicator(
                value: 1 - _timer.value,
                minHeight: 10,
                backgroundColor: AppColors.sandDeep,
                valueColor: AlwaysStoppedAnimation<Color>(
                  _timer.value > 0.7
                      ? AppColors.error
                      : AppColors.amazighYellow,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          Text(
            'Quick — which one is…',
            style: AppTypography.caption,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.s),
          Text(
            item.prompt,
            style: AppTypography.headline,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          for (var i = 0; i < item.options.length; i++) ...[
            OptionTile(
              label: item.options[i],
              state: _tileState(i, item.correctIndex),
              onTap: _locked ? null : () => _pick(i),
            ),
            const SizedBox(height: AppSpacing.m),
          ],
        ],
      ),
    );
  }

  OptionTileState _tileState(int optionIndex, int correctIndex) {
    if (_selected == null) return OptionTileState.idle;
    if (optionIndex == correctIndex) return OptionTileState.correct;
    if (optionIndex == _selected) return OptionTileState.wrong;
    return OptionTileState.idle;
  }
}
