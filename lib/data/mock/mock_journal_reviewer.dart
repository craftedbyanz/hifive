import '../../domain/journal/journal.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/journal_reviewer.dart';

/// A stand-in for builds without the Worker, and for tests: it finds only a
/// lower-case "i" on its own and doubled spaces, and scores the rest well.
/// Real feedback needs the Worker's model.
class MockJournalReviewer implements JournalReviewer {
  final Duration latency;
  final DateTime Function() now;
  MockJournalReviewer({
    this.latency = const Duration(milliseconds: 900),
    DateTime Function()? now,
  }) : now = now ?? DateTime.now;

  @override
  Future<JournalReview> review({
    required String? idToken,
    required Language language,
    required String level,
    required String text,
  }) async {
    if (latency > Duration.zero) await Future<void>.delayed(latency);
    if (text.trim().length < 20) {
      throw const JournalReviewException(JournalReviewError.length);
    }
    final issues = [
      if (RegExp(r'(^|\s)i(\s|$)').hasMatch(text))
        const JournalIssue(
          kind: JournalIssueKind.spelling,
          original: 'i',
          fix: 'I',
          note: 'Đại từ "I" luôn viết hoa.',
        ),
      if (text.contains('  '))
        const JournalIssue(
          kind: JournalIssueKind.spelling,
          original: '  ',
          fix: ' ',
          note: 'Bỏ bớt dấu cách thừa.',
        ),
    ];
    return JournalReview(
      grammar: 85,
      spelling: issues.isEmpty ? 95 : 80,
      naturalness: 80,
      issues: issues,
      rewrite: text
          .replaceAll(RegExp(r' {2,}'), ' ')
          .replaceAllMapped(
            RegExp(r'(^|\s)i(?=\s|$)'),
            (m) => '${m.group(1)}I',
          ),
      summary: 'Bài viết tốt! Hãy tiếp tục viết mỗi ngày.',
      at: now(),
    );
  }
}
