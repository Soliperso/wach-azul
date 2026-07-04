import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/data/progress_store.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/bouncy_card.dart';
import '../../../core/widgets/fenni_mascot.dart';
import '../../curriculum/curriculum_provider.dart';
import '../../curriculum/models/curriculum.dart';
import '../providers/session_ticker.dart';

/// Vertical rhythm of the journey map: each unit node owns one row.
const double _rowExtent = 172;

/// Width of a journey node card; the current node is drawn a bit larger.
const double _nodeWidth = 150;
const double _currentNodeScale = 1.08;

/// How far node centers swing left/right of the column center line,
/// as a fraction of the available width.
const double _nodeSwing = 0.20;

/// Fenni standing beside the current node.
const double _journeyFenniSize = 64;

/// Where a unit sits on the kid's path.
enum _NodeState { completed, current, locked }

/// The kid's home: a winding journey map of curriculum units
/// (PRD §3.2 — a leveled path, not a loose pile of games).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  void _openUnit(BuildContext context, WidgetRef ref, CurriculumUnit unit) {
    ref
        .read(analyticsProvider)
        .log(AnalyticsEvents.unitStarted, {'unitId': unit.id});
    context.go(AppRoutes.lesson(unit.id));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keep the play-minutes ticker alive while the map is on screen.
    ref.watch(sessionTickerProvider);
    final progress = ref.watch(progressStoreProvider);
    final profile = progress.profile;
    if (profile == null) {
      // Router redirects to onboarding; render nothing for the one frame.
      return const Scaffold(backgroundColor: AppColors.sand);
    }

    final units = unitsForTrack(profile.track);
    final currentIndex = units.indexWhere(
      (unit) => !progress.completedUnitIds.contains(unit.id),
    );

    return Scaffold(
      backgroundColor: AppColors.sand,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _HomeHeader(nickname: profile.nickname),
                Expanded(
                  child: _JourneyMap(
                    units: units,
                    completedUnitIds: progress.completedUnitIds,
                    currentIndex: currentIndex,
                    showBadges: profile.track == LanguageTrack.both,
                    onOpenUnit: (unit) => _openUnit(context, ref, unit),
                  ),
                ),
              ],
            ),
          ),
          if (progress.limitReached) const _RestOverlay(),
        ],
      ),
    );
  }
}

/// Greeting row: Fenni, "Azul, `<nickname>`!", sticker book and a discreet
/// parent-gate button.
class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.nickname});

  final String nickname;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.xl,
        AppSpacing.l,
        AppSpacing.xl,
        AppSpacing.s,
      ),
      child: Row(
        children: [
          const FenniMascot(size: AppSpacing.xxxl),
          const SizedBox(width: AppSpacing.m),
          Expanded(
            child: Text(
              'Azul, $nickname!',
              style: AppTypography.headline,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: AppSpacing.s),
          _RoundIconButton(
            icon: Icons.star_rounded,
            iconColor: AppColors.amazighYellowDark,
            color: AppColors.yellowTint,
            borderColor: AppColors.amazighYellowDark,
            semanticLabel: 'Sticker book',
            onTap: () => context.go(AppRoutes.stickerBook),
          ),
          const SizedBox(width: AppSpacing.s),
          _RoundIconButton(
            icon: Icons.lock_rounded,
            iconColor: AppColors.inkSoft,
            color: AppColors.sandDeep,
            borderColor: AppColors.outline,
            semanticLabel: 'Grown-ups',
            onTap: () => context.go(AppRoutes.parentGate),
          ),
        ],
      ),
    );
  }
}

/// Small round header button (sticker book / grown-ups).
class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    required this.iconColor,
    required this.color,
    required this.borderColor,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color color;
  final Color borderColor;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      button: true,
      child: BouncyCard(
        onTap: onTap,
        color: color,
        borderColor: borderColor,
        radius: AppRadius.pill,
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Icon(icon, color: iconColor, size: AppSpacing.xl),
      ),
    );
  }
}

