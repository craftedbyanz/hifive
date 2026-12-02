import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../domain/dictation/dictation.dart';
import '../../domain/dictation/recorded.dart';
import '../../domain/repositories/repositories.dart';

/// Recorded dictation packs installed as SQLite files in [directory], one
/// per language (`dictation-en.db`), and lesson audio in
/// `dictation-audio/`, kept under [cap] bytes by deleting what was least
/// recently played. Reference data: never synced.
class SqliteRecordedStore implements RecordedStore {
  final String directory;
  final int cap;
  SqliteRecordedStore(this.directory, {this.cap = 300 * 1000 * 1000});

  String _path(String lang) => '$directory/dictation-$lang.db';
  Directory get _audio => Directory('$directory/dictation-audio');

  @override
  Future<SqliteRecordedIndex?> open(String lang) async {
    final file = File(_path(lang));
    if (!file.existsSync()) return null;
    try {
      return SqliteRecordedIndex(
        sqlite3.open(file.path, mode: OpenMode.readOnly),
      );
    } on Object {
      return null;
    }
  }

  @override
  Future<void> install(DictionaryPackInfo pack, List<int> bytes) async {
    Directory(directory).createSync(recursive: true);
    final part = '${_path(pack.pair)}.part';
    try {
      // Checking and inflating megabytes would hold up frames here.
      await Isolate.run(() => _writeChecked(pack, bytes, part));
      await File(part).rename(_path(pack.pair));
    } catch (_) {
      final file = File(part);
      if (file.existsSync()) file.deleteSync();
      rethrow;
    }
  }

  static void _writeChecked(
    DictionaryPackInfo pack,
    List<int> bytes,
    String part,
  ) {
    if (bytes.length != pack.bytes ||
        sha256.convert(bytes).toString() != pack.sha256) {
      throw const FormatException('The dictation pack does not match.');
    }
    final raw = bytes.length > 2 && bytes[0] == 0x1f && bytes[1] == 0x8b
        ? gzip.decode(bytes)
        : bytes;
    File(part).writeAsBytesSync(raw, flush: true);
    final db = sqlite3.open(part, mode: OpenMode.readOnly);
    try {
      final check = db.select('PRAGMA quick_check').first.values.first;
      if (check != 'ok' || SqliteRecordedIndex(db).version != pack.version) {
        throw const FormatException('The dictation pack is damaged.');
      }
    } finally {
      db.close();
    }
  }

  @override
  Future<String?> audioFile(RecordedLesson lesson) async {
    final file = File('${_audio.path}/${lesson.file}');
    if (!file.existsSync()) return null;
    // Played now: the last to go when space is needed.
    try {
      file.setLastModifiedSync(DateTime.now());
    } on Object {
      // Only the order of eviction suffers.
    }
    return file.path;
  }

  @override
  Future<String> saveAudio(RecordedLesson lesson, List<int> bytes) async {
    final expected = lesson.sha256;
    if (bytes.length != lesson.bytes ||
        await Isolate.run(() => sha256.convert(bytes).toString()) != expected) {
      throw const FormatException('The lesson audio does not match.');
    }
    _audio.createSync(recursive: true);
    final file = File('${_audio.path}/${lesson.file}');
    final part = File('${file.path}.part');
    await part.writeAsBytes(bytes, flush: true);
    await part.rename(file.path);
    _evict(keep: file.path);
    return file.path;
  }

  /// Deletes the least recently played files until the audio fits [cap];
  /// [keep] stays whatever its size.
  void _evict({required String keep}) {
    final files = _files()
      ..sort((a, b) => a.lastModifiedSync().compareTo(b.lastModifiedSync()));
    var total = files.fold<int>(0, (n, f) => n + f.lengthSync());
    for (final f in files) {
      if (total <= cap) break;
      if (f.path == keep) continue;
      total -= f.lengthSync();
      f.deleteSync();
    }
  }

  List<File> _files() => _audio.existsSync()
      ? [
          for (final e in _audio.listSync())
            if (e is File && e.path.endsWith('.m4a')) e,
        ]
      : [];

  @override
  Future<Set<String>> downloaded() async => {
    for (final f in _files()) f.uri.pathSegments.last,
  };

  @override
  Future<int> audioBytes() async =>
      _files().fold<int>(0, (n, f) => n + f.lengthSync());

  @override
  Future<void> clearAudio() async {
    if (_audio.existsSync()) _audio.deleteSync(recursive: true);
  }
}

/// The lessons in one installed pack (vilex's `dictation`).
class SqliteRecordedIndex implements RecordedIndex {
  final Database _db;
  SqliteRecordedIndex(this._db);

  @override
  int get version =>
      int.tryParse(
        _db
                    .select("SELECT value FROM meta WHERE key = 'version'")
                    .firstOrNull?['value']
                as String? ??
            '',
      ) ??
      0;

  @override
  Future<List<RecordedCourse>> courses() async => [
    for (final r in _db.select(
      'SELECT id, slug, title, lessons FROM course ORDER BY id',
    ))
      RecordedCourse(
        id: r['id'] as int,
        slug: r['slug'] as String,
        title: r['title'] as String,
        lessons: r['lessons'] as int,
      ),
  ];

  static const _lessonColumns =
      'SELECT l.id, l.sort, l.title, l.level, l.ms, l.sentences, l.audio, '
      'l.bytes, l.sha256, s.title AS section FROM lesson l '
      'JOIN section s ON s.id = l.section ';

  static RecordedLesson _lesson(Row r) => RecordedLesson(
    id: r['id'] as int,
    sort: r['sort'] as int,
    title: r['title'] as String,
    section: r['section'] as String,
    level: r['level'] as String?,
    ms: r['ms'] as int,
    sentences: r['sentences'] as int,
    audio: r['audio'] as String,
    bytes: r['bytes'] as int,
    sha256: r['sha256'] as String,
  );

  @override
  Future<List<RecordedLesson>> lessons(int course) async => [
    for (final r in _db.select(
      '${_lessonColumns}WHERE s.course = ? ORDER BY s.sort, s.id, l.sort, l.id',
      [course],
    ))
      _lesson(r),
  ];

  @override
  Future<RecordedLesson?> lesson(int id) async {
    final rows = _db.select('${_lessonColumns}WHERE l.id = ?', [id]);
    return rows.isEmpty ? null : _lesson(rows.first);
  }

  @override
  Future<List<DictationSentence>> sentences(int lesson) async => [
    for (final r in _db.select(
      'SELECT start, "end", text FROM sentence WHERE lesson = ? ORDER BY idx',
      [lesson],
    ))
      DictationSentence(
        r['text'] as String,
        start: r['start'] as int,
        end: r['end'] as int,
      ),
  ];

  @override
  void close() => _db.close();
}
