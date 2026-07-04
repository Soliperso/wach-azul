import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/audio/attempt_recorder.dart';
import '../../../core/audio/clip_player.dart';
import '../../../core/data/progress_store.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../../../core/widgets/fenni_mascot.dart';
import '../../curriculum/models/curriculum.dart';

/// Stage 4 — say it with Fenni: 3 words, attempt-vs-skip only. Any try is
/// a win; the recording is deleted the moment it stops (PRD §3.4/§7).
/// If the mic permission is missing, the stage skips itself — a child is
/// never blocked on a permission dialog.
class SpeakStage extends ConsumerStatefulWidget {
  const SpeakStage({super.key, required this.unit, required this.onDone});

  final CurriculumUnit unit;
  final VoidCallback onDone;

  @override
  ConsumerState<SpeakStage> createState() => _SpeakStageState();
}

class _SpeakStageState extends ConsumerState<SpeakStage> {
  static const int _wordCount = 3;

  late final List<VocabWord> _words;
  int _index = 0;
  bool _recording = false;
  bool _cheering = false;

  @override
  void initState() {
    super.initState();
    _words = ([...widget.unit.words]..shuffle(Random())).take(_wordCount)
        .toList();
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkMicAndPlay());
  }

  Future<void> _checkMicAndPlay() async {
    final allowed = await _tryHasPermission();
    if (!mounted) return;
    if (!allowed) {
      widget.onDone();
      return;
    }
    _play();
  }

  Future<bool> _tryHasPermission() async {
    try {
      return await ref.read(attemptRecorderProvider).hasPermission;
    } on Exception {
      return false;
    }
  }

  VocabWord get _word => _words[_index];

  void _play() {
    ref.read(clipPlayerProvider).play(widget.unit.audioAsset(_word));
  }

  Future<void> _toggleRecord() async {
    final recorder = ref.read(attemptRecorderProvider);
    if (!_recording) {
      try {
        await recorder.start();
        if (mounted) setState(() => _recording = true);
      } on Exception {
        // Recorder unavailable: don't block the child, move on.
        _next();
      }
      return;
    }
    final attempted = await recorder.stopAndDiscard();
    if (!mounted) return;
    setState(() => _recording = false);
    if (attempted) {
      await ref.read(progressStoreProvider.notifier).addWordAttempt();
      ref.read(analyticsProvider).log(AnalyticsEvents.wordAttempted, {
        'wordId': _word.id,
        'unitId': widget.unit.id,
      });
      if (!mounted) return;
      setState(() => _cheering = true);
      await Future<void>.delayed(const Duration(milliseconds: 1100));
      if (!mounted) return;
      _next();
    }
  }

  Future<void> _skip() async {
    if (_recording) {
      await ref.read(attemptRecorderProvider).cancel();
      if (mounted) setState(() => _recording = false);
    }
    _next();
  }

  void _next() {
    if (_index < _words.length - 1) {
      setState(() {
        _index++;
        _cheering = false;
      });
      _play();
    } else {
      widget.onDone();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          Text(
            _cheering ? 'Yay! You said it!' : 'Your turn — say it out loud!',
            style: AppTypography.headline,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          FenniMascot(
            size: 110,
            mood: _cheering
                ? FenniMood.cheering
                : _recording
                ? FenniMood.listening
                : FenniMood.happy,
          ).animate(key: ValueKey(_cheering)).scale(
            begin: const Offset(0.9, 0.9),
            duration: 250.ms,
            curve: Curves.easeOut,
          ),
          const SizedBox(height: AppSpacing.xl),
          Expanded(
            child: Center(
              child: BouncyCard(
                key: ValueKey(_word.id),
                onTap: _play,
                color: widget.unit.accent.tint,
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_word.emoji, style: AppTypography.emojiLarge),
                    const SizedBox(height: AppSpacing.m),
                    Text(_word.latin, style: AppTypography.word),
                    const SizedBox(height: AppSpacing.s),
                    Icon(
                      Icons.volume_up_rounded,
                      color: widget.unit.accent.solid,
                      size: AppSpacing.xl,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.l),
          BouncyCard(
            onTap: _toggleRecord,
            color: _recording ? AppColors.errorTint : AppColors.terracotta,
            borderColor: _recording ? AppColors.error : null,
            radius: AppRadius.pill,
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Icon(
              _recording ? Icons.stop_rounded : Icons.mic_rounded,
              color: _recording ? AppColors.error : AppColors.surface,
              size: AppSpacing.xxl,
            ),
          ),
          const SizedBox(height: AppSpacing.s),
          Text(
            _recording ? 'Tap to finish' : 'Tap and say it',
            style: AppTypography.caption,
          ),
          TextButton(onPressed: _skip, child: const Text('Skip this one')),
        ],
      ),
    );
  }
}
