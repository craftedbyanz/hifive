import '../combining/combining.dart';
import '../models/models.dart';

/// Why a combined sentence wasn't checked.
enum CombineCheckError {
  /// The account used today's checks.
  dailyLimit,

  /// Signed out, or the server refused the account.
  unauthorized,

  /// Offline, or the model failed or gave no check.
  unavailable,
}

class CombineCheckException implements Exception {
  final CombineCheckError error;
  const CombineCheckException(this.error);
  @override
  String toString() => 'CombineCheckException(${error.name})';
}

/// The AI's check of a combined sentence: the Worker's
/// `/v1/combining/check`.
abstract interface class SentenceChecker {
  /// Throws [CombineCheckException].
  Future<CombineCheck> check({
    required String? idToken,
    required Language language,
    required String level,
    required CombineSet set,
    required String answer,
  });
}
