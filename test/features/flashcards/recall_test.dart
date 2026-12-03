import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/vocab/vocab.dart';
import 'package:hifive/features/insights/insights.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('a due word is recalled from its meaning: a miss comes back '
      'once, a hint makes it Khó, and each answer is a review', (tester) async {
    var clock = DateTime(2026, 11, 20, 9);
    final state = fresh(now: () => clock);
    final [a, b, ...] = state.decks.first.words;
    state
      ..rate(a, 2)
      ..rate(b, 2);
    clock = [
      a.due!,
      b.due!,
    ].reduce((x, y) => x.isAfter(y) ? x : y).add(const Duration(minutes: 1));
    final before = state.reviewLog.length;
    await mount(tester, state, const MemoryScreen());
    await tester.tap(find.byKey(const ValueKey('memory-recall')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('recall-practice')), findsNothing);
    expect(find.text('1/2'), findsOneWidget);

    Future<String> shown() async {
      // The word asked is the one whose meaning shows.
      final meaning = tester
          .widget<Text>(find.byKey(const ValueKey('recall-meaning')))
          .data!;
      return [a, b].firstWhere((w) => recallPrompt(w) == meaning).word;
    }

    // First: wrong.
    final first = await shown();
    await tester.enterText(find.byKey(const ValueKey('recall-text')), 'zzz');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('recall-check')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('recall-verdict-wrong')), findsOneWidget);
    expect(find.text(first), findsOneWidget);
    expect(state.reviewLog.last.rating, 0);
    expect(state.reviewLog.last.skill, 'recall');
    await tester.tap(find.byKey(const ValueKey('recall-next')));
    await tester.pumpAndSettle();

    // Second: a hint, then right.
    final second = await shown();
    expect(second, isNot(first));
    await tester.tap(find.byKey(const ValueKey('recall-hint')));
    await tester.pump();
    expect(find.byKey(const ValueKey('recall-hint-text')), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('recall-text')),
      second.toUpperCase(),
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('recall-check')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('recall-verdict-right')), findsOneWidget);
    expect(state.reviewLog.last.rating, 1);
    await tester.tap(find.byKey(const ValueKey('recall-next')));
    await tester.pumpAndSettle();

    // The missed word again, given up.
    expect(await shown(), first);
    await tester.tap(find.byKey(const ValueKey('recall-give-up')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('recall-verdict-gaveUp')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('recall-next')));
    await tester.pumpAndSettle();
    expect(find.text('Nhớ đúng 1/2 từ'), findsOneWidget);
    expect(state.reviewLog.length, before + 2);
  });

  testWidgets('with nothing due it is practice that leaves schedules alone; '
      'with nothing learned it says so', (tester) async {
    final state = fresh();
    await mount(tester, state, const MemoryScreen());
    await tester.tap(find.byKey(const ValueKey('memory-recall')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('recall-empty')), findsOneWidget);
    tester.state<NavigatorState>(find.byType(Navigator).last).pop();
    await tester.pumpAndSettle();

    final word = state.decks.first.words.first;
    state.rate(word, 2);
    final due = word.due, before = state.reviewLog.length;
    await tester.tap(find.byKey(const ValueKey('memory-recall')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('recall-practice')), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('recall-text')),
      word.word,
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('recall-check')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('recall-verdict-right')), findsOneWidget);
    expect(state.reviewLog.length, before);
    expect(word.due, due);
  });
}
