import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/data/backend_config.dart';
import 'core/data/progress_store.dart';

Future<void> main() async {
  final overrides = await bootstrap();
  runApp(ProviderScope(overrides: overrides, child: const WachAzulApp()));
}

/// Shared startup for main() and the integration test — the test pumps the
/// widget tree itself, so init must not live only inside main().
Future<List<Override>> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Keys come from --dart-define only; without them the app runs fully
  // offline (Supabase is reserved for later phases — PRD §6).
  if (BackendConfig.isConfigured) {
    await Supabase.initialize(
      url: BackendConfig.supabaseUrl,
      publishableKey: BackendConfig.supabasePublishableKey,
    );
  }

  final store = await ProgressStore.open(
    await getApplicationDocumentsDirectory(),
  );
  return [progressStoreProvider.overrideWith((ref) => store)];
}
