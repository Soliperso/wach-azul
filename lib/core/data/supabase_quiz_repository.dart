import 'package:supabase_flutter/supabase_flutter.dart';

import 'quiz_repository.dart';
import 'quiz_result_record.dart';

/// Real backend. Anonymous auth only — no accounts, no PII beyond the
/// optional waitlist email (see CLAUDE.md hard constraints).
class SupabaseQuizRepository implements QuizRepository {
  SupabaseQuizRepository(this._client);

  final SupabaseClient _client;

  @override
  Future<void> ensureSession() async {
    if (_client.auth.currentSession != null) return;
    try {
      await _client.auth.signInAnonymously();
    } on AuthException catch (e) {
      throw QuizRepositoryException('anonymous sign-in failed: ${e.message}');
    }
  }

  @override
  Future<void> saveQuizResult(QuizResultRecord record) async {
    await ensureSession();
    final uid = _client.auth.currentUser?.id;
    if (uid == null) {
      throw const QuizRepositoryException('no anonymous session');
    }
    try {
      await _client.from('quiz_results').insert({
        ...record.toJson(),
        'anon_user_id': uid,
      });
    } on PostgrestException catch (e) {
      throw QuizRepositoryException('quiz_results insert failed: ${e.message}');
    }
  }

  @override
  Future<void> saveWaitlistEntry({
    required String email,
    required String language,
    required String finalLevel,
  }) async {
    await ensureSession();
    try {
      await _client.from('waitlist').insert({
        'email': email,
        'language': language,
        'final_level': finalLevel,
      });
    } on PostgrestException catch (e) {
      throw QuizRepositoryException('waitlist insert failed: ${e.message}');
    }
  }
}
