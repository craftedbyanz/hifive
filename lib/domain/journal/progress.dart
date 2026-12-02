import 'entry.dart';

/// One reviewed day on the progress chart: its day (`yyyy-mm-dd`) and the
/// overall score of its first review.
typedef JournalPoint = ({String day, int score});

/// How a learner's journal is going over the last [days] days, measured on
/// each day's first review (`JournalEntry.firstReview`): what they wrote
/// before fixing anything.
class JournalProgress {
  final int days;

  /// Reviewed days in the window, oldest first.
  final List<JournalPoint> points;

  /// Average overall score in the window, and in the [days] before it;
  /// null when there were no reviews.
  final int? average, previousAverage;

  /// Average of each score in the window (0 without reviews).
  final int grammar, spelling, naturalness;

  /// Mistakes of each kind, all reviews of the window together.
  final int grammarIssues, spellingIssues, naturalnessIssues;

  /// Days written in the window, reviewed or not.
  final int written;

  const JournalProgress({
    required this.days,
    required this.points,
    required this.average,
    required this.previousAverage,
    required this.grammar,
    required this.spelling,
    required this.naturalness,
    required this.grammarIssues,
    required this.spellingIssues,
    required this.naturalnessIssues,
    required this.written,
  });

  /// The average's change from the window before, when both have reviews.
  int? get change => average == null || previousAverage == null
      ? null
      : average! - previousAverage!;
}

String _key(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

int? _mean(Iterable<int> values) {
  final list = values.toList();
  if (list.isEmpty) return null;
  return (list.reduce((a, b) => a + b) / list.length).round();
}

/// [entries]' progress over the [days] days up to [today] (local day).
JournalProgress journalProgress(
  Iterable<JournalEntry> entries, {
  required DateTime today,
  int days = 30,
}) {
  final day = DateTime(today.year, today.month, today.day, 12);
  final from = _key(day.subtract(Duration(days: days - 1)));
  final before = _key(day.subtract(Duration(days: days * 2 - 1)));
  final to = _key(day);
  final inWindow = [
    for (final e in entries)
      if (e.day.compareTo(from) >= 0 && e.day.compareTo(to) <= 0) e,
  ]..sort((a, b) => a.day.compareTo(b.day));
  final reviews = [
    for (final e in inWindow)
      if (e.firstReview case final r?) (e.day, r),
  ];
  final previous = [
    for (final e in entries)
      if (e.day.compareTo(before) >= 0 && e.day.compareTo(from) < 0)
        if (e.firstReview case final r?) r.overall,
  ];
  int count(JournalIssueKind kind) => reviews.fold(
    0,
    (n, r) => n + r.$2.issues.where((i) => i.kind == kind).length,
  );
  return JournalProgress(
    days: days,
    points: [for (final (d, r) in reviews) (day: d, score: r.overall)],
    average: _mean(reviews.map((r) => r.$2.overall)),
    previousAverage: _mean(previous),
    grammar: _mean(reviews.map((r) => r.$2.grammar)) ?? 0,
    spelling: _mean(reviews.map((r) => r.$2.spelling)) ?? 0,
    naturalness: _mean(reviews.map((r) => r.$2.naturalness)) ?? 0,
    grammarIssues: count(JournalIssueKind.grammar),
    spellingIssues: count(JournalIssueKind.spelling),
    naturalnessIssues: count(JournalIssueKind.naturalness),
    written: inWindow.where((e) => e.text.trim().isNotEmpty).length,
  );
}
