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
}
