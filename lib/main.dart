import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';
import 'core/data/backend_config.dart';

Future<void> main() async {
  await bootstrap();
  runApp(const ProviderScope(child: WachAzulApp()));
}

/// Shared startup for main() and the integration test — the test pumps the
/// widget tree itself, so backend init must not live only inside main().
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Keys come from --dart-define only; without them the app runs on the
  // local stub backend (see core/data/backend_config.dart).
  if (BackendConfig.isConfigured) {
    await Supabase.initialize(
      url: BackendConfig.supabaseUrl,
      publishableKey: BackendConfig.supabasePublishableKey,
    );
  }
}
