import '../journal/journal.dart';
import '../models/models.dart';

/// Why a journal entry couldn't be reviewed.
enum JournalReviewError {
  /// The account used today's reviews.
  dailyLimit,

  /// Too short to review, or too long.
  length,

  /// Signed out, or the server refused the account.
  unauthorized,

  /// Offline, or the model failed or gave no review.
  unavailable,
}

class JournalReviewException implements Exception {
  final JournalReviewError error;
  const JournalReviewException(this.error);
  @override
  String toString() => 'JournalReviewException(${error.name})';
}

/// AI feedback on a journal entry: the Worker's `/v1/journal/review`.
abstract interface class JournalReviewer {
  /// Reviews [text], written in [language] by a learner at [level].
  /// Throws [JournalReviewException].
  Future<JournalReview> review({
    required String? idToken,
    required Language language,
    required String level,
    required String text,
  });
}
