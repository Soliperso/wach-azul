import 'package:flutter/material.dart';

/// Design tokens — the ONLY place hex values are allowed (see CLAUDE.md).
/// Widgets must reference these, never raw colors.
abstract final class AppColors {
  // Warm neutral base
  static const Color sand = Color(0xFFF8F3EA);
  static const Color sandDeep = Color(0xFFEDE4D3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color outline = Color(0xFFE3D8C6);

  // Text
  static const Color ink = Color(0xFF241E16);
  static const Color inkSoft = Color(0xFF6F6152);
  static const Color inkFaint = Color(0xFF9A8C7A);

  // Brand
  static const Color terracotta = Color(0xFFC05B33);
  static const Color terracottaDark = Color(0xFF9E4826);
  static const Color teal = Color(0xFF1E6E64);
  static const Color amazighBlue = Color(0xFF2F5DA8);
  static const Color amazighYellow = Color(0xFFE9A821);

  // Feedback
  static const Color success = Color(0xFF3E7C4F);
  static const Color error = Color(0xFFB3402F);

  // Soft tint fills for stateful surfaces (selected/correct/wrong tiles).
  static const Color terracottaTint = Color(0xFFF9EAE2);
  static const Color successTint = Color(0xFFE9F2EB);
  static const Color errorTint = Color(0xFFF8E9E6);
  static const Color tealTint = Color(0xFFE4EFED);

  // Elevation — the only shadow color widgets may use.
  static const Color shadow = Color(0x1A241E16);

  // Score card (night palette — the shareable moment)
  static const Color nightIndigo = Color(0xFF241B4D);
  static const Color nightTeal = Color(0xFF0F3A34);
  static const Color nightDeep = Color(0xFF15102E);
  static const Color onNight = Color(0xFFFDF9F1);
  static const Color onNightSoft = Color(0xFFCBC3E3);
  static const Color onNightFaint = Color(0x33FDF9F1);
  static const Color onNightFill = Color(0x14FDF9F1);
}
