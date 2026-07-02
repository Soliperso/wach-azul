import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'backend_config.dart';
import 'quiz_repository.dart';
import 'stub_quiz_repository.dart';
import 'supabase_quiz_repository.dart';

/// Single injection point for the backend. Swapping implementations
/// requires no widget changes.
final quizRepositoryProvider = Provider<QuizRepository>((ref) {
  if (BackendConfig.isConfigured) {
    return SupabaseQuizRepository(Supabase.instance.client);
  }
  return StubQuizRepository();
});
