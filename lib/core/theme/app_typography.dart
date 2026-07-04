import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Typography tokens — the ONLY place font sizes are defined (see CLAUDE.md).
///
/// Kids-app scale: chunky rounded feel from heavy weights and generous
/// line-height. Kid-facing text is big; small sizes are parent-facing only.
abstract final class AppTypography {
  /// Hero moments (celebration, "Azul!" welcome).
  static const TextStyle display = TextStyle(
    fontSize: 40,
    fontWeight: FontWeight.w800,
    height: 1.12,
    letterSpacing: -0.5,
    color: AppColors.ink,
  );

  /// Screen headlines ("Who is this?", unit titles).
  static const TextStyle headline = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    height: 1.2,
    letterSpacing: -0.3,
    color: AppColors.ink,
  );

  static const TextStyle title = TextStyle(
    fontSize: 21,
    fontWeight: FontWeight.w700,
    height: 1.25,
    color: AppColors.ink,
  );

  /// The word being learned, kid-facing ("Yemma").
  static const TextStyle word = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.3,
    color: AppColors.ink,
  );

  /// Meaning under the word ("Mom").
  static const TextStyle wordMeaning = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.inkSoft,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.ink,
  );

  static const TextStyle bodyStrong = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    height: 1.5,
    color: AppColors.ink,
  );

  static const TextStyle bodySoft = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    height: 1.5,
    color: AppColors.inkSoft,
  );

  /// Small-caps section labels (parent zone, round headers).
  static const TextStyle label = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w800,
    height: 1.3,
    letterSpacing: 1.4,
    color: AppColors.inkSoft,
  );

  static const TextStyle caption = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 1.35,
    color: AppColors.inkFaint,
  );

  // Emoji sizes — emoji are the v1 illustration system (PRD §5), so their
  // sizes are tokens too.
  static const TextStyle emojiHero = TextStyle(fontSize: 96, height: 1);
  static const TextStyle emojiLarge = TextStyle(fontSize: 64, height: 1);
  static const TextStyle emojiMedium = TextStyle(fontSize: 44, height: 1);
  static const TextStyle emojiSmall = TextStyle(fontSize: 28, height: 1);

  // Celebration screen (night backdrop).
  static const TextStyle celebrationTitle = TextStyle(
    fontSize: 34,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.5,
    color: AppColors.onNight,
  );

  static const TextStyle celebrationSoft = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.onNightSoft,
  );

  /// Big friendly digits (parental gate keypad, counters).
  static const TextStyle digits = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.w800,
    height: 1.0,
    fontFeatures: [FontFeature.tabularFigures()],
    color: AppColors.ink,
  );
}
