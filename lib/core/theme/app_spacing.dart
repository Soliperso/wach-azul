/// Spacing, radius, and sizing tokens (see CLAUDE.md — tokens only).
abstract final class AppSpacing {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  /// Max content width so layouts stay neat on wide screens.
  static const double contentMaxWidth = 480;

  /// Minimum hit target for kid-facing controls (PRD §5: oversized
  /// touch targets for small fingers).
  static const double kidTapTarget = 72;
}

abstract final class AppRadius {
  static const double sm = 12;
  static const double md = 18;
  static const double lg = 28;
  static const double xl = 36;
  static const double pill = 999;
}
