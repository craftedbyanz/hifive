import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/features/flashcards/flashcards.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('a card says its word only when the speaker is tapped', (
    tester,
  ) async {
    final feedback = RecordingFeedback();
    final state = fresh(feedback: feedback);
    final deck = state.decks.firstWhere((d) => d.id == 'cooking');
    final words = deck.words.take(2).toList();
    await mount(tester, state, ReviewScreen(deck: deck, words: words));
    await tester.pumpAndSettle();
    // A new card, turned over and back: silent.
    final card = find.byKey(const ValueKey('review-card'));
    await tester.tap(card);
    await tester.pumpAndSettle();
    await tester.tap(card);
    await tester.pumpAndSettle();
    expect(feedback.spoken, isEmpty);

    // Turned to the meaning, the speaker says the word.
    await tester.tap(card);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Phát âm').last);
    await tester.pumpAndSettle();
    expect(feedback.spoken.map((s) => s.$1), [words[0].word]);

    // Rated, the next card comes up silent.
    await tester.drag(card, const Offset(300, 0));
    await tester.pumpAndSettle();
    expect(feedback.spoken, hasLength(1));
  });

  testWidgets('the meaning side is built once with its card, not again on '
      'every turn, and the word side never answers its speaker', (
    tester,
  ) async {
    final feedback = RecordingFeedback();
    final state = fresh(feedback: feedback);
    final deck = state.decks.firstWhere((d) => d.id == 'cooking');
    final word = deck.words.first;
    await mount(
      tester,
      state,
      ReviewScreen(deck: deck, words: deck.words.take(2).toList()),
    );
    await tester.pumpAndSettle();
    final examples = find.byKey(ValueKey('examples-${word.id}'));
    // Ready before the first turn, so nothing is built or read mid-turn.
    expect(examples, findsOneWidget);
    final first = tester.state(examples);
    final card = find.byKey(const ValueKey('review-card'));
    for (var i = 0; i < 4; i++) {
      await tester.tap(card);
      await tester.pumpAndSettle();
    }
    expect(identical(tester.state(examples), first), isTrue);

    // Word side up: a tap where the speaker sits on the back turns the card.
    final speaker = tester.getCenter(find.byTooltip('Phát âm').last);
    await tester.tapAt(speaker);
    await tester.pumpAndSettle();
    expect(feedback.spoken, isEmpty);
  });
}
