import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/analytics/analytics.dart';
import '../../../core/routing/app_router.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../core/widgets/option_tile.dart';
import '../../../core/widgets/quiz_scaffold.dart';
import '../models/self_rating.dart';
import '../providers/quiz_controller.dart';

class SelfIdScreen extends ConsumerWidget {
  const SelfIdScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(quizControllerProvider);
    final languageLabel = session.language?.label ?? '';

    return QuizScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.xxl),
          Text('Before we start —', style: AppTypography.headline),
          const SizedBox(height: AppSpacing.s),
          Text(
            'how would you rate your $languageLabel, honestly?',
            style: AppTypography.bodySoft,
          ),
          const SizedBox(height: AppSpacing.xl),
          for (final rating in SelfRating.values) ...[
            OptionTile(
              label: rating.label,
              detail: rating.detail,
              state: session.selfRating == rating
                  ? OptionTileState.selected
                  : OptionTileState.idle,
              onTap: () => ref
                  .read(quizControllerProvider.notifier)
                  .pickSelfRating(rating),
            ),
            const SizedBox(height: AppSpacing.m),
          ],
        ],
      ),
      bottomAction: ElevatedButton(
        onPressed: session.selfRating == null
            ? null
            : () {
                ref.read(analyticsProvider).log(AnalyticsEvents.selfIdPicked, {
                  'rating': session.selfRating!.dbValue,
                });
                context.go(AppRoutes.comprehension);
              },
        child: const Text('Continue'),
      ),
    );
  }
}
