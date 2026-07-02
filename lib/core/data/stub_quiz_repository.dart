import 'package:flutter/foundation.dart';

import 'quiz_repository.dart';
import 'quiz_result_record.dart';

/// In-memory backend used until the Supabase project is provisioned.
/// Mirrors the real repository's latency and failure surface so the UI's
/// error handling is exercised the same way.
class StubQuizRepository implements QuizRepository {
  final List<QuizResultRecord> _results = [];
  final List<String> _waitlist = [];

  @override
  Future<void> ensureSession() async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
  }

  @override
  Future<void> saveQuizResult(QuizResultRecord record) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _results.add(record);
    debugPrint('[stub-backend] saved quiz result: ${record.toJson()}');
  }

  @override
  Future<void> saveWaitlistEntry({
    required String email,
    required String language,
    required String finalLevel,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    _waitlist.add(email);
    debugPrint('[stub-backend] waitlist: $email ($language, $finalLevel)');
  }
}
