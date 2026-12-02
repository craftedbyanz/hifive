import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/features/game/game.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('the deck picker leaves out decks without words', (tester) async {
    final state = fresh()
      ..addDeck(Deck(id: 'empty', title: 'Rỗng', description: '', words: []));
    await mount(tester, state, const GameHomeScreen());
    await tester.tap(find.byKey(const ValueKey('play-flowletter')));
    await tester.pumpAndSettle();
    expect(find.text(state.decks.first.title), findsOneWidget);
    expect(find.text('Rỗng'), findsNothing);
    expect(find.byKey(const ValueKey('game-no-decks')), findsNothing);
  });

  testWidgets('with no words anywhere the picker says there is no deck', (
    tester,
  ) async {
    final state = fresh();
    for (final d in [...state.decks]) {
      d.words.clear();
    }
    await mount(tester, state, const GameHomeScreen());
    await tester.tap(find.byKey(const ValueKey('play-flowletter')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('game-no-decks')), findsOneWidget);
  });

  testWidgets('due words come first in the picker and play as a game', (
    tester,
  ) async {
    final state = fresh();
    await mount(tester, state, const GameHomeScreen());
    await tester.tap(find.byKey(const ValueKey('play-flowletter')));
    await tester.pumpAndSettle();
    // Nothing learned is due yet.
    expect(find.byKey(const ValueKey('game-due')), findsNothing);
    await tester.tapAt(const Offset(200, 40));
    await tester.pumpAndSettle();

    final [a, b, ...] = state.decks.first.words;
    for (final w in [a, b]) {
      w
        ..status = 'review'
        ..due = state.now().subtract(const Duration(days: 1));
    }
    await tester.tap(find.byKey(const ValueKey('play-flowletter')));
    await tester.pumpAndSettle();
    expect(find.text('Từ cần ôn hôm nay'), findsOneWidget);
    expect(find.textContaining('2 từ'), findsWidgets);
    await tester.tap(find.byKey(const ValueKey('game-due')));
    await tester.pumpAndSettle();
    final game = tester.widget<GameScreen>(find.byType(GameScreen));
    expect(game.words.map((w) => w.word), unorderedEquals([a.word, b.word]));
  });

  testWidgets('FlowLetter leaves out words of one tile in its setup', (
    tester,
  ) async {
    final state = fresh()
      ..addDeck(
        Deck(
          id: 'one',
          title: 'Một âm tiết',
          description: '',
          words: [FlashWord(id: 'w', word: '물', meaning: 'nước')],
        ),
      );
    await mount(tester, state, const GameHomeScreen());
    await tester.tap(find.byKey(const ValueKey('play-flowletter')));
    await tester.pumpAndSettle();
    expect(find.text('Một âm tiết'), findsNothing);
  });

  testWidgets('a round with no word to spell says so instead of finishing', (
    tester,
  ) async {
    final state = fresh();
    await mount(
      tester,
      state,
      GameScreen(
        words: [FlashWord(id: 'w', word: '물', meaning: 'nước')],
        title: 'Hàn',
      ),
    );
    expect(find.byKey(const ValueKey('flow-no-words')), findsOneWidget);
    expect(find.text('Hoàn thành!'), findsNothing);
    expect(state.gamesPlayed, 0);
  });

  testWidgets('the results fit in landscape', (tester) async {
    final state = fresh();
    await mount(
      tester,
      state,
      GameScreen(
        words: [FlashWord(id: 'cat', word: 'Cat', meaning: 'Con mèo')],
        title: 'Animals',
      ),
      size: const Size(852, 393),
    );
    await tester.tap(find.text('Bỏ qua'));
    await tester.pumpAndSettle();
    expect(find.text('Hoàn thành!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('swiping back in a Chọn từ round asks first', (tester) async {
    final state = fresh(includeExamples: true);
    await mount(tester, state, const GameHomeScreen());
    await tester.tap(find.byKey(const ValueKey('play-choice')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('choice-timed')));
    await tester.pump();
    final deck = state.decks.firstWhere((d) => d.words.length >= 4);
    await tester.tap(find.byKey(ValueKey('game-deck-${deck.id}')));
    await tester.pumpAndSettle();
    expect(find.byType(ChoiceScreen), findsOneWidget);
    // Answer one question so there is a round to lose.
    await tester.tap(find.byKey(const ValueKey('choice-option-0')));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    final nav = tester.state<NavigatorState>(find.byType(Navigator).first);
    await nav.maybePop();
    await tester.pumpAndSettle();
    // Still in the round, asked whether to leave.
    expect(find.byType(ChoiceScreen), findsOneWidget);
    expect(find.text('Thoát ván chơi?'), findsOneWidget);
  });
}
