import 'quiz_result_record.dart';

/// Backend boundary. Implementations: [StubQuizRepository] (default,
/// offline) and [SupabaseQuizRepository] (when BackendConfig is set).
///
/// Every call can throw [QuizRepositoryException] — callers must handle
/// failure (offline on the train is a real case, per CLAUDE.md).
abstract interface class QuizRepository {
  /// Establish an anonymous session if the backend needs one.
  Future<void> ensureSession();

  /// Persist a completed quiz (one row in `quiz_results`).
  Future<void> saveQuizResult(QuizResultRecord record);

  /// Add an email to the waitlist (INSERT-only from the client).
  Future<void> saveWaitlistEntry({
    required String email,
    required String language,
    required String finalLevel,
  });
}

class QuizRepositoryException implements Exception {
  const QuizRepositoryException(this.message);
  final String message;

  @override
  String toString() => 'QuizRepositoryException: $message';
}
