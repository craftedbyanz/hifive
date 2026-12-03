import '../models/models.dart';
import '../speaking/speaking.dart';

/// Why a talk got no feedback.
enum SpeakingFeedbackError {
  /// The account used today's feedback.
  dailyLimit,

  /// Too little was said, or too much.
  length,

  /// Signed out, or the server refused the account.
  unauthorized,

  /// Offline, or the model failed or gave no feedback.
  unavailable,
}

class SpeakingFeedbackException implements Exception {
  final SpeakingFeedbackError error;
  const SpeakingFeedbackException(this.error);
  @override
  String toString() => 'SpeakingFeedbackException(${error.name})';
}

/// AI feedback on a 4-3-2 talk's transcripts: the Worker's
/// `/v1/speaking/feedback`. Only text is sent, never audio.
abstract interface class SpeakingCoach {
  /// Throws [SpeakingFeedbackException].
  Future<SpeakingFeedback> feedback({
    required String? idToken,
    required Language language,
    required String level,
    required String topic,
    required List<RoundStats> rounds,
  });
}
