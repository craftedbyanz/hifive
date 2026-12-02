import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/journal/journal.dart';

JournalReview review(
  int score, {
  List<JournalIssueKind> issues = const [],
  int? grammar,
}) => JournalReview(
  grammar: grammar ?? score,
  spelling: score,
  naturalness: score,
  at: DateTime.utc(2026, 12),
  issues: [
    for (final k in issues) JournalIssue(kind: k, original: 'a', fix: 'b'),
  ],
);

JournalEntry entry(String day, {JournalReview? review, String text = 'Hi.'}) =>
    JournalEntry(
      language: 'en',
      day: day,
      text: text,
      updatedAt: DateTime.utc(2026, 12),
      review: review,
      reviewedText: text,
    );

void main() {
  test('checking again keeps the earlier reviews, the first one always', () {
    var e = entry('2026-12-01', review: review(50));
    for (var i = 1; i <= 12; i++) {
      e = e.reviewed(review(50 + i), 'Try $i.');
    }
    expect(e.review!.overall, 62);
    expect(e.reviewedText, 'Try 12.');
    expect(e.earlier, hasLength(JournalEntry.keepEarlier));
    // The first review stays, then the latest ones before the current.
    expect(e.firstReview!.overall, 50);
    expect(e.earlier.last.review.overall, 61);
    expect(e.attempts.last.review.overall, 62);
    expect(e.attempts.last.text, 'Try 12.');
    final back = JournalEntry.fromJson(e.toJson());
    expect(back.toJson(), e.toJson());
    expect(back.earlier.first.text, 'Hi.');
  });

  test('progress is measured on each day\'s first review', () {
    final today = DateTime(2026, 12, 2, 9);
    final p = journalProgress([
      // Before the window, in the window before it.
      entry('2026-10-10', review: review(40)),
      entry('2026-11-20', review: review(60)).reviewed(review(95), 'Fixed.'),
      entry(
        '2026-12-01',
        review: review(
          80,
          grammar: 74,
          issues: [JournalIssueKind.grammar, JournalIssueKind.spelling],
        ),
      ),
      entry('2026-12-02'),
      entry('2026-12-03', review: review(10)),
    ], today: today);
    expect(p.points.map((x) => (x.day, x.score)), [
      ('2026-11-20', 60),
      ('2026-12-01', 78),
    ]);
    expect(p.average, 69);
    expect(p.previousAverage, 40);
    expect(p.change, 29);
    expect(p.grammar, 67);
    expect(p.grammarIssues, 1);
    expect(p.spellingIssues, 1);
    expect(p.naturalnessIssues, 0);
    expect(p.written, 3);
  });

  test('no reviews: no average and no change', () {
    final p = journalProgress([
      entry('2026-12-02'),
    ], today: DateTime(2026, 12, 2));
    expect(p.points, isEmpty);
    expect(p.average, isNull);
    expect(p.change, isNull);
    expect(p.written, 1);
  });
}
