import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/features/flashcards/flashcards.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('the word is said when its side comes up, not its meaning', (
    tester,
  ) async {
    final feedback = RecordingFeedback();
    final state = fresh(feedback: feedback);
    final deck = state.decks.firstWhere((d) => d.id == 'cooking');
    final words = deck.words.take(2).toList();
    await mount(tester, state, ReviewScreen(deck: deck, words: words));
    // A new card: its word.
    expect(feedback.spoken.map((s) => s.$1), [words[0].word]);

    final card = find.byKey(const ValueKey('review-card'));
    await tester.tap(card);
    await tester.pumpAndSettle();
    // The meaning side says nothing.
    expect(feedback.spoken, hasLength(1));
    await tester.tap(card);
    await tester.pumpAndSettle();
    expect(feedback.spoken.map((s) => s.$1), [words[0].word, words[0].word]);

    // Rated, the next card comes up and says its word.
    await tester.drag(card, const Offset(300, 0));
    await tester.pumpAndSettle();
    expect(feedback.spoken.last.$1, words[1].word);
  });

  testWidgets('with sounds off nothing is said on its own', (tester) async {
    final feedback = RecordingFeedback();
    final state = fresh(feedback: feedback)..sound = false;
    final deck = state.decks.firstWhere((d) => d.id == 'cooking');
    await mount(
      tester,
      state,
      ReviewScreen(deck: deck, words: deck.words.take(2).toList()),
    );
    await tester.tap(find.byKey(const ValueKey('review-card')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('review-card')));
    await tester.pumpAndSettle();
    expect(feedback.spoken, isEmpty);
  });
}
