import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/reading/reading.dart';

void main() {
  test('sentences go into paragraphs of five', () {
    final p = readingParagraphs([for (var i = 1; i <= 12; i++) 'S$i.']);
    expect(p, ['S1. S2. S3. S4. S5.', 'S6. S7. S8. S9. S10.', 'S11. S12.']);
    expect(readingMinutes(10), 1);
    expect(readingMinutes(451), 4);
  });

  test('reviews come 1, 3, 7, 14 and then every 30 days after a recital', () {
    var r = const ReadingRecord(language: 'en', lesson: 1, title: 'Snow');
    expect(r.dueOn, isNull);
    expect(r.dueBy(DateTime(2030)), isFalse);
    final days = <int>[];
    var at = DateTime(2026, 12, 3, 21, 30);
    for (var i = 0; i < 6; i++) {
      r = r.visited(ReadingVisit(at, 50 + i));
      final due = r.dueOn!;
      days.add(due.difference(DateTime(at.year, at.month, at.day)).inDays);
      at = due.add(const Duration(hours: 9));
    }
    expect(days, [1, 3, 7, 14, 30, 30]);
    // Due from the start of its day.
    final last = r.dueOn!;
    expect(r.dueBy(last), isTrue);
    expect(r.dueBy(last.subtract(const Duration(minutes: 1))), isFalse);
    expect(r.best, 55);
  });

  test('a record and a recall read back from JSON', () {
    final r = ReadingRecord(
      language: 'en',
      lesson: 7,
      title: 'Snow',
      level: 'A1',
      visits: [
        ReadingVisit(DateTime.utc(2026, 12, 3), 80),
        ReadingVisit(DateTime.utc(2026, 12, 4)),
      ],
    );
    final back = ReadingRecord.fromJson(r.toJson());
    expect(back.id, 'en:7');
    expect(back.visits.length, 2);
    expect(back.visits.last.coverage, isNull);
    expect(back.level, 'A1');
    final recall = ReadingRecall.fromJson({
      'coverage': 150,
      'accuracy': 70,
      'missed': ['a'],
      'mistakes': [
        {'said': 'dad', 'fix': 'mom'},
      ],
      'answers': ['x'],
      'note': 'ok',
    });
    expect(recall.coverage, 100);
    expect(recall.mistakes.single.fix, 'mom');
  });
}
