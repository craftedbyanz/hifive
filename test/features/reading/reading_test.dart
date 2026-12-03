import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/dictation/dictation.dart';
import 'package:hifive/domain/dictation/recorded.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/reading/reading.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/features/flashcards/flashcards.dart';
import 'package:hifive/features/reading/reading.dart';
import 'package:hifive/state/state.dart';

import '../../helpers.dart';

const _story = RecordedLesson(
  id: 1,
  title: '1. First snowfall',
  section: 'Short stories',
  level: 'A1',
  ms: 60000,
  sentences: 6,
  audio: 'dictation/en/1.aaaaaaaaaaaa.m4a',
  bytes: 3,
  sha256: 'x',
);

class _Index implements RecordedIndex {
  @override
  int get version => 1;
  @override
  Future<List<RecordedCourse>> courses() async => const [
    RecordedCourse(
      id: 1,
      slug: 'english-conversations',
      title: 'English conversations',
      lessons: 100,
    ),
    RecordedCourse(
      id: 2,
      slug: 'short-stories',
      title: 'Short stories',
      lessons: 1,
    ),
  ];
  @override
  Future<List<RecordedLesson>> lessons(int course) async =>
      course == 2 ? const [_story] : const [];
  @override
  Future<RecordedLesson?> lesson(int id) async => id == 1 ? _story : null;
  @override
  Future<List<DictationSentence>> sentences(int lesson) async => const [
    DictationSentence('Today is November 26th.'),
    DictationSentence('It snowed all day today.'),
    DictationSentence('The snow is beautiful.'),
    DictationSentence('My mom does not like the snow.'),
    DictationSentence('She has to shovel the driveway.'),
    DictationSentence('My sister and I get to play.'),
  ];
  @override
  void close() {}
}

class _Store implements RecordedStore {
  @override
  Future<RecordedIndex?> open(String lang) async =>
      lang == 'en' ? _Index() : null;
  @override
  Future<void> install(DictionaryPackInfo pack, List<int> bytes) async {}
  @override
  Future<String?> audioFile(RecordedLesson lesson) async => null;
  @override
  Future<String> saveAudio(RecordedLesson lesson, List<int> bytes) async => '';
  @override
  Future<Set<String>> downloaded() async => {};
  @override
  Future<int> audioBytes() async => 0;
  @override
  Future<void> clearAudio() async {}
}

class _Packs implements RecordedPacks {
  @override
  Future<DictionaryPackInfo?> latest(String lang) async => null;
  @override
  Future<List<int>> download(DictionaryPackInfo pack) async => const [];
  @override
  Future<List<int>> audio(
    RecordedLesson lesson, {
    required String idToken,
    void Function(double)? progress,
  }) async => const [];
}

/// Answers what it is given and remembers what it was sent.
class _Checker implements RecallChecker {
  final Object answer;
  final sent = <(String, List<String>, String)>[];
  _Checker(this.answer);
  @override
  Future<ReadingRecall> check({
    required String? idToken,
    required Language language,
    required String level,
    required String title,
    required String text,
    required List<String> questions,
    required String summary,
  }) async {
    sent.add((text, questions, summary));
    final a = answer;
    if (a is ReadingRecall) return a;
    throw a;
  }
}

