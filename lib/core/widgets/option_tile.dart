import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

enum OptionTileState { idle, selected, correct, wrong }

/// Tappable answer card used across quiz rounds. Purely presentational —
/// selection logic stays in providers/screens.
class OptionTile extends StatelessWidget {
  const OptionTile({
    super.key,
    required this.label,
    required this.onTap,
    this.detail,
    this.state = OptionTileState.idle,
    this.leading,
  });

  final String label;
  final String? detail;
  final VoidCallback? onTap;
  final OptionTileState state;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final (Color border, Color fill, double borderWidth) = switch (state) {
      OptionTileState.idle => (AppColors.outline, AppColors.surface, 1),
      OptionTileState.selected => (
        AppColors.terracotta,
        AppColors.terracottaTint,
        2,
      ),
      OptionTileState.correct => (AppColors.success, AppColors.successTint, 2),
      OptionTileState.wrong => (AppColors.error, AppColors.errorTint, 2),
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.md),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 10,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: fill,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: InkWell(
          onTap: onTap == null
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  onTap!();
                },
          borderRadius: BorderRadius.circular(AppRadius.md),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.l,
              vertical: AppSpacing.l,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.md),
              border: Border.all(color: border, width: borderWidth),
            ),
            child: Row(
              children: [
                if (leading != null) ...[
                  leading!,
                  const SizedBox(width: AppSpacing.m),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: AppTypography.bodyStrong),
                      if (detail != null) ...[
                        const SizedBox(height: AppSpacing.xs),
                        Text(detail!, style: AppTypography.caption),
                      ],
                    ],
                  ),
                ),
                if (state == OptionTileState.selected)
                  const Icon(
                    Icons.radio_button_checked,
                    color: AppColors.terracotta,
                  ),
                if (state == OptionTileState.correct)
                  const Icon(Icons.check_circle, color: AppColors.success),
                if (state == OptionTileState.wrong)
                  const Icon(Icons.cancel, color: AppColors.error),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
