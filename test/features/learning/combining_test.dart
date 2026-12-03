import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/combining/combining.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/features/learning/learning.dart';
import 'package:hifive/state/state.dart';

import '../../helpers.dart';

/// Answers what it is given, counting how often it was asked.
class _Checker implements SentenceChecker {
  final Object answer;
  var asked = 0;
  _Checker(this.answer);
  @override
  Future<CombineCheck> check({
    required String? idToken,
    required Language language,
    required String level,
    required CombineSet set,
    required String answer,
  }) async {
    asked++;
    final a = this.answer;
    if (a is CombineCheck) return a;
    throw a;
  }
}

void main() {
  setUpAll(loadAppFonts);

  Future<void> openSet(WidgetTester tester, AppState state, String id) async {
    await mount(
      tester,
      state,
      const CombiningScreen(),
      size: const Size(393, 2400),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(ValueKey('combine-set-$id')));
    await tester.pumpAndSettle();
  }

  Future<void> answer(WidgetTester tester, String text) async {
    await tester.enterText(find.byKey(const ValueKey('combine-text')), text);
    await tester.tap(find.byKey(const ValueKey('combine-check')));
    await tester.pumpAndSettle();
  }

  testWidgets('a model answer is right without asking the AI, and the best '
      'score is kept', (tester) async {
    final checker = _Checker(const CombineCheck.offline());
    final store = MemoryRecordStore();
    final state = fresh(sentenceChecker: checker, store: store);
    await openSet(tester, state, 'a2-because-1');
    expect(find.text('1. I stayed home.'), findsOneWidget);
    expect(find.text('Luyện: because'), findsOneWidget);
    await answer(tester, 'because it was raining, i stayed home');
    expect(checker.asked, 0);
    expect(find.text('Đúng rồi! 100%'), findsOneWidget);
    expect(find.byKey(const ValueKey('combine-retry')), findsNothing);
    expect(state.combined['a2-because-1']!.best, 100);
    final rows = await store.loadAll();
    expect(rows.where((r) => r.kind == 'combine').single.id, 'a2-because-1');
    expect(state.studyDays, contains('2026-11-01'));
  });

  testWidgets('another answer is checked by AI, with the corrected sentence '
      'and other ways', (tester) async {
    final checker = _Checker(
      const CombineCheck(
        score: 70,
        correct: false,
        note: 'Cần thì quá khứ.',
        better: 'Because it was raining, I stayed home.',
        alternatives: ['It was raining, so I stayed home.'],
      ),
    );
    final state = fresh(sentenceChecker: checker);
    await openSet(tester, state, 'a2-because-1');
    await answer(tester, 'Because it rain, I stayed home.');
    expect(checker.asked, 1);
    expect(find.text('Được 70%'), findsOneWidget);
    expect(find.text('Cần thì quá khứ.'), findsOneWidget);
    expect(find.byKey(const ValueKey('combine-better')), findsOneWidget);
    expect(find.text('• It was raining, so I stayed home.'), findsOneWidget);
    expect(state.combined['a2-because-1']!.best, 70);

    // Fixed: a model answer now, so best rises; then on to the next set.
    await tester.tap(find.byKey(const ValueKey('combine-retry')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('combine-text')),
      'I stayed home because it was raining.',
    );
    await tester.tap(find.byKey(const ValueKey('combine-check')));
    await tester.pumpAndSettle();
    expect(state.combined['a2-because-1']!.best, 100);
    await tester.tap(find.byKey(const ValueKey('combine-next')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('combine-text')), findsOneWidget);
    expect(find.text('Được 70%'), findsNothing);
  });

  testWidgets('offline or past the day\'s checks, the model answers show and '
      'nothing is scored', (tester) async {
    final offline = _Checker(
      const CombineCheckException(CombineCheckError.unavailable),
    );
    final state = fresh(sentenceChecker: offline);
    await openSet(tester, state, 'a1-so-1');
    await answer(tester, 'Being hungry, I ate a sandwich.');
    expect(find.textContaining('Chưa chấm bằng AI'), findsOneWidget);
    expect(find.text('• I was hungry, so I ate a sandwich.'), findsOneWidget);
    expect(state.combined, isEmpty);

    final limited = _Checker(
      const CombineCheckException(CombineCheckError.dailyLimit),
    );
    final other = fresh(sentenceChecker: limited);
    await openSet(tester, other, 'a1-so-1');
    await answer(tester, 'Being hungry, I ate a sandwich.');
    expect(find.textContaining('hết lượt'), findsOneWidget);
  });

  testWidgets('Viết offers Ghép câu', (tester) async {
    final state = fresh();
    await mount(
      tester,
      state,
      const TopicScreen(mode: StudyMode.writing),
      size: const Size(393, 1400),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('writing-combine')));
    await tester.pumpAndSettle();
    expect(find.byType(CombiningScreen), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('combine-level-B2')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('combine-set-a1-and-1')), findsNothing);
    expect(
      find.byKey(const ValueKey('combine-set-b2-whose-1')),
      findsOneWidget,
    );
  });
}
