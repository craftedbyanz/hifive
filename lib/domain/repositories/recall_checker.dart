import '../models/models.dart';
import '../reading/reading.dart';

/// Why a recital wasn't checked.
enum RecallCheckError {
  /// The account used today's checks.
  dailyLimit,

  /// The summary is too short, or too long.
  length,

  /// Signed out, or the server refused the account.
  unauthorized,

  /// Offline, or the model failed or gave no verdict.
  unavailable,
}

class RecallCheckException implements Exception {
  final RecallCheckError error;
  const RecallCheckException(this.error);
  @override
  String toString() => 'RecallCheckException(${error.name})';
}

/// The AI's check of what a learner recalled of a text: the Worker's
/// `/v1/reading/recall`.
abstract interface class RecallChecker {
  /// Throws [RecallCheckException].
  Future<ReadingRecall> check({
    required String? idToken,
    required Language language,
    required String level,
    required String title,
    required String text,
    required List<String> questions,
    required String summary,
  });
}
