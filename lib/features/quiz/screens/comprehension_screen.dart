import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/quiz_scaffold.dart';
import '../../../core/widgets/round_header.dart';
import '../providers/clip_player.dart';
import '../providers/quiz_controller.dart';
import '../widgets/play_clip_button.dart';

/// Round 1 — listening. Play a clip, pick its meaning, see the transcript.
class ComprehensionScreen extends ConsumerStatefulWidget {
  const ComprehensionScreen({super.key});

  @override
  ConsumerState<ComprehensionScreen> createState() =>
      _ComprehensionScreenState();
}

class _ComprehensionScreenState extends ConsumerState<ComprehensionScreen> {
  int _itemIndex = 0;
  int? _selected;
  bool _isPlaying = false;
  StreamSubscription<void>? _completeSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _completeSub = ref.read(clipPlayerProvider).onComplete.listen((_) {
        if (mounted) setState(() => _isPlaying = false);
      });
      _play();
    });
  }

  @override
  void dispose() {
    _completeSub?.cancel();
    super.dispose();
  }

  Future<void> _play() async {
    final item = ref.read(quizContentProvider).comprehension[_itemIndex];
    setState(() => _isPlaying = true);
    await ref.read(clipPlayerProvider).play(item.audioAsset);
  }

  void _pick(int optionIndex) {
    if (_selected != null) return;
    setState(() => _selected = optionIndex);
    ref.read(quizControllerProvider.notifier).answerComprehension(optionIndex);
  }

  void _next() {
    final total = ref.read(quizContentProvider).comprehension.length;
    ref.read(clipPlayerProvider).stop();
    if (_itemIndex + 1 >= total) {
      ref.read(analyticsProvider).log(AnalyticsEvents.comprehensionDone);
      context.go(AppRoutes.production);
      return;
    }
    setState(() {
      _itemIndex++;
      _selected = null;
    });
    _play();
  }

  @override
  Widget build(BuildContext context) {
    final items = ref.watch(quizContentProvider).comprehension;
    final item = items[_itemIndex];
    final answered = _selected != null;

    return QuizScaffold(
      header: RoundHeader(
        roundLabel: 'Round 1 · Listening',
        current: _itemIndex + 1,
        total: items.length,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          PlayClipButton(onTap: _play, isPlaying: _isPlaying),
          const SizedBox(height: AppSpacing.xl),
          if (answered) ...[
            Text(
              'IT SAID',
              style: AppTypography.label,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xs),
          ],
          Text(
            answered ? '“${item.transcript}”' : 'What does it mean?',
            style: AppTypography.title,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          for (var i = 0; i < item.options.length; i++) ...[
            OptionTile(
              label: item.options[i],
              state: _tileState(i, item.correctIndex),
              onTap: answered ? null : () => _pick(i),
            ),
            const SizedBox(height: AppSpacing.m),
          ],
        ],
      ),
      bottomAction: ElevatedButton(
        onPressed: answered ? _next : null,
        child: Text(_itemIndex + 1 >= items.length ? 'Next round' : 'Continue'),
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
