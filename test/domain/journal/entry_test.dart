import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';
import 'package:hifive/domain/journal/journal.dart';

void main() {
  test('an entry and its review survive JSON', () {
    final at = DateTime.utc(2026, 11, 30, 12);
    final e = JournalEntry(
      language: 'en',
      day: '2026-11-30',
      text: "It's a nice day, isn't it?",
      updatedAt: at,
      reviewedText: "It's a nice day, isn't it?",
      review: JournalReview(
        grammar: 90,
        spelling: 100,
        naturalness: 85,
        at: at,
        issues: const [
          JournalIssue(
            kind: JournalIssueKind.naturalness,
            original: 'nice day',
            fix: 'lovely day',
            note: 'Tự nhiên hơn.',
          ),
        ],
        rewrite: "It's a lovely day, isn't it?",
        summary: 'Tốt lắm!',
      ),
    );
    final back = JournalEntry.fromJson(e.toJson());
    expect(back.toJson(), e.toJson());
    expect(back.id, 'en@2026-11-30');
    expect(back.words, 6);
    expect(back.edited, isFalse);
    expect(back.review!.overall, 92);
    expect(back.copyWith(text: 'Changed.').edited, isTrue);
  });

  test('an unknown mistake kind reads as grammar', () {
    expect(
      JournalIssue.fromJson({'kind': 'style', 'original': 'a', 'fix': 'b'})
          .kind,
      JournalIssueKind.grammar,
    );
  });

  test('the idea is the same all day and changes the next', () {
    expect(promptFor('en', '2026-11-30'), promptFor('en', '2026-11-30'));
    expect(promptFor('en', '2026-11-30'), isNot(promptFor('en', '2026-12-01')));
    expect(promptFor('xx', '2026-11-30'), isNotEmpty);
    // A Korean learner gets ideas in Korean.
    expect(hasHangul(promptFor('ko', '2026-11-30')), isTrue);
  });
}
