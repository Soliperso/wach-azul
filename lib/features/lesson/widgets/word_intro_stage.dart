import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/audio/clip_player.dart';
import '../../../core/data/progress_store.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../../curriculum/models/curriculum.dart';

/// Stage 1 — meet the words: one big card per word, audio-first
/// (auto-plays on show, replays on tap). No reading required.
class WordIntroStage extends ConsumerStatefulWidget {
  const WordIntroStage({super.key, required this.unit, required this.onDone});

  final CurriculumUnit unit;
  final VoidCallback onDone;

  @override
  ConsumerState<WordIntroStage> createState() => _WordIntroStageState();
}

class _WordIntroStageState extends ConsumerState<WordIntroStage> {
  int _index = 0;

  VocabWord get _word => widget.unit.words[_index];

  @override
  void initState() {
    super.initState();
    // Post-frame: providers shouldn't be touched during initState build.
    WidgetsBinding.instance.addPostFrameCallback((_) => _play());
  }

  void _play() {
    ref.read(clipPlayerProvider).play(widget.unit.audioAsset(_word));
  }

  void _next() {
    if (_index < widget.unit.words.length - 1) {
      setState(() => _index++);
      _play();
      return;
    }
    ref
        .read(progressStoreProvider.notifier)
        .addWordsHeard(widget.unit.words.length);
    widget.onDone();
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _index == widget.unit.words.length - 1;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          Text(
            'Listen and repeat!',
            style: AppTypography.headline,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          Expanded(
            child: Center(
              child: BouncyCard(
                key: ValueKey(_word.id),
                onTap: _play,
                color: widget.unit.accent.tint,
                borderColor: widget.unit.accent.solid,
                radius: AppRadius.xl,
                padding: const EdgeInsets.all(AppSpacing.xxl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_word.emoji, style: AppTypography.emojiHero),
                    const SizedBox(height: AppSpacing.xl),
                    Text(
                      _word.latin,
                      style: AppTypography.word,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.s),
                    Text(
                      _word.english,
                      style: AppTypography.wordMeaning,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.l),
                    Icon(
                      Icons.volume_up_rounded,
                      color: widget.unit.accent.solid,
                      size: AppSpacing.xl,
                    ),
                  ],
                ),
              ).animate().fade(duration: 250.ms).scale(
                begin: const Offset(0.92, 0.92),
                curve: Curves.easeOut,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          _WordDots(count: widget.unit.words.length, index: _index),
          const SizedBox(height: AppSpacing.l),
          SizedBox(
            width: double.infinity,
            height: AppSpacing.kidTapTarget,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: widget.unit.accent.solid,
              ),
              onPressed: _next,
              child: Text(isLast ? 'Play a game!' : 'Next word'),
            ),
          ),
        ],
      ),
    );
  }
}

/// Progress dots under the word card.
class _WordDots extends StatelessWidget {
  const _WordDots({required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          Container(
            width: AppSpacing.m,
            height: AppSpacing.m,
            margin: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
            decoration: BoxDecoration(
              color: i <= index ? AppColors.ink : AppColors.sandDeep,
              shape: BoxShape.circle,
            ),
          ),
      ],
    );
  }
}
