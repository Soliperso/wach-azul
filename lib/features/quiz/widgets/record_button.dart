import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

/// Big mic affordance for the speaking round: tap to start, tap to stop.
class RecordButton extends StatelessWidget {
  const RecordButton({
    super.key,
    required this.isRecording,
    required this.onTap,
  });

  final bool isRecording;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.m),
            decoration: BoxDecoration(
              color: isRecording
                  ? AppColors.errorTint
                  : AppColors.terracottaTint,
              shape: BoxShape.circle,
            ),
            child: Material(
              color: isRecording ? AppColors.error : AppColors.terracotta,
              shape: const CircleBorder(),
              elevation: 4,
              shadowColor: AppColors.shadow,
              child: InkWell(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  onTap();
                },
                customBorder: const CircleBorder(),
                child: SizedBox(
                  width: 96,
                  height: 96,
                  child: Icon(
                    isRecording ? Icons.stop_rounded : Icons.mic_rounded,
                    color: AppColors.surface,
                    size: 44,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          Text(
            isRecording ? 'Recording… tap to stop' : 'Tap and say it out loud',
            style: AppTypography.caption,
          ),
        ],
      ),
    );
  }
}
