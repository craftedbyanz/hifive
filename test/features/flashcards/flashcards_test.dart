import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/core/services/feedback_service.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/features/flashcards/flashcards.dart';

import '../../helpers.dart';

/// Names [words], or fails with [error], and records what it was asked.
class _Generator implements DeckGenerator {
  List<String> words;
  GenerateError? error;

  /// When set, the words come only once it completes.
  Completer<void>? wait;
  final topics = <String>[], levels = <String>[];
  _Generator(this.words);

  @override
  Future<List<String>> suggest({
    required String? idToken,
    required Language language,
    required String topic,
    required String level,
    required int count,
    List<String> exclude = const [],
  }) async {
    topics.add(topic);
    levels.add(level);
    await wait?.future;
    if (error case final e?) throw GenerateException(e);
    return words;
  }
}

/// Serves the starter pack, or fails like a phone offline.
class _Catalog implements CatalogRepository {
  var fail = true;
  @override
  Future<int?> latestVersion(String language) async {
    if (fail) throw const SocketException('offline');
    return 1;
  }

  @override
  Future<String> pack(String language, int version) async =>
      File('worker/catalog/en/1.json').readAsStringSync();
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('no decks because the catalog failed: Thử lại loads them', (
    tester,
  ) async {
    final catalog = _Catalog();
    final state = createAppState(
      store: MemoryRecordStore(),
      catalog: catalog,
      feedback: SilentFeedback(),
      sampleDecks: false,
      now: () => DateTime(2026, 11, 18, 9),
    )..onboarded = true;
    await state.load();
    await mount(tester, state, const DeckListScreen());
    expect(find.text('Chưa có bộ thẻ'), findsOneWidget);
    expect(find.textContaining('kiểm tra kết nối mạng'), findsOneWidget);
    catalog.fail = false;
    await tester.tap(find.byKey(const ValueKey('deck-catalog-retry')));
    await tester.pumpAndSettle();
    expect(find.text('Chưa có bộ thẻ'), findsNothing);
    expect(state.decks, hasLength(3));
  });

  testWidgets('Generate Deck makes a deck with dictionary meanings', (
    tester,
  ) async {
    final generator = _Generator([
      'deadline',
      'zzzblorp',
      'Deadline',
      'rotate',
    ]);
    final state = fresh(deckGenerator: generator)..setLevel('B1');
    final count = state.decks.length;
    await mount(tester, state, const DeckListScreen());
    await tester.tap(find.byTooltip('Thêm bộ thẻ'));
    await tester.pumpAndSettle();
    // Nothing to make without a topic.
    await tester.tap(find.byKey(const ValueKey('deck-generate')));
    await tester.pump();
    expect(generator.topics, isEmpty);
    await tester.enterText(find.byKey(const ValueKey('deck-topic')), 'Bếp');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('deck-generate')));
    await tester.pumpAndSettle();

    expect(generator.topics, ['Bếp']);
    expect(generator.levels, ['B1']);
    // The words come to choose from first; nothing is added yet. A made-up
    // word is dropped and a repeat kept once; meanings come from hifive's
    // own words.
    expect(find.byKey(const ValueKey('deck-review')), findsOneWidget);
    expect(state.decks, hasLength(count));
    expect(find.text('Đã chọn 2/2'), findsOneWidget);
    expect(find.byKey(const ValueKey('deck-review-Deadline')), findsOneWidget);
    expect(find.byKey(const ValueKey('deck-review-Rotate')), findsOneWidget);
    // Leaving one out.
    await tester.tap(find.byKey(const ValueKey('deck-review-Rotate')));
    await tester.pump();
    expect(find.text('Đã chọn 1/2'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('deck-review-add')));
    await tester.pumpAndSettle();

