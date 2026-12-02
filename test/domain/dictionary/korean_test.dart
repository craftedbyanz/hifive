import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';
import 'package:hifive/domain/repositories/repositories.dart';

/// The real Korean pack from `worker/catalog`, as the manifest names it.
DictionaryPackInfo koreanPackInfo() {
  final manifest = jsonDecode(
    File('worker/catalog/manifest.json').readAsStringSync(),
  ) as Map<String, dynamic>;
  final p = (manifest['dictionaries'] as Map)['ko-vi'] as Map<String, dynamic>;
  return DictionaryPackInfo(
    pair: 'ko-vi',
    version: p['version'] as int,
    path: p['path'] as String,
    bytes: p['bytes'] as int,
    sha256: p['sha256'] as String,
  );
}

List<int> koreanPackBytes() =>
    File('worker/catalog/${koreanPackInfo().path}').readAsBytesSync();

void main() {
  test('a noun is read without its particles', () {
    expect(koreanNounBases('학교에서'), contains('학교'));
    expect(koreanNounBases('친구를'), contains('친구'));
    expect(koreanNounBases('난'), contains('나'));
    expect(koreanNounBases('학교'), isNot(contains('')));
  });

  test('a verb or adjective is read back to its dictionary form', () {
    expect(koreanPredicateBases('갔어요'), contains('가다'));
    expect(koreanPredicateBases('먹었다'), contains('먹다'));
    expect(koreanPredicateBases('공부했어'), contains('공부하다'));
    expect(koreanPredicateBases('들었다'), contains('듣다'));
    expect(koreanPredicateBases('더워요'), contains('덥다'));
    expect(koreanPredicateBases('몰라요'), contains('모르다'));
    expect(koreanPredicateBases('사는'), contains('살다'));
    expect(koreanPredicateBases('마셔요'), contains('마시다'));
    expect(koreanPredicateBases('마땅치'), contains('마땅하다'));
  });

  for (final background in [false, true]) {
    group('the Korean pack${background ? " on its own isolate" : ""}', () {
      late Directory dir;
      late DictionaryIndex pack;
      late DictionaryLookup lookup;

      setUpAll(() async {
        dir = Directory.systemTemp.createTempSync('hifive-dict-ko');
        final store = SqliteDictionaryStore(dir.path, background: background);
        await store.install(koreanPackInfo(), koreanPackBytes());
        pack = (await store.open('ko-vi'))!;
        lookup = DictionaryLookup([pack]);
      });
      tearDownAll(() {
        pack.close();
        dir.deleteSync(recursive: true);
      });

      test(
        'gives pronunciation, hanja, Hán-Việt and the krdict level',
        () async {
          final school = (await pack.entries('학교')).first;
          expect(school.uk, '[학꾜] hakgyo');
          expect(school.us, school.uk);
          expect(school.hanja, '學校');
          expect(school.hanviet, 'học hiệu');
          expect(school.level, 'beginner');
          expect(school.senses.first.meaning, contains('trường'));
          expect(school.rank, isNotNull);
        },
      );

      test('finds a word as a sentence writes it', () async {
        final school = await lookup.lookup('학교에서');
        expect(school.outcome, DictOutcome.found);
        expect(school.hits.first.entry.word, '학교');
        expect(school.hits.first.match, DictMatch.form);
        final went = await lookup.lookup('갔어요');
        expect(went.hits.map((h) => h.entry.word), contains('가다'));
        expect(
          went.hits.every(
            (h) => {'VERB', 'ADJECTIVE'}.contains(h.entry.partOfSpeech),
          ),
          isTrue,
        );
      });

      test('finds Korean words from their Vietnamese meaning', () async {
        final r = await lookup.lookup('trường học');
        expect(r.outcome, DictOutcome.meaning);
        expect(r.hits.map((h) => h.entry.word), contains('학교'));
      });

      test('a topic deck can be made from the pack', () async {
        final food = await pack.onTopic('food');
        expect(food, isNotEmpty);
        final picked = pickTopicWords(food, level: 'A1', count: 10);
        expect(picked, hasLength(10));
        expect(picked.take(5).every((p) => p.$1.level == 'beginner'), isTrue);
      });
    });
  }
}
