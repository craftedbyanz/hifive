import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/journal/journal.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/domain/sync/sync.dart';
import 'package:hifive/state/state.dart';

var _now = DateTime(2026, 11, 30, 19);

/// Answers with a fixed review and counts calls; fails when told to.
class _Reviewer implements JournalReviewer {
  var calls = 0;
  JournalReviewError? fail;
  String? lastText;
  @override
  Future<JournalReview> review({
    required String? idToken,
    required Language language,
    required String level,
    required String text,
  }) async {
    calls++;
    lastText = text;
    if (fail case final e?) throw JournalReviewException(e);
    return JournalReview(
      grammar: 70,
      spelling: 90,
      naturalness: 80,
      at: _now,
      issues: const [
        JournalIssue(
          kind: JournalIssueKind.grammar,
          original: 'I go',
          fix: 'I went',
          note: 'Quá khứ.',
        ),
      ],
      rewrite: 'Today I went to school.',
    );
  }
}

void main() {
  late MemoryRecordStore store;
  late _Reviewer reviewer;
  AppState make() => createAppState(
    store: store,
    feedback: SilentFeedback(),
    journalReviewer: reviewer,
    now: () => _now,
  );

  setUp(() {
    _now = DateTime(2026, 11, 30, 19);
    store = MemoryRecordStore();
    reviewer = _Reviewer();
  });

  test(
    'an entry is one synced record a language and day, kept as typed',
    () async {
      final state = make();
      await state.load();
      state.saveJournal('Today I go to school.');
      state.saveJournal('Today I go to school with my friend.');
      await state.flush();
      final rows = store.records.entries.where(
        (e) => e.key.$1 == RecordKind.journal,
      );
      expect(rows.map((e) => e.key.$2), ['en@2026-11-30']);
      expect(RecordKind.local, isNot(contains(RecordKind.journal)));

      final again = make();
      await again.load();
      expect(again.journalFor()!.text, 'Today I go to school with my friend.');

      // Emptied before any review: the entry goes.
      again.saveJournal('  ');
      expect(again.journalFor(), isNull);
    },
  );

  test(
    'a review is kept with the text it was of; editing marks it out of date',
    () async {
      final state = make();
      await state.load();
      state.saveJournal('Today I go to school.');
      final review = await state.reviewJournal();
      expect(review.overall, 80);
      expect(reviewer.lastText, 'Today I go to school.');
      expect(state.journalFor()!.edited, isFalse);
      state.saveJournal('Today I went to school.');
      expect(state.journalFor()!.edited, isTrue);
      expect(state.journalFor()!.review!.issues.single.fix, 'I went');

      await state.flush();
      final again = make();
      await again.load();
      expect(again.journalFor()!.review!.rewrite, 'Today I went to school.');
      expect(again.journalFor()!.reviewedText, 'Today I go to school.');
    },
  );

  test('a failed review keeps the entry as it was', () async {
    final state = make();
    await state.load();
    state.saveJournal('Today I go to school.');
    reviewer.fail = JournalReviewError.dailyLimit;
    await expectLater(
      state.reviewJournal(),
      throwsA(
        isA<JournalReviewException>().having(
          (e) => e.error,
          'error',
          JournalReviewError.dailyLimit,
        ),
      ),
    );
    expect(state.journalFor()!.review, isNull);
    // Nothing written: nothing to review, and the server isn't asked.
    reviewer.fail = null;
    await expectLater(
      state.reviewJournal(day: '2026-11-29'),
      throwsA(isA<JournalReviewException>()),
    );
    expect(reviewer.calls, 1);
  });

  test(
    'the streak counts days written in a row, up to yesterday until today is',
    () async {
      final state = make();
      await state.load();
      for (final d in ['2026-11-26', '2026-11-28', '2026-11-29']) {
        state.saveJournal('Something about $d.', day: d);
      }
      expect(state.journalStreak, 2);
      state.saveJournal('Today too.');
      expect(state.journalStreak, 3);
      expect(state.journalEntries.map((e) => e.day), [
        '2026-11-30',
        '2026-11-29',
        '2026-11-28',
        '2026-11-26',
      ]);
    },
  );

  test(
    'reminders come at the chosen time for a week, not on days written',
    () async {
      final state = make();
      await state.load();
      expect(state.journalReminders, isEmpty);
      state.setJournalReminder(on: true, time: '21:30');
      // 19:00 now: today's still comes.
      expect(state.journalReminders.first, DateTime(2026, 11, 30, 21, 30));
      expect(state.journalReminders, hasLength(AppState.journalReminderDays));
      state.saveJournal('Written already.');
      expect(state.journalReminders.first, DateTime(2026, 12, 1, 21, 30));
      expect(state.journalReminders, hasLength(AppState.journalReminderDays));
    },
  );
}
