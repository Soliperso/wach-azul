import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/audio/clip_player.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../../curriculum/models/curriculum.dart';

/// Stage 3 — memory match: 3 word pairs, 6 cards. Every flip speaks the
/// word, so even mismatches are listening practice.
class MatchGameStage extends ConsumerStatefulWidget {
  const MatchGameStage({super.key, required this.unit, required this.onDone});

  final CurriculumUnit unit;
  final VoidCallback onDone;

  @override
  ConsumerState<MatchGameStage> createState() => _MatchGameStageState();
}

class _MatchGameStageState extends ConsumerState<MatchGameStage> {
  static const int _pairCount = 3;

  late final List<VocabWord> _cards;
  final Set<int> _faceUp = {};
  final Set<int> _matched = {};
  int? _firstPick;
  bool _locked = false;

  @override
  void initState() {
    super.initState();
    final rng = Random();
    final picked = ([...widget.unit.words]..shuffle(rng)).take(_pairCount);
    _cards = [...picked, ...picked]..shuffle(rng);
  }

  Future<void> _flip(int index) async {
    if (_locked || _faceUp.contains(index) || _matched.contains(index)) {
      return;
    }
    setState(() => _faceUp.add(index));
    ref
        .read(clipPlayerProvider)
        .play(widget.unit.audioAsset(_cards[index]));

    if (_firstPick == null) {
      _firstPick = index;
      return;
    }

    final first = _firstPick!;
    _firstPick = null;
    if (_cards[first].id == _cards[index].id) {
      setState(() {
        _matched.addAll([first, index]);
        _faceUp.removeAll([first, index]);
      });
      if (_matched.length == _cards.length) {
        ref.read(analyticsProvider).log(AnalyticsEvents.gameDone, {
          'game': 'match',
          'unitId': widget.unit.id,
        });
        await Future<void>.delayed(const Duration(milliseconds: 800));
        if (mounted) widget.onDone();
      }
      return;
    }

    // Mismatch: let the kid see both, then flip back — no penalty.
    _locked = true;
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() {
      _faceUp.removeAll([first, index]);
      _locked = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        children: [
          Text(
            'Find the pairs!',
            style: AppTypography.headline,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.s),
          Text(
            'Every card says its word out loud',
            style: AppTypography.bodySoft,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.xl),
          Expanded(
            child: Center(
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: AppSpacing.m,
                crossAxisSpacing: AppSpacing.m,
                childAspectRatio: 1.25,
                children: [
                  for (var i = 0; i < _cards.length; i++)
                    _MatchCard(
                      word: _cards[i],
                      faceUp: _faceUp.contains(i) || _matched.contains(i),
                      matched: _matched.contains(i),
                      accent: widget.unit.accent,
                      onTap: () => _flip(i),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One card with a 3D perspective flip (Y-axis + vanishing point):
/// yaz-marked back, emoji front, success tint once matched.
class _MatchCard extends StatelessWidget {
  const _MatchCard({
    required this.word,
    required this.faceUp,
    required this.matched,
    required this.accent,
    required this.onTap,
  });

  final VocabWord word;
  final bool faceUp;
  final bool matched;
  final UnitAccent accent;
  final VoidCallback onTap;

  /// Perspective strength for the 3D flip (entry 3,2 of the matrix).
  static const double _perspective = 0.0012;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: faceUp ? 1.0 : 0.0),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
      builder: (context, t, _) {
        final showFront = t >= 0.5;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, _perspective)
            ..rotateY(t * pi),
          child: showFront
              // The front face renders mirrored mid-flip — flip it back.
              ? Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..rotateY(pi),
                  child: _face(front: true),
                )
              : _face(front: false),
        );
      },
    );
  }

  Widget _face({required bool front}) {
    return BouncyCard(
      onTap: onTap,
      color: front
          ? (matched ? AppColors.successTint : accent.tint)
          : AppColors.sandDeep,
      borderColor: matched && front ? AppColors.success : null,
      padding: EdgeInsets.zero,
      child: Center(
        child: front
            ? Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(word.emoji, style: AppTypography.emojiMedium),
                  const SizedBox(height: AppSpacing.xs),
                  Text(word.latin, style: AppTypography.bodyStrong),
                ],
              )
            : Text(
                'ⵣ',
                style: AppTypography.emojiMedium.copyWith(
                  color: AppColors.inkFaint,
                ),
              ),
      ),
    );
  }
}
