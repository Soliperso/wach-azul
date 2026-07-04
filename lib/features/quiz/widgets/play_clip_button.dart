import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

/// Large tappable "play the clip" affordance for the listening round.
class PlayClipButton extends StatelessWidget {
  const PlayClipButton({
    super.key,
    required this.onTap,
    required this.isPlaying,
  });

  final VoidCallback onTap;
  final bool isPlaying;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.m),
            decoration: const BoxDecoration(
              color: AppColors.tealTint,
              shape: BoxShape.circle,
            ),
            child: Material(
              color: AppColors.teal,
              shape: const CircleBorder(),
              elevation: 4,
              shadowColor: AppColors.shadow,
              child: InkWell(
                onTap: onTap,
                customBorder: const CircleBorder(),
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: Icon(
                    isPlaying ? Icons.graphic_eq : Icons.play_arrow_rounded,
                    color: AppColors.surface,
                    size: 48,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Text(
            isPlaying ? 'Playing…' : 'Tap to replay',
            style: AppTypography.caption,
          ),
        ],
      ),
    );
  }
}
