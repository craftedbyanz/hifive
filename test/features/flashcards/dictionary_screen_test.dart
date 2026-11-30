import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/features/flashcards/flashcards.dart';
import 'package:hifive/features/information/information.dart';
import 'package:hifive/state/state.dart';
import 'package:hifive/widgets/common.dart';

import '../../domain/dictionary/lookup_test.dart'
    show addUntranslated, detailsVersion, packBytes, packInfo;
import '../../helpers.dart';

/// The Worker's full entry for *way*, the noun.
class _Details implements DictionaryDetails {
  final reported = <List<String>>[];

  @override
  Future<void> reportMisses({
    required String pair,
    required int version,
    required List<String> queries,
    required String idToken,
  }) async => reported.add(queries);

  @override
  Future<Map<String, DictionaryDetailBody>> fetch({
    required String pair,
    required List<String> keys,
    required String idToken,
  }) async => {
    'way': DictionaryDetailBody(
      detailsVersion,
      jsonEncode([
        {
          'word': 'way',
          'pos': 'NOUN',
          'senses': [
            {
              'vi': ['cách'],
              'def': 'A method of doing something.',
              'def_vi': 'Phương pháp để làm một việc.',
              'labels': ['vulgar'],
              'examples': [
                {
                  'text': 'This is the best way.',
                  'vi': 'Đây là cách tốt nhất.',
                },
              ],
              'synonyms': ['method', 'manner'],
            },
          ],
        },
      ]),
    ),
  };
}

