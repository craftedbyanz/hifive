import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/community/community.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/domain/sync/sync.dart';
import 'package:hifive/state/state.dart';

final _pack = File('worker/catalog/en/1.json').readAsStringSync();

/// A server with an English catalog only.
class _Catalog implements CatalogRepository {
  final asked = <String>[];
  @override
  Future<int?> latestVersion(String language) async {
    asked.add(language);
    return language == 'en' ? 1 : null;
  }

  @override
  Future<String> pack(String language, int version) async => _pack;
}

void main() {
  final now = DateTime(2026, 12, 2, 9);
  late MemoryRecordStore store;
  late _Catalog catalog;

  AppState make() => createAppState(
    store: store,
    catalog: catalog,
    feedback: SilentFeedback(),
    now: () => now,
  );

  setUp(() {
    store = MemoryRecordStore();
    catalog = _Catalog();
  });

  test('decks show only while their language is studied', () async {
    final state = make();
    await state.load();
    state.saveWord('apple', 'quả táo');
    final english = state.decks.map((d) => d.id).toSet();
    expect(english, contains('saved'));
    expect(state.uniqueWords, contains('apple'));

    state.setLanguage(Language.korean);
    expect(state.decks, isEmpty);
    expect(state.uniqueWords, isEmpty);
    expect(state.today.leg(), isEmpty);

    state.saveWord('사과', 'quả táo');
    expect(state.decks.single.id, 'saved-ko');
    expect(state.decks.single.language, 'ko');
    expect(state.uniqueWords.keys, ['사과']);

    state.setLanguage(Language.english);
    expect(state.decks.map((d) => d.id).toSet(), english);
    expect(state.uniqueWords, isNot(contains('사과')));
    await state.flush();
    state.dispose();

    final again = make();
    await again.load();
    expect(again.decks.any((d) => d.id == 'saved-ko'), isFalse);
    again.setLanguage(Language.korean);
    expect(again.decks.single.words.single.word, '사과');
    again.dispose();
  });

  test('saved words start empty and are kept per language', () async {
    // As the app starts (main.dart): no sample decks.
    final state = createAppState(
      store: store,
      feedback: SilentFeedback(),
      sampleDecks: false,
      now: () => now,
    );
    await state.load();
    expect(state.allDecks, isEmpty);
    state.setLanguage(Language.korean);
    expect(state.decks, isEmpty);

    state.saveWord('사과', 'quả táo');
    expect(state.decks.map((d) => d.id), ['saved-ko']);
    state.setLanguage(Language.english);
    expect(state.decks, isEmpty);

    state.saveWord('apple', 'quả táo');
    expect(state.decks.single.id, 'saved');
    expect(state.decks.single.words.map((w) => w.word), ['apple']);
    state.setLanguage(Language.korean);
    expect(state.decks.single.words.map((w) => w.word), ['사과']);
    state.dispose();
  });

  test('a deck saved before decks had a language is English', () async {
    await store.write([
      SyncRecord(RecordKind.deck, 'old', {
        'title': 'Old',
        'description': '',
        'createdAt': now.toIso8601String(),
      }, Hlc(now.millisecondsSinceEpoch, 0, 'x')),
    ]);
    final state = make();
    await state.load();
    expect(state.decks.any((d) => d.id == 'old'), isTrue);
    state.setLanguage(Language.korean);
    expect(state.decks.any((d) => d.id == 'old'), isFalse);
    state.dispose();
  });

  test("a deck's language is kept in its JSON and when shared", () {
    final deck = Deck(
      id: 'k',
      title: 'K',
      description: '',
      words: [],
      language: 'ko',
    );
    expect(Deck.fromJson(deck.toJson()).language, 'ko');
    expect(
      Deck(id: 'e', title: 'E', description: '', words: []).toJson(),
      isNot(contains('language')),
    );
    expect(SharedDeck.of(deck, deck.language).language, 'ko');
  });

  test("catalog decks and listening are the studied language's", () async {
    final state = make();
    await state.load();
    await state.refreshCatalog();
    expect(state.decks.any((d) => d.id.startsWith('cat-en-')), isTrue);
    final sources = state.listening;

    state.setLanguage(Language.korean);
    await Future<void>.delayed(Duration.zero);
    await state.refreshCatalog(force: true);
    expect(catalog.asked, contains('ko'));
    expect(state.decks, isEmpty);
    expect(state.listening, isEmpty);
    // No Korean catalog on the server yet: coming soon, not a failure.
    expect(state.catalogSoon, isTrue);

    state.setLanguage(Language.english);
    expect(state.decks.any((d) => d.id.startsWith('cat-en-')), isTrue);
    expect(state.listening, sources);
    expect(state.catalogSoon, isFalse);
    state.dispose();
  });
}
