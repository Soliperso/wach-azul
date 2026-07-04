import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../curriculum/curriculum_provider.dart';
import '../widgets/celebration_stage.dart';
import '../widgets/listen_game_stage.dart';
import '../widgets/match_game_stage.dart';
import '../widgets/speak_stage.dart';
import '../widgets/word_intro_stage.dart';

/// The watch → play → speak loop stages of one unit (PRD §3.2).
enum LessonStage { words, listen, match, speak, celebrate }

/// One unit's lesson: meet the words, two games, voice play, celebration.
/// Flow state is a simple local stage machine; each stage widget owns its
/// own micro-state and calls [_advance] when finished.
class LessonScreen extends StatefulWidget {
  const LessonScreen({super.key, required this.unitId});

  final String unitId;

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  LessonStage _stage = LessonStage.words;

  void _advance() {
    setState(() {
      _stage = switch (_stage) {
        LessonStage.words => LessonStage.listen,
        LessonStage.listen => LessonStage.match,
        LessonStage.match => LessonStage.speak,
        LessonStage.speak || LessonStage.celebrate => LessonStage.celebrate,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    // Router redirects unknown ids to home; this is belt-and-braces.
    final unit = unitById(widget.unitId);
    if (unit == null) return const Scaffold(backgroundColor: AppColors.sand);

    if (_stage == LessonStage.celebrate) {
      return CelebrationStage(unit: unit);
    }

    final stageBody = switch (_stage) {
      LessonStage.words => WordIntroStage(
        key: const ValueKey('words'),
        unit: unit,
        onDone: _advance,
      ),
      LessonStage.listen => ListenGameStage(
        key: const ValueKey('listen'),
        unit: unit,
        onDone: _advance,
      ),
      LessonStage.match => MatchGameStage(
        key: const ValueKey('match'),
        unit: unit,
        onDone: _advance,
      ),
      LessonStage.speak => SpeakStage(
        key: const ValueKey('speak'),
        unit: unit,
        onDone: _advance,
      ),
      LessonStage.celebrate => const SizedBox.shrink(),
    };

    return Scaffold(
      backgroundColor: AppColors.sand,
      body: SafeArea(
        child: Column(
          children: [
            _LessonTopBar(
              stageIndex: _stage.index,
              accent: unit.accent.solid,
              onExit: () => context.go(AppRoutes.home),
            ),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: AppSpacing.contentMaxWidth,
                  ),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: stageBody,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Exit button + four stage segments (celebration excluded — it's the prize).
class _LessonTopBar extends StatelessWidget {
  const _LessonTopBar({
    required this.stageIndex,
    required this.accent,
    required this.onExit,
  });

  final int stageIndex;
  final Color accent;
  final VoidCallback onExit;

  @override
  Widget build(BuildContext context) {
    const stageCount = 4;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.s,
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onExit,
            icon: const Icon(Icons.close_rounded, color: AppColors.inkSoft),
            iconSize: AppSpacing.xl,
            tooltip: 'Back to the map',
          ),
          const SizedBox(width: AppSpacing.s),
          for (var i = 0; i < stageCount; i++) ...[
            Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: AppSpacing.s,
                decoration: BoxDecoration(
                  color: i <= stageIndex ? accent : AppColors.sandDeep,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
              ),
            ),
            if (i < stageCount - 1) const SizedBox(width: AppSpacing.s),
          ],
          const SizedBox(width: AppSpacing.l),
        ],
      ),
    );
  }
}
