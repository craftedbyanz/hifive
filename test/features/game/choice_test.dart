import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/game/game.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/features/game/game.dart';

import '../../helpers.dart';

final words = [
  for (final (w, m) in [
    ('apple', 'quả táo'),
    ('river', 'dòng sông'),
    ('chair', 'cái ghế'),
    ('cloud', 'đám mây'),
    ('bread', 'bánh mì'),
    ('mirror', 'cái gương'),
  ])
    FlashWord(id: w, word: w, meaning: m, partOfSpeech: 'NOUN'),
];

/// The word the question on screen asks for.
String asked(WidgetTester tester) {
  final prompt = tester
      .widgetList<Text>(
        find.descendant(
          of: find.byKey(const ValueKey('choice-prompt')),
          matching: find.byType(Text),
        ),
      )
      .first
      .data!;
  return words.firstWhere((w) => choicePrompt(w) == prompt).word;
}

Finder option(String word) => find.ancestor(
  of: find.text(word),
  matching: find.byWidgetPredicate(
    (w) =>
        w.key is ValueKey &&
        '${(w.key! as ValueKey).value}'.startsWith('choice-option-'),
  ),
);

/// Past an answer to the next question (or the result).
Future<void> next(WidgetTester tester) async {
  await tester.pump(const Duration(seconds: 2));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('a right answer scores, a wrong one says what it means, and '
      'the round ends with its result', (tester) async {
    final state = fresh();
    await mount(
      tester,
      state,
      ChoiceScreen(words: words, title: 'Test', timed: false),
      size: const Size(393, 1100),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('choice-option-3')), findsOneWidget);

    await tester.tap(option(asked(tester)));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byIcon(CupertinoIcons.checkmark_circle_fill), findsOneWidget);
    await next(tester);
    // Quick and first: 10 + 5.
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('choice-score'))).data,
      '15',
    );

    // A wrong pick: red, with the meaning of the word chosen.
    final right = asked(tester);
    // Any answer on screen but the right one; it may be one of hifive's
    // own words.
    final wrong = [
      for (var i = 0; i < 4; i++)
        tester
            .widgetList<Text>(
              find.descendant(
                of: find.byKey(ValueKey('choice-option-$i')),
                matching: find.byType(Text),
              ),
            )
            .first
            .data!,
    ].firstWhere((w) => w != right);
    await tester.tap(option(wrong));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byKey(const ValueKey('choice-wrong-meaning')), findsOneWidget);
    await next(tester);

    // The rest, right.
    for (var i = 2; i < words.length; i++) {
      await tester.tap(option(asked(tester)));
      await next(tester);
    }
    expect(find.byKey(const ValueKey('choice-result')), findsOneWidget);
    expect(find.text('5/6 câu đúng'), findsOneWidget);
    expect(state.gameResults.last.game, 'choice');
    expect(state.choiceBest, state.gameResults.last.score);
    // FlowLetter's best stays its own.
    expect(state.bestScore, 0);

    // The missed word can be kept, then played again.
    await tester.tap(find.byKey(const ValueKey('choice-save-0')));
    await tester.pump();
    expect(state.deckWith(right)?.id, 'saved');
    expect(find.text('Đã lưu'), findsOneWidget);
  });

  testWidgets('time running out counts as missed', (tester) async {
    final state = fresh();
    await mount(
      tester,
      state,
      ChoiceScreen(words: words, title: 'Test'),
      size: const Size(393, 1100),
    );
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const ValueKey('choice-timer')), findsOneWidget);
    await tester.pump(const Duration(seconds: choiceSeconds));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Hết giờ!'), findsOneWidget);
    expect(find.byIcon(CupertinoIcons.checkmark_circle_fill), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('the game home opens the setup, and a deck starts a round', (
    tester,
  ) async {
    final state = fresh(includeExamples: true);
    await mount(
      tester,
      state,
      const GameHomeScreen(),
      size: const Size(393, 1400),
    );
    await tester.tap(find.byKey(const ValueKey('play-choice')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('game-setup-choice')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('choice-timed')));
    await tester.pump();
    final deck = state.decks.firstWhere((d) => d.words.length >= 4);
    await tester.tap(find.byKey(ValueKey('game-deck-${deck.id}')));
    await tester.pumpAndSettle();
    expect(find.byType(ChoiceScreen), findsOneWidget);
    expect(find.byKey(const ValueKey('choice-prompt')), findsOneWidget);
    expect(find.byKey(const ValueKey('choice-timer')), findsNothing);
  });

  testWidgets('too few words says so', (tester) async {
    await mount(
      tester,
      fresh(),
      ChoiceScreen(
        words: [
          for (final w in words.take(2))
            FlashWord(
              id: w.id,
              word: w.word,
              meaning: w.meaning,
              partOfSpeech: 'X',
            ),
        ],
        title: 'Test',
        timed: false,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('choice-not-enough')), findsOneWidget);
  });
}
