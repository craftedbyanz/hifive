import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/state/state.dart';

import '../domain/dictionary/korean_test.dart'
    show koreanPackBytes, koreanPackInfo;
import '../domain/dictionary/lookup_test.dart'
    show addUntranslated, packBytes, packInfo;

/// A pack that fails on every read, like a damaged file.
class _BrokenIndex implements DictionaryIndex {
  @override
  dynamic noSuchMethod(Invocation invocation) =>
      Future<Never>.error(StateError('damaged pack'));
}

class _BrokenStore implements DictionaryStore {
  @override
  Future<DictionaryIndex?> open(String pair) async => _BrokenIndex();
  @override
  Future<int?> version(String pair) async => 1;
  @override
  Future<int?> detailsVersion(String pair) async => 1;
  @override
  Future<void> install(DictionaryPackInfo pack, List<int> bytes) async {}
}

class _Packs implements DictionaryPacks {
  var fail = false;
  var downloads = 0;
  DictionaryPackInfo info = packInfo();
  @override
  Future<DictionaryPackInfo?> latest(String pair) async {
    if (fail) throw const SocketException('offline');
    return switch (pair) {
      'en-vi' => info,
      'ko-vi' => koreanPackInfo(),
      _ => null,
    };
  }

  @override
  Future<List<int>> download(DictionaryPackInfo pack) async {
    downloads++;
    return pack.pair == 'ko-vi' ? koreanPackBytes() : packBytes();
  }
}

/// Waits, real time, until [done] holds: installing a pack reads and writes
/// files.
Future<void> until(bool Function() done) async {
  for (var i = 0; i < 500 && !done(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 20));
  }
  expect(done(), isTrue);
}