/// The scrollable winding path: a dotted trail connecting unit nodes that
/// alternate left/right down the sand background.
class _JourneyMap extends StatelessWidget {
  const _JourneyMap({
    required this.units,
    required this.completedUnitIds,
    required this.currentIndex,
    required this.showBadges,
    required this.onOpenUnit,
  });

  final List<CurriculumUnit> units;
  final Set<String> completedUnitIds;
  final int currentIndex;
  final bool showBadges;
  final ValueChanged<CurriculumUnit> onOpenUnit;

  _NodeState _stateFor(int index, CurriculumUnit unit) {
    if (completedUnitIds.contains(unit.id)) return _NodeState.completed;
    if (index == currentIndex) return _NodeState.current;
    return _NodeState.locked;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.l,
        AppSpacing.l,
        AppSpacing.l,
        AppSpacing.xxxl,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints:
              const BoxConstraints(maxWidth: AppSpacing.contentMaxWidth),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final centers = [
                for (var i = 0; i < units.length; i++)
                  Offset(
                    width / 2 +
                        (i.isEven ? -1 : 1) * width * _nodeSwing,
                    i * _rowExtent + _rowExtent / 2,
                  ),
              ];
              return SizedBox(
                width: width,
                height: units.length * _rowExtent,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(
                      child: CustomPaint(painter: _JourneyPathPainter(centers)),
                    ),
                    for (var i = 0; i < units.length; i++) ...[
                      if (_stateFor(i, units[i]) == _NodeState.current)
                        // Fenni waits beside the node the kid plays next.
                        Positioned(
                          left: (width - centers[i].dx) - _journeyFenniSize / 2,
                          top: centers[i].dy - _journeyFenniSize / 2,
                          child: const FenniMascot(
                            size: _journeyFenniSize,
                            mood: FenniMood.cheering,
                          ),
                        ),
                      _positionedNode(i, centers[i]),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _positionedNode(int index, Offset center) {
    final unit = units[index];
    final state = _stateFor(index, unit);
    final nodeWidth = state == _NodeState.current
        ? _nodeWidth * _currentNodeScale
        : _nodeWidth;
    return Positioned(
      left: center.dx - nodeWidth / 2,
      top: center.dy - _rowExtent / 2,
      width: nodeWidth,
      height: _rowExtent,
      child: Center(
        child: _UnitNode(
          unit: unit,
          state: state,
          showBadge: showBadges,
          onTap: state == _NodeState.locked ? null : () => onOpenUnit(unit),
        ),
      ),
    );
  }
}

/// One stop on the journey.
class _UnitNode extends StatelessWidget {
  const _UnitNode({
    required this.unit,
    required this.state,
    required this.showBadge,
    required this.onTap,
  });

  final CurriculumUnit unit;
  final _NodeState state;
  final bool showBadge;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final locked = state == _NodeState.locked;

    Widget card = BouncyCard(
      onTap: onTap,
      enabled: !locked,
      color: locked ? AppColors.sandDeep : unit.accent.tint,
      borderColor: locked ? AppColors.outline : unit.accent.solid,
      radius: AppRadius.xl,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.l,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (locked)
            const SizedBox(
              height: AppSpacing.xxxl,
              child: Icon(
                Icons.lock_rounded,
                color: AppColors.inkFaint,
                size: AppSpacing.xxl,
              ),
            )
          else
            Text(unit.emoji, style: AppTypography.emojiLarge),
          const SizedBox(height: AppSpacing.s),
          Text(
            unit.title,
            style: locked
                ? AppTypography.title.copyWith(color: AppColors.inkFaint)
                : AppTypography.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          if (showBadge) ...[
            const SizedBox(height: AppSpacing.xs),
            _LanguageBadge(unit: unit, muted: locked),
          ],
        ],
      ),
    );

    if (state == _NodeState.completed) {
      // Sticker look: an accent check ring pinned to the corner.
      card = Stack(
        clipBehavior: Clip.none,
        children: [
          card,
          Positioned(
            top: -AppSpacing.s,
            right: -AppSpacing.s,
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.xs),
              decoration: BoxDecoration(
                color: unit.accent.solid,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.surface, width: 2),
              ),
              child: const Icon(
                Icons.check_rounded,
                color: AppColors.surface,
                size: AppSpacing.l,
              ),
            ),
          ),
        ],
      );
    }

    if (state == _NodeState.current) {
      // One-shot attention pop so the kid's eye lands on today's stop.
      card = card
          .animate()
          .scale(
            begin: const Offset(0.85, 0.85),
            end: const Offset(1, 1),
            duration: 400.ms,
            curve: Curves.easeOutBack,
          )
          .then(delay: 150.ms)
          .shake(hz: 3, rotation: 0.02, duration: 400.ms);
    }

    return card;
  }
}