void main() {
  setUpAll(loadAppFonts);

  AppState state({
    required RecallChecker checker,
    MemoryRecordStore? store,
    DateTime Function()? now,
  }) => fresh(
    recordedStore: _Store(),
    recordedPacks: _Packs(),
    recallChecker: checker,
    store: store,
    now: now,
  );

  Future<void> next(WidgetTester tester) async {
    await tester.tap(find.byKey(const ValueKey('reading-next')));
    await tester.pumpAndSettle();
  }

  testWidgets('a story is surveyed, questioned, read with words looked up, '
      'recited, checked by AI and scheduled for review', (tester) async {
    final checker = _Checker(
      const ReadingRecall(
        coverage: 70,
        accuracy: 85,
        missed: ['The mother does not like the snow.'],
        mistakes: [RecallMistake('my dad shovels', 'The mom shovels.')],
        answers: ['The narrator and the sister.'],
        note: 'Nhớ khá tốt!',
      ),
    );
    final store = MemoryRecordStore();
    final s = state(checker: checker, store: store);
    await mount(tester, s, const ReadingScreen(), size: const Size(393, 1600));
    await tester.pumpAndSettle();
    // Only prose courses are offered.
    expect(
      find.byKey(const ValueKey('reading-course-english-conversations')),
      findsNothing,
    );
    await tester.tap(
      find.byKey(const ValueKey('reading-course-short-stories')),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('reading-text-1')));
    await tester.pumpAndSettle();

    // Survey: the opening lines only.
    expect(find.byKey(const ValueKey('reading-survey')), findsOneWidget);
    expect(
      find.text('Today is November 26th. It snowed all day today.'),
      findsOneWidget,
    );
    await next(tester);

    // Question: reading waits for one.
    final read = find.byKey(const ValueKey('reading-next'));
    await tester.tap(read);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('reading-question-0')), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('reading-question-0')),
      'Who likes the snow?',
    );
    await tester.pump();
    await next(tester);

    // Read: the whole text, the question in view, a word to look up.
    expect(find.byKey(const ValueKey('reading-text')), findsOneWidget);
    expect(find.text('• Who likes the snow?'), findsOneWidget);
    await tester.tapOnText(find.textRange.ofSubstring('beautiful'));
    await tester.pumpAndSettle();
    expect(find.byType(ScanLookupPanel), findsOneWidget);
    expect(
      tester.widget<ScanLookupPanel>(find.byType(ScanLookupPanel)).sentence,
      'The snow is beautiful.',
    );
    await next(tester);

    // Recite: the text is gone.
    expect(find.byKey(const ValueKey('reading-text')), findsNothing);
    await tester.enterText(
      find.byKey(const ValueKey('reading-summary')),
      'It snowed all day and my dad shovels the snow while we play.',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('reading-check')));
    await tester.pumpAndSettle();
    expect(checker.sent.single.$1, startsWith('Today is November 26th.'));
    expect(checker.sent.single.$2, ['Who likes the snow?']);
    expect(find.text('70%'), findsOneWidget);
    expect(find.text('• The mother does not like the snow.'), findsOneWidget);
    expect(find.text('The narrator and the sister.'), findsOneWidget);
    expect(find.byKey(const ValueKey('reading-due')), findsOneWidget);

    // Kept: one recital with its coverage, due tomorrow.
    final r = s.readingOf(1)!;
    expect(r.visits.single.coverage, 70);
    expect(r.dueOn, DateTime(2026, 11, 2));
    final rows = await store.loadAll();
    expect(rows.where((x) => x.kind == 'reading').single.id, 'en:1');
    expect(s.studyDays, contains('2026-11-01'));
  });

  testWidgets('a text due again is reviewed from memory; offline the text '
      'shows to compare', (tester) async {
    var clock = DateTime(2026, 11, 1, 9);
    final s = state(
      checker: _Checker(
        const RecallCheckException(RecallCheckError.unavailable),
      ),
      now: () => clock,
    );
    s.recited(_story, coverage: 60);
    expect(s.readingsDue, isEmpty);
    clock = DateTime(2026, 11, 2, 8);
    expect(s.readingsDue.single.lesson, 1);

    await mount(tester, s, const ReadingScreen(), size: const Size(393, 1600));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('reading-due-1')));
    await tester.pumpAndSettle();
    // Straight to recite.
    expect(find.byKey(const ValueKey('reading-summary')), findsOneWidget);
    expect(find.byKey(const ValueKey('reading-survey')), findsNothing);
    await tester.enterText(
      find.byKey(const ValueKey('reading-summary')),
      'Snow fell all day, and the children played outside.',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('reading-check')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('reading-offline')), findsOneWidget);
    expect(find.textContaining('My sister and I get to play.'), findsOneWidget);
    // Kept without a score; the next review is three days on.
    expect(s.readingOf(1)!.visits.length, 2);
    expect(s.readingOf(1)!.dueOn, DateTime(2026, 11, 5));
    expect(s.readingsDue, isEmpty);
  });

  testWidgets('a summary too short to check stays to be written on', (
    tester,
  ) async {
    final s = state(
      checker: _Checker(const RecallCheckException(RecallCheckError.length)),
    );
    await mount(
      tester,
      s,
      const ReadScreen(lesson: _story, review: true),
      size: const Size(393, 1400),
    );
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('reading-summary')),
      'Snow.',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('reading-check')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('reading-error')), findsOneWidget);
    expect(find.byKey(const ValueKey('reading-summary')), findsOneWidget);
    expect(s.readingOf(1), isNull);
  });
}
