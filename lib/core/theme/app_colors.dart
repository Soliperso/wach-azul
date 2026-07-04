import 'package:flutter/material.dart';

/// Design tokens — the ONLY place hex values are allowed (see CLAUDE.md).
/// Widgets must reference these, never raw colors.
///
/// Kids-app palette (PRD §5): warm Algerian/Amazigh base (sand, terracotta,
/// amazighYellow) brightened with playful accents. Contrast rule: `ink` on
/// any tint/surface, `surface` on any solid brand color — both pass AA.
abstract final class AppColors {
  // Warm neutral base
  static const Color sand = Color(0xFFFDF6EB);
  static const Color sandDeep = Color(0xFFF3E8D5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color outline = Color(0xFFE8DCC8);

  // Text
  static const Color ink = Color(0xFF2B2117);
  static const Color inkSoft = Color(0xFF6F6152);
  static const Color inkFaint = Color(0xFF9A8C7A);

  // Brand — cultural core
  static const Color terracotta = Color(0xFFE0603A);
  static const Color terracottaDark = Color(0xFFB84A28);
  static const Color amazighYellow = Color(0xFFF2B02E);
  static const Color amazighYellowDark = Color(0xFFD3941A);

  // Playful accents — one per curriculum world, reused across games
  static const Color skyBlue = Color(0xFF3F8FD6);
  static const Color skyBlueDark = Color(0xFF2F72AE);
  static const Color grassGreen = Color(0xFF57A05A);
  static const Color grassGreenDark = Color(0xFF41824A);
  static const Color grape = Color(0xFF8A63C6);
  static const Color grapeDark = Color(0xFF6E4BA6);
  static const Color teal = Color(0xFF2B9187);
  static const Color tealDark = Color(0xFF1E6E64);

  // Feedback
  static const Color success = Color(0xFF3E8C52);
  static const Color error = Color(0xFFC7502F);

  // Soft tint fills for stateful surfaces (selected/correct/wrong tiles)
  // and pastel card backgrounds. All keep `ink` readable.
  static const Color terracottaTint = Color(0xFFFBE7DE);
  static const Color yellowTint = Color(0xFFFCEFD2);
  static const Color skyTint = Color(0xFFE2EFFA);
  static const Color grassTint = Color(0xFFE4F2E4);
  static const Color grapeTint = Color(0xFFEEE7F9);
  static const Color tealTint = Color(0xFFDFF0EE);
  static const Color successTint = Color(0xFFE4F2E7);
  static const Color errorTint = Color(0xFFFAE7DF);

  // Elevation — the only shadow color widgets may use.
  static const Color shadow = Color(0x1F2B2117);

  // Night palette — bedtime/celebration moments (kept from the prototype's
  // score card; now used for the celebration screen backdrop).
  static const Color nightIndigo = Color(0xFF241B4D);
  static const Color nightDeep = Color(0xFF15102E);
  static const Color onNight = Color(0xFFFDF9F1);
  static const Color onNightSoft = Color(0xFFCBC3E3);
  static const Color onNightFaint = Color(0x33FDF9F1);
  static const Color onNightFill = Color(0x14FDF9F1);
}
