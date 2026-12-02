import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/dictation/recorded.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:sqlite3/sqlite3.dart';

/// A gzipped pack with vilex `dictation`'s schema: one course, two
/// sections, three lessons.
List<int> pack(Directory dir, {int version = 1}) {
  final path = '${dir.path}/build.sqlite';
  final db = sqlite3.open(path)
    ..execute('''
CREATE TABLE meta(key TEXT PRIMARY KEY, value TEXT NOT NULL);
CREATE TABLE course(id INTEGER PRIMARY KEY, slug TEXT NOT NULL, title TEXT NOT NULL, lessons INTEGER NOT NULL);
CREATE TABLE section(id INTEGER PRIMARY KEY, course INTEGER NOT NULL, sort INTEGER NOT NULL, title TEXT NOT NULL);
CREATE TABLE lesson(id INTEGER PRIMARY KEY, section INTEGER NOT NULL, sort INTEGER NOT NULL, title TEXT NOT NULL,
  level TEXT, ms INTEGER NOT NULL, sentences INTEGER NOT NULL, words INTEGER NOT NULL,
  audio TEXT NOT NULL, bytes INTEGER NOT NULL, sha256 TEXT NOT NULL);
CREATE TABLE sentence(lesson INTEGER NOT NULL, idx INTEGER NOT NULL, start INTEGER NOT NULL, end INTEGER NOT NULL,
  text TEXT NOT NULL, PRIMARY KEY (lesson, idx)) WITHOUT ROWID;
INSERT INTO meta VALUES ('version', '$version');
INSERT INTO course VALUES (1, 'toeic', 'Toeic', 3);
INSERT INTO section VALUES (1, 1, 2, 'Practice Test 2'), (2, 1, 1, 'Practice Test 1');
INSERT INTO lesson VALUES
  (20, 1, 1, 'Conversation 20', 'B1', 9000, 1, 3, 'dictation/en/20.aaaaaaaaaaaa.m4a', 3, 'x'),
  (12, 2, 2, 'Conversation 2', 'A2', 9000, 2, 7, 'dictation/en/12.bbbbbbbbbbbb.m4a', 3, 'x'),
  (11, 2, 1, 'Conversation 1', NULL, 9000, 1, 3, 'dictation/en/11.cccccccccccc.m4a', 3, 'x');
INSERT INTO sentence VALUES (12, 1, 1180, 9000, 'I need a big house.'), (12, 0, 130, 1180, 'Hi Amanda.');
''');
  db.close();
  final bytes = gzip.encode(File(path).readAsBytesSync());
  File(path).deleteSync();
  return bytes;
}

DictionaryPackInfo info(List<int> bytes, {int version = 1}) =>
    DictionaryPackInfo(
      pair: 'en',
      version: version,
      path: 'dictation/en/$version.sqlite.gz',
      bytes: bytes.length,
      sha256: sha256.convert(bytes).toString(),
    );

RecordedLesson lesson(int id, List<int> audio) => RecordedLesson(
  id: id,
  title: 'L$id',
  section: 'S',
  ms: 1000,
  sentences: 1,
  audio: 'dictation/en/$id.${'a' * 12}.m4a',
  bytes: audio.length,
  sha256: sha256.convert(audio).toString(),
);

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('recorded'));
  tearDown(() => dir.deleteSync(recursive: true));

  test('installs a checked pack and reads courses, lessons and sentences in '
      'order', () async {
    final store = SqliteRecordedStore(dir.path);
    expect(await store.open('en'), isNull);
    final bytes = pack(dir);
    await store.install(info(bytes), bytes);
    final index = (await store.open('en'))!;
    expect(index.version, 1);
    final courses = await index.courses();
    expect(courses.single.slug, 'toeic');
    expect(courses.single.lessons, 3);
    final lessons = await index.lessons(1);
    // Section order first, then lesson order.
    expect(lessons.map((l) => l.id), [11, 12, 20]);
    expect(lessons.first.section, 'Practice Test 1');
    expect(lessons.first.level, isNull);
    expect(lessons[1].file, '12.bbbbbbbbbbbb.m4a');
    final sentences = await index.sentences(12);
    expect(sentences.map((s) => (s.text, s.start, s.end)), [
      ('Hi Amanda.', 130, 1180),
      ('I need a big house.', 1180, 9000),
    ]);
    index.close();
  });

  test(
    'refuses a pack that does not match and keeps the installed one',
    () async {
      final store = SqliteRecordedStore(dir.path);
      final good = pack(dir);
      await store.install(info(good), good);
      final newer = pack(dir, version: 2);
      await expectLater(
        store.install(info(good, version: 2), newer),
        throwsFormatException,
      );
      final index = (await store.open('en'))!;
      expect(index.version, 1);
      index.close();
    },
  );

  test('keeps checked audio, and drops the least recently played past the '
      'cap', () async {
    final store = SqliteRecordedStore(dir.path, cap: 10);
    final a = lesson(1, List.filled(6, 1)), b = lesson(2, List.filled(6, 2));
    await expectLater(
      store.saveAudio(a, List.filled(6, 9)),
      throwsFormatException,
    );
    expect(await store.audioFile(a), isNull);
    final path = await store.saveAudio(a, List.filled(6, 1));
    expect(await store.audioFile(a), path);
    File(path).setLastModifiedSync(DateTime(2020));
    // b doesn't fit beside a, which was played longest ago.
    await store.saveAudio(b, List.filled(6, 2));
    expect(await store.downloaded(), {b.file});
    expect(await store.audioBytes(), 6);
    await store.clearAudio();
    expect(await store.downloaded(), isEmpty);
  });
}