void main() {
  late Directory dir;
  setUpAll(() async {
    await loadAppFonts();
    dir = Directory.systemTemp.createTempSync('hifive-dict-ui');
    await SqliteDictionaryStore(dir.path).install(packInfo(), packBytes());
    addUntranslated(dir.path);
  });
  tearDownAll(() => dir.deleteSync(recursive: true));

  Future<AppState> withPack(WidgetTester tester) async {
    final state = fresh(dictionaryStore: SqliteDictionaryStore(dir.path));
    await tester.runAsync(state.load);
    expect(state.dictionaryReady, isTrue);
    return state;
  }

  Future<void> type(WidgetTester tester, String text) async {
    await tester.enterText(
      find.byKey(const ValueKey('dict-search-field')),
      text,
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
  }

  Finder addButtonFor(String meaning) => find.descendant(
    of: find.ancestor(
      of: find.textContaining(meaning).first,
      matching: find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('dict-result-'),
      ),
    ),
    matching: find.byWidgetPredicate(
      (w) =>
          w.key is ValueKey<String> &&
          (w.key! as ValueKey<String>).value.startsWith('dict-add-'),
    ),
  );

  testWidgets(
    'typing a word and tapping + adds it to saved words, and ✓ takes it back',
    (tester) async {
      final state = await withPack(tester);
      await mount(tester, state, const DictionaryScreen());
      expect(find.text('Thêm vào: Từ đã lưu'), findsOneWidget);

      await type(tester, 'bank');
      expect(find.textContaining('ngân hàng, nhà băng'), findsOneWidget);
      expect(find.text('/ˈbæŋk/'), findsWidgets);
      await tester.tap(addButtonFor('ngân hàng, nhà băng'));
      await tester.pumpAndSettle();

      final saved = state.decks.firstWhere((d) => d.id == 'saved');
      expect(saved.words.single.word, 'bank');
      expect(saved.words.single.meaning, 'ngân hàng, nhà băng');
      expect(find.text('Đã thêm 1'), findsOneWidget);
      expect(state.recentLookups, ['bank']);
      // The text is selected, so the next word replaces it.
      final field = tester.widget<TextField>(
        find.byKey(const ValueKey('dict-search-field')),
      );
      expect(field.controller!.selection.extentOffset, 4);
      expect(field.controller!.selection.baseOffset, 0);

      await tester.tap(addButtonFor('ngân hàng, nhà băng'));
      await tester.pumpAndSettle();
      expect(saved.words, isEmpty);
    },
  );

  testWidgets(
    'from a deck, words go to that deck and its own words show as added',
    (tester) async {
      final state = await withPack(tester);
      final deck = Deck(
        id: 'mine',
        title: 'Du lịch',
        description: '',
        words: [],
      );
      state.addDeck(deck);
      state.addWords(deck, [
        FlashWord(id: 'w1', word: 'airport', meaning: 'sân bay'),
      ]);
      await mount(tester, state, DictionaryScreen(deck: deck));
      expect(find.text('Thêm vào: Du lịch'), findsOneWidget);

      await type(tester, 'airport');
      expect(find.byTooltip('Đã có trong bộ này'), findsWidgets);
      await type(tester, 'ticket');
      await tester.tap(
        find
            .byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  (w.key! as ValueKey<String>).value.startsWith('dict-add-'),
            )
            .first,
      );
      await tester.pumpAndSettle();
      expect(deck.words.map((w) => w.word), ['airport', 'ticket']);
      expect(state.decks.where((d) => d.id == 'saved'), isEmpty);
    },
  );

  testWidgets('a word handed in is looked up at once', (tester) async {
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen(query: 'bank'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.textContaining('ngân hàng, nhà băng'), findsOneWidget);
  });

  testWidgets('a typo offers the word it meant', (tester) async {
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await type(tester, 'recieve');
    expect(find.text('CÓ PHẢI BẠN MUỐN TÌM'), findsOneWidget);
    expect(find.text('receive'), findsOneWidget);
  });

  testWidgets('Vietnamese finds the English word', (tester) async {
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await type(tester, 'con mèo');
    expect(find.text('TIẾNG VIỆT → TIẾNG ANH'), findsOneWidget);
    expect(find.text('cat'), findsOneWidget);
  });

  testWidgets('an inflection shows what it is a form of', (tester) async {
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await type(tester, 'went');
    expect(find.text('quá khứ của go'), findsOneWidget);
  });

  testWidgets('a word nowhere is entered by hand with the word filled in', (
    tester,
  ) async {
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await type(tester, 'qzxqzx');
    expect(find.text('Không tìm thấy "qzxqzx"'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dict-manual')));
    await tester.pumpAndSettle();
    final word = tester.widget<TextField>(
      find.byKey(const ValueKey('add-word-word')),
    );
    expect(word.controller!.text, 'qzxqzx');
    await tester.enterText(
      find.byKey(const ValueKey('add-word-meaning')),
      'từ thử',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('add-word-save')));
    await tester.pumpAndSettle();
    final saved = state.decks.firstWhere((d) => d.id == 'saved');
    expect(saved.words.single.meaning, 'từ thử');
    expect(find.byType(DictionaryScreen), findsOneWidget);
  });

  testWidgets(
    'words the pack lacks are reported when they stay, are searched or are added by hand',
    (tester) async {
      final server = _Details();
      final state = fresh(
        dictionaryStore: SqliteDictionaryStore(dir.path),
        dictionaryDetails: server,
        auth: MemoryAuthService(
          signedIn: const AuthUser(uid: 'u1', method: AuthMethod.google),
        ),
      );
      await tester.runAsync(state.load);
      await mount(tester, state, const DictionaryScreen());
      // Passed through while typing: not a word the learner wanted.
      await type(tester, 'qzxqzx');
      await type(tester, 'bank');
      // Begins a known word: still being typed.
      await type(tester, 'ban');
      await tester.pump(const Duration(seconds: 2));
      // Stayed on screen, then searched with the keyboard, then added by hand.
      await type(tester, 'zorbing');
      await tester.pump(const Duration(seconds: 2));
      await type(tester, 'blorpt');
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
      // Search opens the first suggestion, if any; come back from it.
      if (find.byType(DictionaryEntryScreen).evaluate().isNotEmpty) {
        tester.state<NavigatorState>(find.byType(Navigator).last).pop();
        await tester.pumpAndSettle();
      }
      await type(tester, 'Snarfle');
      await tester.tap(find.byKey(const ValueKey('dict-manual')));
      await tester.pumpAndSettle();
      expect(server.reported, isEmpty);
      // Sent together when the page closes.
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
      expect(server.reported, [
        ['zorbing', 'blorpt', 'snarfle'],
      ]);
    },
  );

  testWidgets('a word without a Vietnamese meaning asks for one', (
    tester,
  ) async {
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await type(tester, 'wug');
    expect(find.text('Chưa có nghĩa tiếng Việt'), findsWidgets);
    await tester.tap(find.byTooltip('Thêm nghĩa').first);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('add-word-definition')), findsOneWidget);
    await tester.enterText(
      find.byKey(const ValueKey('add-word-meaning')),
      'tìm ra',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('add-word-save')));
    await tester.pumpAndSettle();
    final card = state.decks.firstWhere((d) => d.id == 'saved').words.single;
    expect((card.word, card.meaning), ('wug', 'tìm ra'));
    expect(card.definition, isNotEmpty);
    expect(find.text('Đã thêm 1'), findsOneWidget);
  });

  testWidgets('the entry page puts the chosen meanings on the card', (
    tester,
  ) async {
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await type(tester, 'way');
    await tester.tap(find.textContaining('cách, cách thức').first);
    await tester.pumpAndSettle();
    expect(find.byType(DictionaryEntryScreen), findsOneWidget);
    expect(find.text('I liked the way you did that.'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dict-sense-1')));
    await tester.pump();
    // The source and the add button sit under the phrases.
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('dict-entry-add')),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.textContaining('Tatoeba'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dict-entry-add')));
    await tester.pumpAndSettle();
    final card = state.decks.firstWhere((d) => d.id == 'saved').words.single;
    expect(card.meaning, 'cách, cách thức; đường, đường đi');
    expect(find.byType(DictionaryScreen), findsOneWidget);
    expect(find.text('Đã thêm 1'), findsOneWidget);
  });

  testWidgets(
    'a phrase of the word opens its own entry and becomes its own card',
    (tester) async {
      final state = await withPack(tester);
      final look = (await state.lookupWord('look')).hits.first.entry;
      await mount(tester, state, DictionaryEntryScreen(entry: look));
      await tester.pumpAndSettle();
      final chip = find.byKey(const ValueKey('dict-phrase-look at'));
      await tester.scrollUntilVisible(
        chip,
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('CỤM TỪ'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('dict-phrase-add-look at')),
        findsOneWidget,
      );

      await tester.tap(chip);
      await tester.pumpAndSettle();
      final pages = find.byType(DictionaryEntryScreen);
      expect(
        tester.widget<DictionaryEntryScreen>(pages.last).entry.word,
        'look at',
      );
      final add = find.byKey(const ValueKey('dict-entry-add')).last;
      await tester.scrollUntilVisible(
        add,
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(add);
      await tester.pumpAndSettle();

      // Back on "look": the phrase is a card of its own, and the word is not.
      expect(pages, findsOneWidget);
      final saved = state.decks.firstWhere((d) => d.id == 'saved').words;
      expect(saved.map((w) => w.word), ['look at']);
      expect(find.text('Đã thêm “look at”'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('dict-phrase-in-deck-look at')),
        findsOneWidget,
      );
    },
  );

  testWidgets('opening a word puts it in recent lookups without adding it', (
    tester,
  ) async {
    final state = await withPack(tester);
    state.rememberLookup('cat');
    await mount(tester, state, const DictionaryScreen());
    await type(tester, 'way');
    await tester.tap(find.textContaining('cách, cách thức').first);
    await tester.pumpAndSettle();
    expect(find.byType(DictionaryEntryScreen), findsOneWidget);
    expect(state.recentLookups, ['way', 'cat']);
    expect(
      state.decks.expand((d) => d.words).map((w) => w.word),
      isNot(contains('way')),
    );
  });

  testWidgets('the empty search shows recent lookups and no level picks', (
    tester,
  ) async {
    final state = await withPack(tester);
    state.rememberLookup('cat');
    await mount(tester, state, const DictionaryScreen());
    await tester.pumpAndSettle();
    expect(find.text('GẦN ĐÂY'), findsOneWidget);
    expect(find.textContaining('GỢI Ý TRÌNH ĐỘ'), findsNothing);
    expect(
      find.byWidgetPredicate(
        (w) =>
            w.key is ValueKey<String> &&
            (w.key! as ValueKey<String>).value.startsWith('dict-result-'),
      ),
      findsNothing,
    );
  });

  testWidgets(
    'the word typed explains itself in Vietnamese and English once typing stops',
    (tester) async {
      final state = fresh(
        dictionaryStore: SqliteDictionaryStore(dir.path),
        dictionaryDetails: _Details(),
        auth: MemoryAuthService(
          signedIn: const AuthUser(uid: 'u1', method: AuthMethod.google),
        ),
      );
      await tester.runAsync(state.load);
      await mount(tester, state, const DictionaryScreen());
      await type(tester, 'way');
      expect(find.byKey(const ValueKey('dict-featured-vi')), findsNothing);
      await tester.pump(const Duration(milliseconds: 500));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pump();
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('dict-featured-vi')),
          matching: find.text('Phương pháp để làm một việc.'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('dict-featured-en')),
          matching: find.text('A method of doing something.'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'the entry page shows the full entry signed in, and asks to sign in otherwise',
    (tester) async {
      Future<void> open(AppState state) async {
        await tester.runAsync(state.load);
        await mount(tester, state, const DictionaryScreen());
        await type(tester, 'way');
        await tester.tap(find.textContaining('cách, cách thức').first);
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 50)),
        );
        await tester.pumpAndSettle();
      }

      final cache = Directory.systemTemp.createTempSync('hifive-dict-cache');
      addTearDown(() => cache.deleteSync(recursive: true));
      await open(
        fresh(
          dictionaryStore: SqliteDictionaryStore(dir.path),
          dictionaryDetails: _Details(),
          dictionaryDetailCache: SqliteDictionaryDetailCache(cache.path),
          auth: MemoryAuthService(
            signedIn: const AuthUser(uid: 'u1', method: AuthMethod.google),
          ),
        ),
      );
      expect(find.byKey(const ValueKey('dict-details')), findsOneWidget);
      expect(find.text('Phương pháp để làm một việc.'), findsOneWidget);
      expect(find.text('Đây là cách tốt nhất.'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('dict-explain-vi-0')),
          matching: find.text('Phương pháp để làm một việc.'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('dict-explain-en-0')),
          matching: find.text('A method of doing something.'),
        ),
        findsOneWidget,
      );
      expect(find.text('Đồng nghĩa'), findsOneWidget);
      expect(find.byKey(const ValueKey('dict-synonym-manner')), findsOneWidget);
      expect(find.text('thô tục'), findsOneWidget);

      // A synonym opens its own entry.
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('dict-synonym-method')),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      await tester.tap(find.byKey(const ValueKey('dict-synonym-method')));
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 50)),
      );
      await tester.pumpAndSettle();
      final pages = tester.widgetList<DictionaryEntryScreen>(
        find.byType(DictionaryEntryScreen, skipOffstage: false),
      );
      expect(pages.map((p) => p.entry.word), ['way', 'method']);

      await open(
        fresh(
          dictionaryStore: SqliteDictionaryStore(dir.path),
          dictionaryDetails: _Details(),
        ),
      );
      expect(find.byKey(const ValueKey('dict-details')), findsNothing);
      expect(
        find.byKey(const ValueKey('dict-sign-in-for-more')),
        findsOneWidget,
      );
    },
  );

  testWidgets('without the pack, a notice shows and hifive words are found', (
    tester,
  ) async {
    final state = fresh();
    await mount(tester, state, const DictionaryScreen());
    expect(find.byKey(const ValueKey('dict-notice')), findsOneWidget);
    final word = state.decks.first.words.first;
    await type(tester, word.word);
    expect(find.text(word.meaning), findsWidgets);
  });

  testWidgets('recent lookups open again with one tap', (tester) async {
    final state = await withPack(tester);
    state.rememberLookup('cat');
    await mount(tester, state, const DictionaryScreen());
    expect(find.text('GẦN ĐÂY'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dict-recent-cat')));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.text('mèo'), findsWidgets);
    await tester.tap(find.byKey(const ValueKey('dict-clear')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('dict-clear-recent')));
    await tester.pumpAndSettle();
    expect(state.recentLookups, isEmpty);
  });

  testWidgets('the deck list opens the dictionary', (tester) async {
    final state = fresh();
    await mount(tester, state, const DeckListScreen());
    // A search bar under the title, not a header button beside it.
    final bar = tester.getRect(find.byKey(const ValueKey('deck-dictionary')));
    expect(bar.width, greaterThan(300));
    expect(bar.top, greaterThan(100));
    await tester.tap(find.byKey(const ValueKey('deck-dictionary')));
    await tester.pumpAndSettle();
    expect(find.byType(DictionaryScreen), findsOneWidget);
  });

  testWidgets('the sources page credits the data and opens the licence', (
    tester,
  ) async {
    final state = fresh();
    await mount(tester, state, const DictionarySourcesScreen());
    expect(find.textContaining('Hồ Ngọc Đức'), findsOneWidget);
    expect(find.textContaining('Tatoeba'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dict-license')));
    await tester.pump();
    expect(
      (state.system as RecordingSystemActions).calls,
      contains('dictionaryLicense'),
    );
  });

  testWidgets(
    'the keyboard opens after the page slides in and closes on back',
    (tester) async {
      final state = await withPack(tester);
      await mount(
        tester,
        state,
        Builder(
          builder: (context) => TextButton(
            onPressed: () => go<void>(context, const DictionaryScreen()),
            child: const Text('open'),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      EditableTextState field() =>
          tester.state<EditableTextState>(find.byType(EditableText));
      // Mid-transition: no keyboard yet.
      expect(field().widget.focusNode.hasFocus, isFalse);
      await tester.pumpAndSettle();
      expect(field().widget.focusNode.hasFocus, isTrue);

      await tester.tap(find.byTooltip('Quay lại'));
      await tester.pump();
      expect(
        tester
            .state<EditableTextState>(find.byType(EditableText))
            .widget
            .focusNode
            .hasFocus,
        isFalse,
      );
      await tester.pumpAndSettle();
      expect(find.byType(DictionaryScreen), findsNothing);
    },
  );
}
