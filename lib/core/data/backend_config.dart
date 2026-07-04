/// Backend wiring is compile-time only — no keys ever live in source
/// (see CLAUDE.md). Run with:
///
///   flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_PUBLISHABLE_KEY=...
///
/// Without both defines the app uses the local stub repository, so the
/// full quiz works offline / before the Supabase project exists.
abstract final class BackendConfig {
  static const String supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const String supabasePublishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  static bool get isConfigured =>
      supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
}
