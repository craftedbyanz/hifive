import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';

import '../domain/dictionary/lookup_test.dart' show packBytes, packInfo;

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('hifive-dict-bg'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('a pack read on its own isolate answers like one read here', () async {
    final here = SqliteDictionaryStore(dir.path);
    final away = SqliteDictionaryStore(dir.path, background: true);
    await away.install(packInfo(), packBytes());
    expect(await away.version('en-vi'), packInfo().version);
    final a = (await here.open('en-vi'))!, b = (await away.open('en-vi'))!;
    addTearDown(a.close);
    addTearDown(b.close);
    List<String> ids(List<DictEntry> es) => [for (final e in es) e.id];
    expect(ids(await b.entries('run')), ids(await a.entries('run')));
    expect(
      ids(await b.similar('NOUN', rank: 900)),
      ids(await a.similar('NOUN', rank: 900)),
    );
    expect(ids(await b.withMeaning('nhà')), ids(await a.withMeaning('nhà')));
    expect(await b.withExamples(level: 'A1', limit: 5), hasLength(5));
  });

  test('closing a pack ends the lookups waiting on it', () async {
    final store = SqliteDictionaryStore(dir.path, background: true);
    await store.install(packInfo(), packBytes());
    final pack = (await store.open('en-vi'))!;
    final waiting = pack.similar('NOUN');
    pack.close();
    await expectLater(waiting, throwsStateError);
    await expectLater(pack.entries('run'), throwsStateError);
    pack.close();
  });

  test('a damaged pack is refused on the isolate too', () async {
    final store = SqliteDictionaryStore(dir.path, background: true);
    final bad = [...packBytes()]..[100] ^= 0xff;
    await expectLater(store.install(packInfo(), bad), throwsFormatException);
    expect(await store.version('en-vi'), isNull);
    expect(File('${dir.path}/dictionary-en-vi.db.part').existsSync(), isFalse);
  });
}
