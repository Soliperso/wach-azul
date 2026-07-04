import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/audio/clip_player.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../../../core/widgets/fenni_mascot.dart';
import '../../curriculum/models/curriculum.dart';

/// One round: a spoken target and three emoji options.
class _ListenRound {
  _ListenRound(this.target, this.options);

  final VocabWord target;
  final List<VocabWord> options;
}

/// Stage 2 — tap what you hear: 4 rounds, warm retries, no penalties
/// (PRD §3.3: wrong answers get a warm retry, never a buzzer).
class ListenGameStage extends ConsumerStatefulWidget {
  const ListenGameStage({super.key, required this.unit, required this.onDone});

  final CurriculumUnit unit;
  final VoidCallback onDone;

  @override
  ConsumerState<ListenGameStage> createState() => _ListenGameStageState();
}

class _ListenGameStageState extends ConsumerState<ListenGameStage> {
  static const int _roundCount = 4;

  late final List<_ListenRound> _rounds;
  int _round = 0;
  String? _wrongId;
  String? _correctId;
  int _wobbles = 0;

  @override
  void initState() {
    super.initState();
    final rng = Random();
    final targets = [...widget.unit.words]..shuffle(rng);
    _rounds = [
      for (final target in targets.take(_roundCount))
        _ListenRound(target, () {
          final decoys = widget.unit.words
              .where((w) => w.id != target.id)
              .toList()
            ..shuffle(rng);
          return [target, ...decoys.take(2)]..shuffle(rng);
        }()),
    ];
    WidgetsBinding.instance.addPostFrameCallback((_) => _play());
  }

  _ListenRound get _current => _rounds[_round];

  void _play() {
    ref
        .read(clipPlayerProvider)
        .play(widget.unit.audioAsset(_current.target));
  }

  Future<void> _tap(VocabWord word) async {
    if (_correctId != null) return;
    if (word.id != _current.target.id) {
      // Warm retry: wobble the card and say the word again.
      setState(() {
        _wrongId = word.id;
        _wobbles++;
      });
      _play();
      return;
    }
    setState(() {
      _correctId = word.id;
      _wrongId = null;
    });
    await Future<void>.delayed(const Duration(milliseconds: 700));
    if (!mounted) return;
    if (_round < _rounds.length - 1) {
      setState(() {
        _round++;
        _correctId = null;
      });
      _play();
    } else {
      ref.read(analyticsProvider).log(AnalyticsEvents.gameDone, {
        'game': 'listen',
        'unitId': widget.unit.id,
      });
      widget.onDone();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const FenniMascot(size: 56, mood: FenniMood.happy),
              const SizedBox(width: AppSpacing.m),
              Flexible(
                child: Text(
                  'Tap what you hear!',
                  style: AppTypography.headline,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.l),
          BouncyCard(
            onTap: _play,
            color: widget.unit.accent.solid,
            borderColor: widget.unit.accent.solid,
            radius: AppRadius.pill,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.xxl,
              vertical: AppSpacing.l,
            ),
            child: const Icon(
              Icons.volume_up_rounded,
              color: AppColors.surface,
              size: AppSpacing.xxl,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (final option in _current.options) ...[
                  _OptionCard(
                    key: ValueKey('${_round}_${option.id}'),
                    option: option,
                    state: option.id == _correctId
                        ? _OptionState.correct
                        : option.id == _wrongId
                        ? _OptionState.wrong
                        : _OptionState.idle,
                    wobbleTick: _wobbles,
                    onTap: () => _tap(option),
                  ),
                  if (option != _current.options.last)
                    const SizedBox(height: AppSpacing.m),
                ],
              ],
            ),
          ),
          Text(
            'Round ${_round + 1} of ${_rounds.length}',
            style: AppTypography.caption,
          ),
        ],
      ),
    );
  }
}

enum _OptionState { idle, wrong, correct }

/// An emoji answer card; wobbles kindly when wrong, glows when right.
class _OptionCard extends StatelessWidget {
  const _OptionCard({
    super.key,
    required this.option,
    required this.state,
    required this.wobbleTick,
    required this.onTap,
  });

  final VocabWord option;
  final _OptionState state;
  final int wobbleTick;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final card = BouncyCard(
      onTap: onTap,
      color: switch (state) {
        _OptionState.correct => AppColors.successTint,
        _OptionState.wrong => AppColors.sandDeep,
        _OptionState.idle => AppColors.surface,
      },
      borderColor: state == _OptionState.correct ? AppColors.success : null,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xl,
        vertical: AppSpacing.l,
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSpacing.kidTapTarget),
        child: Row(
          children: [
            Text(option.emoji, style: AppTypography.emojiMedium),
            const SizedBox(width: AppSpacing.l),
            Expanded(child: Text(option.latin, style: AppTypography.title)),
            if (state == _OptionState.correct)
              const Icon(
                Icons.check_circle_rounded,
                color: AppColors.success,
                size: AppSpacing.xxl,
              ),
          ],
        ),
      ),
    );
    if (state == _OptionState.wrong) {
      return card
          .animate(key: ValueKey(wobbleTick))
          .shake(hz: 4, rotation: 0.02, duration: 400.ms);
    }
    return card;
  }
}