    expect(state.decks, hasLength(count + 1));
    final deck = state.decks.last;
    expect(deck.title, 'Bếp');
    expect(deck.words.map((w) => w.word), ['Deadline']);
    expect(deck.words.every((w) => w.meaning.isNotEmpty), isTrue);
    expect(find.byType(DeckScreen), findsOneWidget);
    expect(find.text('Đã tạo 1 thẻ'), findsOneWidget);
  });

  testWidgets('while AI picks the words, tic-tac-toe fills the wait', (
    tester,
  ) async {
    final generator = _Generator(['deadline', 'rotate'])..wait = Completer();
    final state = fresh(deckGenerator: generator);
    await mount(tester, state, const DeckListScreen());
    await tester.tap(find.byTooltip('Thêm bộ thẻ'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('deck-topic')), 'Bếp');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('deck-generate')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const ValueKey('deck-generating')), findsOneWidget);
    expect(find.text('Đang chọn 10 từ cho bạn…'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('deck-generating-play')));
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('Lượt của bạn'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tic-cell-4')));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const ValueKey('tic-mark-4')), findsOneWidget);
    expect(find.text('Lượt của máy'), findsOneWidget);
    // The bot answers after a moment; a tap meanwhile does nothing.
    await tester.tap(find.byKey(const ValueKey('tic-cell-0')));
    await tester.pump(const Duration(milliseconds: 700));
    // One X and the bot's O: the tap while it thought made no mark.
    expect(
      find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('tic-mark-'),
      ),
      findsNWidgets(2),
    );
    expect(find.text('Lượt của bạn'), findsOneWidget);

    // The deck is ready mid-game: a banner says so, the game goes on.
    generator.wait!.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byKey(const ValueKey('deck-ready-banner')), findsOneWidget);
    expect(find.byKey(const ValueKey('deck-tic-tac-toe')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tic-continue')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('deck-review')), findsOneWidget);
    expect(find.text('Đã chọn 2/2'), findsOneWidget);
  });

  testWidgets('a failure mid-game never closes the game', (tester) async {
    final generator = _Generator(const [])
      ..wait = Completer()
      ..error = GenerateError.dailyLimit;
    final state = fresh(deckGenerator: generator);
    await mount(tester, state, const DeckListScreen());
    await tester.tap(find.byTooltip('Thêm bộ thẻ'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('deck-topic')), 'Bếp');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('deck-generate')));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.byKey(const ValueKey('deck-generating-play')));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(find.byKey(const ValueKey('tic-cell-4')));
    await tester.pump(const Duration(milliseconds: 700));

    generator.wait!.complete();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    // Still playing, told why.
    expect(find.byKey(const ValueKey('deck-tic-tac-toe')), findsOneWidget);
    expect(find.byKey(const ValueKey('deck-failed-banner')), findsOneWidget);
    expect(find.byKey(const ValueKey('tic-mark-4')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tic-continue')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('deck-generate')), findsOneWidget);
  });

  testWidgets('a failed generation keeps the sheet open and says why', (
    tester,
  ) async {
    final generator = _Generator(const [])..error = GenerateError.dailyLimit;
    final state = fresh(deckGenerator: generator);
    final count = state.decks.length;
    await mount(tester, state, const DeckListScreen());
    await tester.tap(find.byTooltip('Thêm bộ thẻ'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('deck-topic')), 'Bếp');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('deck-generate')));
    await tester.pumpAndSettle();
    expect(find.textContaining('hết 5 lượt'), findsOneWidget);
    expect(find.byKey(const ValueKey('deck-generate')), findsOneWidget);
    expect(state.decks, hasLength(count));

    // Words the dictionary doesn't know make no deck either.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    generator
      ..error = null
      ..words = ['zzzblorp'];
    await tester.tap(find.byKey(const ValueKey('deck-generate')));
    await tester.pumpAndSettle();
    expect(find.textContaining('chủ đề khác'), findsOneWidget);
    expect(state.decks, hasLength(count));
  });

  testWidgets('resetting a deck schedule asks first', (tester) async {
    final state = fresh();
    final deck = state.decks.first;
    state.rate(deck.words.first, 3);
    await mount(tester, state, DeckScreen(deck: deck));
    await tester.tap(find.byTooltip('Tùy chọn bộ thẻ'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Học lại từ đầu'));
    await tester.pumpAndSettle();
    expect(deck.words.first.status, 'review');
    await tester.tap(find.text('Đặt lại').last);
    await tester.pumpAndSettle();
    expect(deck.words.first.status, 'new');
    expect(deck.words.first.due, isNull);
  });
}
