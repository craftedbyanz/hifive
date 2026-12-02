import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/features/flashcards/flashcards.dart';
import 'package:hifive/features/home/home.dart';
import 'package:hifive/widgets/common.dart';

import '../../domain/dictionary/lookup_test.dart' show packBytes, packInfo;
import '../../helpers.dart';

/// Fails the test if AI is asked.
class _NoAi implements DeckGenerator {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('AI was asked for a suggested topic');
}

void main() {
  late Directory dir;
  setUpAll(() async {
    await loadAppFonts();
    dir = Directory.systemTemp.createTempSync('hifive-home-topics');
    await SqliteDictionaryStore(dir.path).install(packInfo(), packBytes());
  });
  tearDownAll(() => dir.deleteSync(recursive: true));

  Future<void> pick(WidgetTester tester, String label) async {
    final chip = find.byKey(ValueKey('home-topic-$label'));
    await tester.scrollUntilVisible(
      chip,
      300,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('home-scroll')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    await tester.pumpAndSettle();
    await tester.tap(chip);
    await tester.pumpAndSettle();
  }

  testWidgets(
    'a suggested topic asks only how many words, then opens its deck',
    (tester) async {
      final state = fresh(
        dictionaryStore: SqliteDictionaryStore(dir.path),
        deckGenerator: _NoAi(),
      );
      await tester.runAsync(state.load);
      await mount(tester, state, const HomeScreen(animateAmbient: false));
      expect(
        find.text('Sắp ra mắt'),
        findsWidgets,
      ); // the practice modes still are
      await pick(tester, 'Ẩm thực');
      expect(find.byKey(const ValueKey('topic-deck-sheet')), findsOneWidget);
      expect(
        tester
            .widget<RollingNumber>(
              find.byKey(const ValueKey('deck-word-count')),
            )
            .value,
        10,
      );
      await tester.drag(
        find.byKey(const ValueKey('deck-ruler')),
        const Offset(-77, 0),
      );
      await tester.pumpAndSettle();
      final count = tester
          .widget<RollingNumber>(find.byKey(const ValueKey('deck-word-count')))
          .value;
      expect(count, greaterThan(10));
      final before = state.decks.length;
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const ValueKey('topic-deck-create')));
        await Future<void>.delayed(const Duration(milliseconds: 300));
      });
      await tester.pumpAndSettle();
      expect(state.decks, hasLength(before + 1));
      final deck = state.decks.last;
      expect((deck.title, deck.words.length), ('Ẩm thực', count));
      expect(find.byType(DeckScreen), findsOneWidget);
    },
  );

  testWidgets('"surprise me" takes words from anywhere in the dictionary', (
    tester,
  ) async {
    final state = fresh(
      dictionaryStore: SqliteDictionaryStore(dir.path),
      deckGenerator: _NoAi(),
    );
    await tester.runAsync(state.load);
    await mount(tester, state, const HomeScreen(animateAmbient: false));
    await pick(tester, 'Làm tôi bất ngờ');
    expect(
      find.text(
        'Hifive chọn ngẫu nhiên các từ trong cả từ điển, hợp với trình độ của bạn. Bạn chỉ cần chọn số lượng.',
      ),
      findsOneWidget,
    );
    await tester.runAsync(() async {
      await tester.tap(find.byKey(const ValueKey('topic-deck-create')));
      await Future<void>.delayed(const Duration(seconds: 2));
    });
    await tester.pumpAndSettle();
    expect(state.decks.last.title, 'Làm tôi bất ngờ');
    expect(state.decks.last.words, hasLength(10));
  });
}
