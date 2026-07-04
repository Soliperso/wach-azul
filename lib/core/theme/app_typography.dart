import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Typography tokens — the ONLY place font sizes are defined (see CLAUDE.md).
abstract final class AppTypography {
  static const TextStyle display = TextStyle(
    fontSize: 38,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.5,
    color: AppColors.ink,
  );

  static const TextStyle headline = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.3,
    color: AppColors.ink,
  );

  static const TextStyle title = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: 1.25,
    color: AppColors.ink,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.ink,
  );

  static const TextStyle bodyStrong = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.5,
    color: AppColors.ink,
  );

  static const TextStyle bodySoft = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.inkSoft,
  );

  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    height: 1.3,
    letterSpacing: 1.2,
    color: AppColors.inkSoft,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 1.35,
    color: AppColors.inkFaint,
  );

  // Score-card styles (the 9:16 share moment gets its own scale).
  static const TextStyle cardEmoji = TextStyle(fontSize: 64, height: 1);

  static const TextStyle cardLevel = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.5,
    color: AppColors.onNight,
  );

  static const TextStyle cardScore = TextStyle(
    fontSize: 56,
    fontWeight: FontWeight.w800,
    height: 1.0,
    color: AppColors.amazighYellow,
  );

  /// Oversized decorative glyph (the yaz watermark on the score card).
  static const TextStyle cardWatermark = TextStyle(
    fontSize: 220,
    fontWeight: FontWeight.w800,
    height: 1.0,
    color: AppColors.onNightFill,
  );

  static const TextStyle timer = TextStyle(
    fontSize: 44,
    fontWeight: FontWeight.w800,
    height: 1.0,
    fontFeatures: [FontFeature.tabularFigures()],
    color: AppColors.ink,
  );
}