void main() {
  var now = DateTime(2026, 11, 15, 9);
  late Directory dir;
  late MemoryRecordStore store;
  late _Packs packs;

  AppState make() => createAppState(
    store: store,
    dictionaryStore: SqliteDictionaryStore(dir.path),
    dictionaryPacks: packs,
    feedback: SilentFeedback(),
    now: () => now,
  );

  setUp(() {
    now = DateTime(2026, 11, 15, 9);
    dir = Directory.systemTemp.createTempSync('hifive-dict-state');
    store = MemoryRecordStore();
    packs = _Packs();
  });
  tearDown(() => dir.deleteSync(recursive: true));

  test('the pack downloads once, then opens from the device offline', () async {
    final state = make();
    await state.load();
    expect(state.dictionaryReady, isFalse);
    await state.refreshDictionary();
    expect(state.dictionaryReady, isTrue);
    expect(packs.downloads, 1);
    final bank = await state.lookupWord('bank');
    expect(bank.hits.first.entry.senses.first.meaning, contains('ngân hàng'));

    packs.fail = true;
    final again = make();
    await again.load();
    await again.refreshDictionary();
    expect(again.dictionaryReady, isTrue);
    expect(packs.downloads, 1);
  });

  test('the dictionary follows the study language', () async {
    final state = make();
    await state.load();
    await state.refreshDictionary();
    await state.lookupWord('bank');
    expect(state.recentLookups, isEmpty);
    state.rememberLookup('bank');
    state.setLanguage(Language.korean);
    expect(state.dictionaryPair, 'ko-vi');
    await until(
      () =>
          state.dictionaryReady &&
          state.dictionaryPair == 'ko-vi' &&
          packs.downloads == 2 &&
          !state.dictionaryDownloading,
    );
    expect(packs.downloads, 2);
    // Recent lookups are kept a language apart.
    expect(state.recentLookups, isEmpty);
    final school = await state.lookupWord('학교');
    expect(school.hits.first.entry.hanviet, 'học hiệu');

    state.setLanguage(Language.english);
    await until(() => state.recentLookups.isNotEmpty);
    expect((await state.lookupWord('bank')).outcome, DictOutcome.found);
    expect(state.recentLookups, ['bank']);
    expect(packs.downloads, 2);
  });

  test('the same version is not downloaded again, a newer one is', () async {
    final state = make();
    await state.load();
    await state.refreshDictionary();
    now = now.add(const Duration(days: 1));
    await state.refreshDictionary();
    expect(packs.downloads, 1);
    // A version the device lacks is fetched; this one fails its check.
    packs.info = DictionaryPackInfo(
      pair: 'en-vi',
      version: packInfo().version + 1,
      path: packInfo().path,
      bytes: packInfo().bytes,
      sha256: packInfo().sha256,
    );
    now = now.add(const Duration(days: 1));
    await state.refreshDictionary();
    expect(packs.downloads, 2);
    // The damaged update is refused and the installed pack keeps working.
    expect(state.dictionaryReady, isTrue);
    expect(state.dictionaryDownloading, isFalse);
    expect((await state.lookupWord('cat')).outcome, DictOutcome.found);
  });

  test("without a pack, hifive's own words are still found", () async {
    packs.fail = true;
    final state = make();
    await state.load();
    await state.refreshDictionary();
    expect(state.dictionaryReady, isFalse);
    final word = state.decks.first.words.first;
    final r = await state.lookupWord(word.word);
    expect(r.hits.first.entry.curated, isTrue);
    expect(r.hits.first.entry.senses.first.meaning, word.meaning);
  });

  test(
    'adding a word makes saved words, skips repeats and can be undone',
    () async {
      final state = make();
      await state.load();
      await state.refreshDictionary();
      final bank = (await state.lookupWord('bank')).hits.first.entry;
      final card = state.addFromDictionary(bank, picked: const [0]);
      final saved = state.decks.firstWhere((d) => d.id == 'saved');
      expect(saved.words, [card]);
      expect(card.meaning, bank.senses.first.meaning);
      expect(state.addFromDictionary(bank), same(card));
      expect(state.deckWith('Bank')?.id, 'saved');

      state.removeWord(saved, card);
      await state.flush();
      expect(saved.words, isEmpty);
      final reloaded = make();
      await reloaded.load();
      expect(
        reloaded.decks.where((d) => d.id == 'saved').expand((d) => d.words),
        isEmpty,
      );
    },
  );

  test('a typed meaning replaces the dictionary one', () async {
    final state = make();
    await state.load();
    await state.refreshDictionary();
    addUntranslated(dir.path);
    final wug = (await state.lookupWord('wug')).hits.first.entry;
    expect(wug.needsMeaning, isTrue);
    final card = state.addFromDictionary(wug, meaning: 'con wug');
    expect(card.meaning, 'con wug');
    expect(card.definition, isNotEmpty);
  });

  test(
    'recent lookups stay on the device, newest first, without repeats',
    () async {
      final state = make();
      await state.load();
      state
        ..rememberLookup('bank')
        ..rememberLookup('cat')
        ..rememberLookup('Bank');
      expect(state.recentLookups, ['Bank', 'cat']);
      await Future<void>.delayed(Duration.zero);
      final again = make();
      await again.load();
      expect(again.recentLookups, ['Bank', 'cat']);
      // The downloads load starts finish before the folder goes.
      await state.refreshDictionary();
      await again.refreshDictionary();
    },
  );

  test(
    'a deck from a topic takes words on it at the learner level, '
    'none already in a deck, each card with the meaning the topic is about',
    () async {
      final state = make();
      await state.load();
      await state.refreshDictionary();
      expect(state.topicDecks, isTrue);
      final have = state.uniqueWords.keys.toSet();
      final deck = await state.topicDeck(
        topics: ['food'],
        title: 'Ẩm thực',
        description: 'Từ điển theo chủ đề',
        icon: 0,
        count: 12,
      );
      expect(state.decks, contains(deck));
      expect(deck.words, hasLength(12));
      expect(
        deck.words.map((w) => w.word.toLowerCase()).toSet(),
        hasLength(12),
      );
      expect(
        deck.words.any((w) => have.contains(w.word.toLowerCase())),
        isFalse,
      );
      expect(deck.words.every((w) => w.meaning.isNotEmpty), isTrue);
      // Every meaning on the cards is one the pack tags with the topic.
      final pack = (await SqliteDictionaryStore(dir.path).open('en-vi'))!;
      final onTopic = {
        for (final (e, i) in await pack.onTopic('food')) e.senses[i].meaning,
      };
      pack.close();
      expect(deck.words.every((w) => onTopic.contains(w.meaning)), isTrue);
    },
  );

  test(
    'pack 4 keeps the full entries of export 3 that the server holds',
    () async {
      final state = make();
      await state.load();
      await state.refreshDictionary();
      final local = SqliteDictionaryStore(dir.path);
      expect(await local.version('en-vi'), 4);
      expect(await local.detailsVersion('en-vi'), 3);
    },
  );

  test('a pack that cannot be read still finds hifive words', () async {
    final state = createAppState(
      store: store,
      dictionaryStore: _BrokenStore(),
      feedback: SilentFeedback(),
      now: () => now,
    );
    await state.load();
    expect(state.dictionaryReady, isTrue);
    final word = state.decks.first.words.first.word;
    final result = await state.lookupWord(word);
    expect(result.hits.map((h) => h.entry.word), contains(word));
  });
}
