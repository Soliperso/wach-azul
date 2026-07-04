import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/data/progress_store.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../curriculum/curriculum_provider.dart';
import '../../curriculum/models/curriculum.dart';
import '../widgets/select_chip.dart';

/// Daily-limit choices offered to parents (null = no limit).
const List<int?> _limitChoices = [null, 10, 15, 20];

/// The parent zone (PRD §3.1): progress at a glance, time limits, the
/// language track, and a reset — all behind the gate, all adult-styled.
class ParentZoneScreen extends ConsumerStatefulWidget {
  const ParentZoneScreen({super.key});

  @override
  ConsumerState<ParentZoneScreen> createState() => _ParentZoneScreenState();
}

class _ParentZoneScreenState extends ConsumerState<ParentZoneScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(analyticsProvider).log(AnalyticsEvents.parentZoneOpened);
  }

  Future<void> _confirmReset() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        title: const Text('Start over?', style: AppTypography.title),
        content: const Text(
          'This erases all progress and stickers. The profile and settings '
          'stay. This cannot be undone.',
          style: AppTypography.bodySoft,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Keep progress'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: TextButton.styleFrom(foregroundColor: AppColors.error),
            child: const Text('Erase'),
          ),
        ],
      ),
    );
    if (!mounted || !(confirmed ?? false)) return;
    await ref.read(progressStoreProvider.notifier).resetProgress();
  }

  @override
  Widget build(BuildContext context) {
    final progress = ref.watch(progressStoreProvider);
    final profile = progress.profile;
    if (profile == null) {
      // The router redirects to onboarding when no profile exists; this is
      // only a frame-gap guard.
      return const Scaffold(body: SizedBox.shrink());
    }
    final totalUnits = unitsForTrack(profile.track).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Parent zone'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          tooltip: 'Back to play',
          onPressed: () => context.go(AppRoutes.home),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: AppSpacing.contentMaxWidth,
            ),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.xl),
              children: [
                const _SectionHeader('PROGRESS'),
                _Panel(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(profile.nickname, style: AppTypography.title),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Ages ${profile.ageBand.label}'
                        ' · ${profile.track.label} track',
                        style: AppTypography.caption,
                      ),
                      const SizedBox(height: AppSpacing.l),
                      _StatRow(
                        label: 'Units completed',
                        value:
                            '${progress.completedUnitIds.length} of $totalUnits',
                      ),
                      _StatRow(
                        label: 'Words heard',
                        value: '${progress.wordsHeard}',
                      ),
                      _StatRow(
                        label: 'Words said out loud',
                        value: '${progress.wordsAttempted}',
                      ),
                      _StatRow(
                        label: 'Stickers earned',
                        value: '${progress.stickers.length}',
                        isLast: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const _SectionHeader('DAILY TIME LIMIT'),
                Wrap(
                  spacing: AppSpacing.s,
                  runSpacing: AppSpacing.s,
                  children: [
                    for (final minutes in _limitChoices)
                      SelectChip(
                        label: minutes == null ? 'None' : '$minutes min',
                        selected: progress.dailyLimitMinutes == minutes,
                        onTap: () => ref
                            .read(progressStoreProvider.notifier)
                            .setDailyLimit(minutes),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
                const _SectionHeader('LANGUAGE TRACK'),
                Wrap(
                  spacing: AppSpacing.s,
                  runSpacing: AppSpacing.s,
                  children: [
                    for (final track in LanguageTrack.values)
                      SelectChip(
                        label: track.label,
                        selected: profile.track == track,
                        onTap: () => ref
                            .read(progressStoreProvider.notifier)
                            .saveProfile(profile.copyWith(track: track)),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xxl),
                const _SectionHeader('START OVER'),
                OutlinedButton(
                  onPressed: _confirmReset,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.error,
                    side: const BorderSide(color: AppColors.error, width: 2),
                    minimumSize: const Size.fromHeight(AppSpacing.xxxl),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    textStyle: AppTypography.bodyStrong,
                  ),
                  child: const Text('Erase progress and stickers'),
                ),
                const SizedBox(height: AppSpacing.xxl),
                const Text(
                  'No accounts. No ads. Everything stays on this phone. '
                  'Voice recordings are deleted the moment they\'re checked.',
                  style: AppTypography.caption,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Small-caps section label with consistent spacing below.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.m),
      child: Text(text, style: AppTypography.label),
    );
  }
}

/// Quiet white panel for grouped read-only content.
class _Panel extends StatelessWidget {
  const _Panel({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.outline, width: 2),
      ),
      child: child,
    );
  }
}

/// One label/value stat line in the progress panel.
class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.label,
    required this.value,
    this.isLast = false,
  });

  final String label;
  final String value;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : AppSpacing.m),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(child: Text(label, style: AppTypography.bodySoft)),
          const SizedBox(width: AppSpacing.l),
          Text(value, style: AppTypography.bodyStrong),
        ],
      ),
    );
  }
}
