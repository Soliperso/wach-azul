import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// Round label + item progress shown at the top of each quiz screen.
class RoundHeader extends StatelessWidget {
  const RoundHeader({
    super.key,
    required this.roundLabel,
    required this.current,
    required this.total,
  });

  final String roundLabel;

  /// 1-based index of the current item.
  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.m,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: AppColors.sandDeep,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
              child: Text(roundLabel.toUpperCase(), style: AppTypography.label),
            ),
            Text('$current / $total', style: AppTypography.label),
          ],
        ),
        const SizedBox(height: AppSpacing.s),
        ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.pill),
          child: LinearProgressIndicator(
            value: current / total,
            minHeight: 6,
            backgroundColor: AppColors.sandDeep,
            valueColor: const AlwaysStoppedAnimation<Color>(
              AppColors.terracotta,
            ),
          ),
        ),
      ],
    );
  }
}
