import '../models/models.dart';

/// Why a sentence wasn't translated.
enum TranslateError {
  /// The account used today's translations.
  dailyLimit,

  /// Signed out, or the server refused the account.
  unauthorized,

  /// Offline, or the model failed or gave nothing.
  unavailable,
}

class TranslateException implements Exception {
  final TranslateError error;
  const TranslateException(this.error);
  @override
  String toString() => 'TranslateException(${error.name})';
}

/// A sentence in the study language put into Vietnamese by AI: the
/// Worker's `/v1/translate`. The phone's own translation is tried first
/// ([AppState.translateSentence]).
abstract interface class SentenceTranslator {
  /// Throws [TranslateException].
  Future<String> translate({
    required String? idToken,
    required Language language,
    required String text,
  });
}