/// 'DZ' / 'ⵣ' chip shown on the `both` track so siblings can tell the
/// languages apart at a glance.
class _LanguageBadge extends StatelessWidget {
  const _LanguageBadge({required this.unit, required this.muted});

  final CurriculumUnit unit;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.s,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: muted ? AppColors.inkFaint : unit.accent.solid,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        unit.language.badge,
        style: AppTypography.caption.copyWith(color: AppColors.surface),
      ),
    );
  }
}

/// Dotted trail through the node centers — soft S-curves, drawn as dots
/// so it reads as footsteps rather than a wire.
class _JourneyPathPainter extends CustomPainter {
  const _JourneyPathPainter(this.centers);

  final List<Offset> centers;

  @override
  void paint(Canvas canvas, Size size) {
    if (centers.length < 2) return;
    final path = Path()..moveTo(centers.first.dx, centers.first.dy);
    for (var i = 1; i < centers.length; i++) {
      final prev = centers[i - 1];
      final next = centers[i];
      final midY = (prev.dy + next.dy) / 2;
      path.cubicTo(prev.dx, midY, next.dx, midY, next.dx, next.dy);
    }

    final dot = Paint()..color = AppColors.outline;
    const gap = 18.0;
    for (final metric in path.computeMetrics()) {
      for (var d = 0.0; d < metric.length; d += gap) {
        final tangent = metric.getTangentForOffset(d);
        if (tangent != null) canvas.drawCircle(tangent.position, 3.5, dot);
      }
    }
  }

  @override
  bool shouldRepaint(_JourneyPathPainter oldDelegate) {
    if (oldDelegate.centers.length != centers.length) return true;
    for (var i = 0; i < centers.length; i++) {
      if (oldDelegate.centers[i] != centers[i]) return true;
    }
    return false;
  }
}

/// Gentle full-screen wind-down when the daily limit is reached
/// (PRD §3.1). Parents can lift the limit through the gate.
class _RestOverlay extends StatelessWidget {
  const _RestOverlay();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      // Opaque gesture layer so taps never reach the map underneath.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {},
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.nightIndigo, AppColors.nightDeep],
            ),
          ),
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const FenniMascot(mood: FenniMood.sleepy),
                    const SizedBox(height: AppSpacing.xl),
                    const Text(
                      'Time to rest! See you tomorrow 🌙',
                      style: AppTypography.celebrationTitle,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.m),
                    const Text(
                      'Fenni is off to sleep too.',
                      style: AppTypography.celebrationSoft,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: AppSpacing.xxl),
                    BouncyCard(
                      onTap: () => context.go(AppRoutes.parentGate),
                      color: AppColors.onNightFill,
                      borderColor: AppColors.onNightFaint,
                      radius: AppRadius.pill,
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xl,
                        vertical: AppSpacing.m,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.lock_rounded,
                            color: AppColors.onNightSoft,
                            size: AppSpacing.l,
                          ),
                          const SizedBox(width: AppSpacing.s),
                          Text(
                            'Grown-ups',
                            style: AppTypography.bodyStrong
                                .copyWith(color: AppColors.onNight),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
