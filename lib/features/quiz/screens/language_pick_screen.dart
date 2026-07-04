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
import '../models/quiz_language.dart';
import '../providers/quiz_controller.dart';

class LanguagePickScreen extends ConsumerWidget {
  const LanguagePickScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final picked = ref.watch(quizControllerProvider.select((s) => s.language));

    return QuizScaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppSpacing.xxl),
          Text.rich(
            TextSpan(
              children: [
                const TextSpan(text: 'Wach rak? '),
                TextSpan(
                  text: 'Azul!',
                  style: AppTypography.display.copyWith(
                    color: AppColors.terracotta,
                  ),
                ),
              ],
            ),
            style: AppTypography.display,
          ),
          const SizedBox(height: AppSpacing.m),
          Text(
            'How well do you really speak your mother tongue?\n'
            '3 minutes. Be honest.',
            style: AppTypography.bodySoft,
          ),
          const SizedBox(height: AppSpacing.xxl),
          Text('PICK YOUR LANGUAGE', style: AppTypography.label),
          const SizedBox(height: AppSpacing.m),
          for (final language in QuizLanguage.values) ...[
            OptionTile(
              label: language.label,
              leading: _LanguageBadge(language: language),
              state: picked == language
                  ? OptionTileState.selected
                  : OptionTileState.idle,
              onTap: () => ref
                  .read(quizControllerProvider.notifier)
                  .pickLanguage(language),
            ),
            const SizedBox(height: AppSpacing.m),
          ],
        ],
      ),
      bottomAction: ElevatedButton(
        onPressed: picked == null
            ? null
            : () {
                ref.read(analyticsProvider)
                  ..log(AnalyticsEvents.quizStarted)
                  ..log(AnalyticsEvents.languagePicked, {
                    'language': picked.dbValue,
                  });
                context.go(AppRoutes.selfId);
              },
        child: const Text('Start the quiz'),
      ),
    );
  }
}

/// Fixed-size glyph chip so the three tiles align regardless of badge width.
class _LanguageBadge extends StatelessWidget {
  const _LanguageBadge({required this.language});

  final QuizLanguage language;

  @override
  Widget build(BuildContext context) {
    final (Color fill, Color glyph) = switch (language) {
      QuizLanguage.darja => (AppColors.terracottaTint, AppColors.terracotta),
      QuizLanguage.kabyle => (AppColors.tealTint, AppColors.amazighBlue),
      QuizLanguage.both => (AppColors.sandDeep, AppColors.teal),
    };

    return Container(
      width: 48,
      height: 48,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s),
        child: FittedBox(
          child: Text(
            language.badge,
            style: AppTypography.title.copyWith(color: glyph, letterSpacing: 0),
          ),
        ),
      ),
    );
  }
}
