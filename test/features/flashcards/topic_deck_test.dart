import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/features/flashcards/flashcards.dart';

import '../../domain/dictionary/lookup_test.dart' show packBytes, packInfo;
import '../../helpers.dart';

/// Fails the test if AI is asked.
class _NoAi implements DeckGenerator {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw StateError('AI was asked for a topic deck');
}

void main() {
  late Directory dir;
  setUpAll(() async {
    await loadAppFonts();
    dir = Directory.systemTemp.createTempSync('hifive-topic-deck');
    await SqliteDictionaryStore(dir.path).install(packInfo(), packBytes());
  });
  tearDownAll(() => dir.deleteSync(recursive: true));

  testWidgets(
    'picking a topic names the deck and makes it from the dictionary',
    (tester) async {
      final state = fresh(
        dictionaryStore: SqliteDictionaryStore(dir.path),
        deckGenerator: _NoAi(),
      );
      await tester.runAsync(state.load);
      await mount(tester, state, const DeckListScreen());
      await tester.tap(find.byTooltip('Thêm bộ thẻ'));
      await tester.pumpAndSettle();
      expect(find.text('CHỦ ĐỀ CÓ SẴN'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('deck-topic-food')));
      await tester.pump();
      final field = tester.widget<TextField>(
        find.byKey(const ValueKey('deck-topic')),
      );
      expect(field.controller!.text, 'Ẩm thực');
      final before = state.decks.length;
      await tester.runAsync(() async {
        await tester.tap(find.byKey(const ValueKey('deck-generate')));
        await Future<void>.delayed(const Duration(milliseconds: 200));
      });
      await tester.pumpAndSettle();
      // The words come to choose from, all kept.
      await tester.tap(find.byKey(const ValueKey('deck-review-add')));
      await tester.pumpAndSettle();
      expect(state.decks, hasLength(before + 1));
      final deck = state.decks.firstWhere((d) => d.title == 'Ẩm thực');
      expect(deck.description, 'Từ điển theo chủ đề');
      expect(deck.words, hasLength(10));
    },
  );

  testWidgets('a typed topic name counts as the topic; anything else asks AI', (
    tester,
  ) async {
    final state = fresh(dictionaryStore: SqliteDictionaryStore(dir.path));
    await tester.runAsync(state.load);
    await mount(tester, state, const DeckListScreen());
    await tester.tap(find.byTooltip('Thêm bộ thẻ'));
    await tester.pumpAndSettle();
    Color chip() =>
        (tester
                    .widget<AnimatedContainer>(
                      find.descendant(
                        of: find.byKey(const ValueKey('deck-topic-travel')),
                        matching: find.byType(AnimatedContainer),
                      ),
                    )
                    .decoration!
                as BoxDecoration)
            .color!;
    final off = chip();
    await tester.enterText(find.byKey(const ValueKey('deck-topic')), 'du lịch');
    await tester.pumpAndSettle();
    expect(chip(), isNot(off));
    await tester.enterText(
      find.byKey(const ValueKey('deck-topic')),
      'Phỏng vấn xin việc',
    );
    await tester.pumpAndSettle();
    expect(chip(), off);
  });
}
