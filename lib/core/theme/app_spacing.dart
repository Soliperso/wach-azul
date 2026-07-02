/// Spacing, radius, and sizing tokens (see CLAUDE.md — tokens only).
abstract final class AppSpacing {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 12;
  static const double l = 16;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  /// Max content width so layouts stay neat on wide screens (iPad).
  static const double contentMaxWidth = 480;
}

abstract final class AppRadius {
  static const double sm = 10;
  static const double md = 16;
  static const double lg = 24;
  static const double pill = 999;
}
