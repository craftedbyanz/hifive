import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/domain/vocab/vocab.dart';
import 'package:hifive/features/flashcards/flashcards.dart';
import 'package:hifive/state/state.dart';
import 'package:hifive/widgets/common.dart';

import '../../helpers.dart';

const _tall = Size(393, 1400);

void main() {
  setUpAll(loadAppFonts);
  wideSearch();

  Future<(AppState, Deck)> open(WidgetTester tester, {int words = 3}) async {
    final state = fresh();
    final deck = state.decks.firstWhere((d) => d.id == 'cooking');
    await mount(
      tester,
      state,
      ReviewScreen(deck: deck, words: deck.words.take(words).toList()),
    );
    return (state, deck);
  }

  Future<void> swipe(WidgetTester tester, Offset by) async {
    await tester.drag(find.byKey(const ValueKey('review-card')), by);
    await tester.pumpAndSettle();
  }

  group('session', () {
    testWidgets('each answer is timed; one tapped through waters nothing', (
      tester,
    ) async {
      // After the garden's second rules began (16 November 2026).
      final state = createAppState(
        store: MemoryRecordStore(),
        feedback: SilentFeedback(),
        now: () => DateTime(2026, 11, 18, 9),
      );
      final deck = state.decks.firstWhere((d) => d.id == 'cooking');
      await mount(
        tester,
        state,
        ReviewScreen(deck: deck, words: deck.words.take(2).toList()),
      );
      await tester.tap(find.byKey(const ValueKey('rate-2')));
      await tester.pumpAndSettle();
      expect(state.reviewLog.single.ms, lessThan(1500));
      expect(state.studyCredits, isEmpty);
      // The next card is thought about before answering.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 1600)),
      );
      await tester.tap(find.byKey(const ValueKey('rate-2')));
      await tester.pumpAndSettle();
      expect(state.reviewLog.last.ms, greaterThanOrEqualTo(1500));
      expect(state.studyCredits, hasLength(1));
    });

    testWidgets('each direction rates like its button, and sets the schedule', (
      tester,
    ) async {
      final (state, deck) = await open(tester, words: 4);
      final words = deck.words.take(4).toList();
      await swipe(tester, const Offset(0, 200));
      // Khó on a new card keeps it in learning, back in six minutes.
      expect(words[0].status, 'learning');
      expect(words[0].due, state.now().add(const Duration(minutes: 6)));
      await swipe(tester, const Offset(0, -200));
      expect(words[1].due, dueAfter(state.now(), const Duration(days: 3)));
      await swipe(tester, const Offset(200, 0));
      expect(words[2].due, dueAfter(state.now(), const Duration(days: 16)));
      await swipe(tester, const Offset(-200, 0));
      expect(words[3].status, 'learning');
      expect(words[3].due, state.now().add(const Duration(minutes: 1)));
    });

    testWidgets('the summary shows how much the study tree was watered', (
      tester,
    ) async {
      await open(tester, words: 2);
      await swipe(tester, const Offset(0, -200));
      await swipe(tester, const Offset(0, -200));
      expect(find.byKey(const ValueKey('review-watered')), findsOneWidget);
      expect(find.text('Cây học +2 lượt tưới'), findsOneWidget);
    });

    testWidgets('a short drag snaps back and rates nothing', (tester) async {
      final (_, deck) = await open(tester);
      final first = deck.words.first;
      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const ValueKey('review-card'))),
      );
      await gesture.moveBy(const Offset(-50, 0));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await gesture.up();
      await tester.pumpAndSettle();
      expect(first.status, 'new');
      expect(first.due, isNull);
      expect(find.text(first.word), findsWidgets);
    });

    testWidgets('dragging fades the other ratings and fills the matching one', (
      tester,
    ) async {
      await open(tester);
      double opacity(int i) => tester
          .widget<Opacity>(
            find
                .descendant(
                  of: find.byKey(ValueKey('rate-$i')),
                  matching: find.byType(Opacity),
                )
                .first,
          )
          .opacity;
      expect(opacity(1), 1);
      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const ValueKey('review-card'))),
      );
      for (var i = 0; i < 3; i++) {
        await gesture.moveBy(const Offset(-60, 0));
      }
      await tester.pump();
      expect(opacity(0), 1);
      expect(opacity(1), 0);
      expect(opacity(3), 0);
      await gesture.moveBy(const Offset(180, 0));
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();
    });

    testWidgets('again sends the card to the end without advancing progress', (
      tester,
    ) async {
      final (_, deck) = await open(tester, words: 2);
      double progress() =>
          tester.getSize(find.byKey(const ValueKey('review-progress'))).width;
      final zero = progress();
      await tester.tap(find.byKey(const ValueKey('rate-0')));
      await tester.pumpAndSettle();
      expect(progress(), zero);
      await tester.tap(find.byKey(const ValueKey('rate-2')));
      await tester.pumpAndSettle();
      expect(progress(), greaterThan(zero));
      expect(find.text(deck.words.first.word), findsWidgets);
      await tester.tap(find.byKey(const ValueKey('rate-2')));
      await tester.pumpAndSettle();
      expect(find.byType(ReviewComplete), findsOneWidget);
      // Two cards seen, both known, one sent back once.
      final labels = tester
          .widgetList<Text>(find.byType(Text))
          .map((t) => t.data)
          .toList();
      expect(labels, containsAllInOrder(['2', '2', '1']));
    });

    testWidgets('Khó on a new card brings it back once', (tester) async {
      final (_, deck) = await open(tester, words: 1);
      double progress() =>
          tester.getSize(find.byKey(const ValueKey('review-progress'))).width;
      final zero = progress();
      await tester.tap(find.byKey(const ValueKey('rate-1')));
      await tester.pumpAndSettle();
      // Due again in six minutes: asked again before the session ends.
      expect(deck.words.first.status, 'learning');
      expect(find.byType(ReviewComplete), findsNothing);
      expect(progress(), zero);
      await tester.tap(find.byKey(const ValueKey('rate-1')));
      await tester.pumpAndSettle();
      expect(find.byType(ReviewComplete), findsOneWidget);
    });

    testWidgets('a known card shows longer intervals, growing with it', (
      tester,
    ) async {
      final word = FlashWord(id: 'x', word: 'x', meaning: 'y');
      final t = DateTime(2026, 11, 1, 9);
      String labels(DateTime now) => word
          .nextIntervals(now)
          .map((d) => d.inDays > 0 ? '${d.inDays}d' : '${d.inMinutes}m')
          .join(' ');
      expect(labels(t), '1m 6m 3d 16d');
      applyRating(word, t, 2);
      // Due three days later: every answer but Học lại waits longer than
      // the first time, and Khó < Tốt < Dễ.
      final later = t.add(const Duration(days: 3));
      final days = word.nextIntervals(later).map((d) => d.inDays).toList();
      expect(days[0], 0);
      expect(days[1], greaterThanOrEqualTo(3));
      expect(days[2], greaterThan(days[1]));
      expect(days[3], greaterThan(days[2]));
    });

    testWidgets('tapping flips to the meaning and back', (tester) async {
      final (_, deck) = await open(tester);
      final w = deck.words.first;
      // The meaning side stays mounted and is shown by its opacity.
      double meaning() => tester
          .widget<Opacity>(
            find
                .ancestor(
                  of: find.text(w.meaning),
                  matching: find.byType(Opacity),
                )
                .first,
          )
          .opacity;
      expect(meaning(), 0);
      await tester.tap(find.byKey(const ValueKey('review-card')));
      await tester.pumpAndSettle();
      expect(meaning(), 1);
      await tester.tap(find.byKey(const ValueKey('review-card')));
      await tester.pumpAndSettle();
      expect(meaning(), 0);
    });

    testWidgets(
      'the back shows the example, and a tap goes through the kept ones',
      (tester) async {
        final cache = _Kept();
        final state = fresh(dictionaryDetailCache: cache);
        final deck = state.decks.firstWhere((d) => d.id == 'cooking');
        final w = deck.words.first;
        cache.kept[dictKey(w.word)] = DictionaryDetailBody(
          1,
          jsonEncode([
            {
              'word': w.word,
              'pos': w.partOfSpeech,
              'senses': [
                {
                  'vi': [w.meaning],
                  'examples': [
                    {'text': w.example},
                    {'text': 'A second sentence.'},
                    {'text': 'A third sentence.'},
                    {'text': 'A fourth, never shown.'},
                  ],
                },
              ],
            },
          ]),
        );
        await mount(tester, state, ReviewScreen(deck: deck, words: [w]));
        await tester.tap(find.byKey(const ValueKey('review-card')));
        await tester.pumpAndSettle();
        expect(find.text('1/3'), findsOneWidget);
        expect(find.text('"${w.example}"'), findsOneWidget);
        await tester.tap(find.byKey(const ValueKey('review-example-next')));
        await tester.pumpAndSettle();
        expect(find.text('2/3'), findsOneWidget);
        expect(find.text('"A second sentence."'), findsOneWidget);
        // Still on the back: the tap went to the examples, not the card.
        expect(find.text(w.meaning), findsWidgets);
      },
    );

    testWidgets('the guide opens from the menu and closes', (tester) async {
      await open(tester);
      await tester.tap(find.byTooltip('Tùy chọn ôn tập'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Hướng dẫn'));
      await tester.pumpAndSettle();
      expect(find.text('Cơ chế học thông minh'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('review-guide-close')));
      await tester.pumpAndSettle();
      expect(find.text('Cơ chế học thông minh'), findsNothing);
    });

    testWidgets('the part-of-speech pill hugs its text', (tester) async {
      await open(tester);
      final pill = find
          .ancestor(
            of: find.text('NOUN').first,
            matching: find.byType(Container),
          )
          .first;
      expect(tester.getSize(pill).width, lessThan(100));
    });

    testWidgets(
      'menu text sits on a Material, so it has no warning underline',
      (tester) async {
        await open(tester);
        await tester.tap(find.byTooltip('Tùy chọn ôn tập'));
        await tester.pumpAndSettle();
        final style = DefaultTextStyle.of(
          tester.element(find.text('Hướng dẫn')),
        );
        expect(style.style.decoration, isNot(TextDecoration.underline));
        expect(style.style.decorationColor, isNot(const Color(0xffffff00)));
      },
    );

    testWidgets('the color menu changes the card without leaving', (
      tester,
    ) async {
      final (_, _) = await open(tester);
      await tester.tap(find.byTooltip('Tùy chọn ôn tập'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Màu thẻ'));
      await tester.pumpAndSettle();
      expect(find.text('Đơn sắc'), findsOneWidget);
      await tester.tap(find.text('Màu sắc'));
      await tester.pumpAndSettle();
      expect(find.byType(ReviewScreen), findsOneWidget);
      expect(find.text('Đơn sắc'), findsNothing);
    });
  });

  group('deck', () {
    testWidgets('review counts only due cards, then offers everything', (
      tester,
    ) async {
      final state = fresh();
      final deck = state.decks.firstWhere((d) => d.id == 'cooking');
      await mount(tester, state, DeckScreen(deck: deck), size: _tall);
      expect(find.text('Ôn tập (10)'), findsOneWidget);
      expect(
        find.byKey(ValueKey('due-${deck.words.first.id}')),
        findsOneWidget,
      );
      state.rate(deck.words.first, 3);
      await tester.pump();
      expect(find.text('Ôn tập (9)'), findsOneWidget);
      expect(find.byKey(ValueKey('due-${deck.words.first.id}')), findsNothing);
      for (final w in deck.words) {
        state.rate(w, 3);
      }
      await tester.pump();
      expect(find.text('Ôn tập tất cả'), findsOneWidget);
      await tester.tap(find.text('Ôn tập tất cả'));
      await tester.pumpAndSettle();
      expect(find.byType(ReviewScreen), findsOneWidget);
      expect(
        ModalRoute.of(tester.element(find.byType(ReviewScreen))),
        isA<CoverRoute<void>>(),
      );
    });

    testWidgets('review takes only the new words today still allows', (
      tester,
    ) async {
      final state = fresh()..setNewPerDay(4);
      final deck = state.decks.firstWhere((d) => d.id == 'cooking');
      expect(deck.words.length, greaterThan(4));
      await mount(tester, state, DeckScreen(deck: deck), size: _tall);
      expect(find.text('Ôn tập (4)'), findsOneWidget);
      expect(find.byKey(ValueKey('due-${deck.words[4].id}')), findsNothing);
      await tester.tap(find.text('Ôn tập (4)'));
      await tester.pumpAndSettle();
      final review = tester.widget<ReviewScreen>(find.byType(ReviewScreen));
      expect(review.words, deck.words.take(4));
    });

    testWidgets('filters show their name and an empty result disables review', (
      tester,
    ) async {
      final state = fresh();
      final deck = state.decks.firstWhere((d) => d.id == 'cooking');
      for (final w in deck.words) {
        state.rate(w, 2);
      }
      await mount(tester, state, DeckScreen(deck: deck), size: _tall);
      await tester.tap(find.byKey(const ValueKey('deck-filter')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Not studied'));
      await tester.pumpAndSettle();
      expect(find.text('Ôn tập (0)'), findsOneWidget);
      // A filter matching nothing says so, not that today is done.
      expect(find.text('Không tìm thấy kết quả'), findsOneWidget);
      await tester.tap(find.text('Ôn tập (0)'));
      await tester.pumpAndSettle();
      expect(find.byType(ReviewScreen), findsNothing);
    });

    testWidgets('a deck without words offers to add some', (tester) async {
      final state = fresh();
      final deck = Deck(id: 'mine', title: 'Mine', description: '', words: []);
      state.addDeck(deck);
      await mount(tester, state, DeckScreen(deck: deck), size: _tall);
      expect(find.text('Bộ thẻ này chưa có từ nào'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('deck-empty-add')));
      await tester.pumpAndSettle();
      expect(find.byType(DictionaryScreen), findsOneWidget);
    });

    testWidgets('search hides the summary, and cancel brings it back', (
      tester,
    ) async {
      final state = fresh();
      final deck = state.decks.firstWhere((d) => d.id == 'cooking');
      await mount(tester, state, DeckScreen(deck: deck), size: _tall);
      await tester.tap(find.byKey(const ValueKey('deck-search-open')));
      await tester.pumpAndSettle();
      expect(find.text('Deck Progress'), findsNothing);
      await tester.enterText(
        find.byKey(const ValueKey('deck-search')),
        'Guava',
      );
      await tester.pumpAndSettle();
      expect(find.text('Guava'), findsWidgets);
      expect(find.text('Blitz'), findsNothing);
      await tester.tap(find.byKey(const ValueKey('deck-search-cancel')));
      await tester.pumpAndSettle();
      expect(find.text('Deck Progress'), findsOneWidget);
      expect(find.text('Blitz'), findsOneWidget);
    });

    testWidgets('Cancel on the deck search stays on screen', (tester) async {
      final state = fresh();
      final deck = state.decks.firstWhere((d) => d.id == 'cooking');
      await mount(tester, state, DeckScreen(deck: deck));
      await tester.tap(find.byKey(const ValueKey('deck-search-open')));
      await tester.pumpAndSettle();
      final cancel = tester.getRect(
        find.byKey(const ValueKey('deck-search-cancel')),
      );
      expect(cancel.right, closeTo(377, 2));
    });

    testWidgets('a meaning uses the dot\'s space once the card is not due', (
      tester,
    ) async {
      final state = fresh();
      final deck = state.decks.firstWhere((d) => d.id == 'cooking');
      final word = deck.words.first;
      await mount(tester, state, DeckScreen(deck: deck), size: _tall);
      double width() => tester.getSize(find.text(word.meaning)).width;
      final narrow = width();
      state.rate(word, 3);
      await tester.pump();
      expect(width(), greaterThan(narrow));
    });

    testWidgets('dragging the ruler changes the word count', (tester) async {
      final feedback = RecordingFeedback();
      await mount(tester, fresh(feedback: feedback), const DeckListScreen());
      await tester.tap(find.byTooltip('Thêm bộ thẻ'));
      await tester.pumpAndSettle();
      String? count() =>
          '${tester.widget<RollingNumber>(find.byKey(const ValueKey('deck-word-count'))).value}';
      expect(count(), '10');
      // Like a finger: many small moves.
      await tester.timedDrag(
        find.byKey(const ValueKey('deck-ruler')),
        const Offset(-77, 0),
        const Duration(milliseconds: 800),
      );
      await tester.pumpAndSettle();
      expect(int.parse(count()!), greaterThan(10));
      // Ten words passed: the mark at 15 knocks, the words between click.
      expect(feedback.impacts, isNotEmpty);
      expect(feedback.taps, greaterThan(0));
      expect(feedback.taps, greaterThan(feedback.impacts.length));
    });
  });
}

void wideSearch() {
  testWidgets('deck search lays out on a wider Android screen', (tester) async {
    final state = fresh();
    await mount(
      tester,
      state,
      DeckScreen(deck: state.decks.first),
      size: const Size(411, 914),
    );
    await tester.tap(find.byTooltip('Tìm kiếm thẻ'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.enterText(find.byKey(const ValueKey('deck-search')), 'Rotate');
    await tester.pumpAndSettle();
    expect(find.text('Partnership'), findsNothing);
  });
}

/// Full entries kept on the device, without a file.
class _Kept implements DictionaryDetailCache {
  final kept = <String, DictionaryDetailBody>{};
  @override
  Future<DictionaryDetailBody?> read(String pair, String key) async =>
      kept[key];
  @override
  Future<void> write(
    String pair,
    Map<String, DictionaryDetailBody> bodies,
  ) async => kept.addAll(bodies);
}
