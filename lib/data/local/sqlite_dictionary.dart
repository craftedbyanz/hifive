import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:crypto/crypto.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../domain/dictionary/entry.dart';
import '../../domain/dictionary/lookup.dart' show dictKey;
import '../../domain/repositories/dictionary_repository.dart';

/// Dictionary packs installed as SQLite files in [directory], one per pair
/// (`dictionary-en-vi.db`). A pack is reference data, not the learner's: it
/// is never synced and losing it only means downloading it again.
///
/// With [background] (the app), an open pack answers on an isolate of its
/// own and a pack is checked and inflated on another, so a lookup or a
/// download never holds up a frame. Without it everything runs here, as
/// widget tests need.
class SqliteDictionaryStore implements DictionaryStore {
  final String directory;
  final bool background;
  SqliteDictionaryStore(this.directory, {this.background = false});

  String _path(String pair) => '$directory/dictionary-$pair.db';

  /// Reads the pack's `meta` here: one small row, no need for an isolate.
  T? _meta<T>(String pair, T? Function(Database db) read) {
    final file = File(_path(pair));
    if (!file.existsSync()) return null;
    try {
      final db = sqlite3.open(file.path, mode: OpenMode.readOnly);
      try {
        return read(db);
      } finally {
        db.close();
      }
    } on Object {
      return null;
    }
  }

  @override
  Future<int?> version(String pair) async =>
      _meta(pair, SqliteDictionaryIndex.versionOf);

  @override
  Future<int?> detailsVersion(String pair) async =>
      _meta(pair, SqliteDictionaryIndex.detailsVersionOf);

  @override
  Future<SqliteDictionaryIndex?> open(String pair) async {
    final file = File(_path(pair));
    if (!file.existsSync()) return null;
    try {
      if (background) {
        return SqliteDictionaryIndex._(await _PackWorker.spawn(file.path));
      }
      return SqliteDictionaryIndex(
        sqlite3.open(file.path, mode: OpenMode.readOnly),
      );
    } on Object {
      return null;
    }
  }

  @override
  Future<void> install(DictionaryPackInfo pack, List<int> bytes) async {
    final part = '${_path(pack.pair)}.part';
    Directory(directory).createSync(recursive: true);
    try {
      if (background) {
        await Isolate.run(() => _writeChecked(pack, bytes, part));
      } else {
        _writeChecked(pack, bytes, part);
      }
      await File(part).rename(_path(pack.pair));
    } catch (_) {
      final file = File(part);
      if (file.existsSync()) file.deleteSync();
      rethrow;
    }
  }

  /// Checks [bytes] against [pack], inflates them to [part] and checks the
  /// SQLite file there. The slow part of an install: tens of megabytes.
  static void _writeChecked(
    DictionaryPackInfo pack,
    List<int> bytes,
    String part,
  ) {
    if (bytes.length != pack.bytes ||
        sha256.convert(bytes).toString() != pack.sha256) {
      throw const FormatException('The dictionary pack does not match.');
    }
    // The file is gzipped; a client that already inflated it hands over
    // the SQLite file itself.
    final raw = bytes.length > 2 && bytes[0] == 0x1f && bytes[1] == 0x8b
        ? gzip.decode(bytes)
        : bytes;
    File(part).writeAsBytesSync(raw, flush: true);
    final db = sqlite3.open(part, mode: OpenMode.readOnly);
    try {
      final check = db.select('PRAGMA quick_check').first.values.first;
      if (check != 'ok' ||
          SqliteDictionaryIndex.versionOf(db) != pack.version) {
        throw const FormatException('The dictionary pack is damaged.');
      }
    } finally {
      db.close();
    }
  }
}

/// A query on an open pack: a static function, so it can be sent to the
/// pack's isolate, and its arguments.
typedef _Query<T> = T Function(Database db, List<Object?> args);

/// Where a pack's queries run.
abstract interface class _PackRunner {
  Future<T> run<T>(_Query<T> query, List<Object?> args);
  void close();
}

/// Runs queries on this isolate.
class _Here implements _PackRunner {
  final Database _db;
  _Here(this._db);

  @override
  Future<T> run<T>(_Query<T> query, List<Object?> args) =>
      Future.sync(() => query(_db, args));

  @override
  void close() => _db.close();
}

/// Runs queries on an isolate that keeps the pack open: a lookup over tens
/// of thousands of rows (phrases, similar words, random examples) takes
/// milliseconds that a frame doesn't have.
class _PackWorker implements _PackRunner {
  final SendPort _commands;
  final ReceivePort _replies;
  final _waiting = <int, Completer<Object?>>{};
  var _next = 0;
  var _closed = false;

  _PackWorker._(this._commands, this._replies) {
    _replies.listen(_reply);
  }

  static Future<_PackWorker> spawn(String path) async {
    final first = ReceivePort();
    final started = Completer<SendPort>();
    late final StreamSubscription<Object?> sub;
    final replies = ReceivePort();
    sub = first.listen((m) {
      if (m is SendPort) {
        started.complete(m);
      } else {
        started.completeError(StateError('$m'));
      }
    });
    try {
      await Isolate.spawn(_main, (path, first.sendPort, replies.sendPort));
      return _PackWorker._(await started.future, replies);
    } catch (_) {
      replies.close();
      rethrow;
    } finally {
      await sub.cancel();
      first.close();
    }
  }

  static void _main((String, SendPort, SendPort) start) {
    final (path, started, replies) = start;
    final Database db;
    try {
      db = sqlite3.open(path, mode: OpenMode.readOnly);
    } on Object catch (e) {
      started.send('$e');
      return;
    }
    final commands = ReceivePort();
    started.send(commands.sendPort);
    commands.listen((m) {
      if (m == null) {
        db.close();
        commands.close();
        return;
      }
      final (id, query, args) = m as (int, _Query<Object?>, List<Object?>);
      try {
        replies.send((id, query(db, args), null));
      } on Object catch (e) {
        replies.send((id, null, '$e'));
      }
    });
  }

  void _reply(Object? m) {
    final (id, result, error) = m! as (int, Object?, String?);
    final done = _waiting.remove(id);
    if (done == null) return;
    error == null
        ? done.complete(result)
        : done.completeError(StateError(error));
  }

  @override
  Future<T> run<T>(_Query<T> query, List<Object?> args) async {
    if (_closed) throw StateError('The dictionary pack is closed.');
    final id = _next++;
    final done = _waiting[id] = Completer<Object?>();
    _commands.send((id, query, args));
    return await done.future as T;
  }

  @override
  void close() {
    if (_closed) return;
    _closed = true;
    _commands.send(null);
    _replies.close();
    for (final w in _waiting.values) {
      w.completeError(StateError('The dictionary pack is closed.'));
    }
    _waiting.clear();
  }
}

/// A pack written by vilex's `export`:
/// tables `entry`, `form`, `alt`, `meta` and the full-text table `vi_index`
/// over the meanings.
class SqliteDictionaryIndex implements DictionaryIndex {
  final _PackRunner _runner;
  SqliteDictionaryIndex(Database db) : _runner = _Here(db);
  SqliteDictionaryIndex._(this._runner);

  /// The pack's version, from its `meta` table.
  static int? versionOf(Database db) {
    final rows = db.select("SELECT value FROM meta WHERE key = 'version'");
    return rows.isEmpty ? null : int.tryParse(rows.first['value'] as String);
  }

  /// The export whose full entries the server holds: `meta.details_version`
  /// from pack 4 on, else the pack's own version.
  static int? detailsVersionOf(Database db) {
    final rows = db.select(
      "SELECT value FROM meta WHERE key = 'details_version'",
    );
    return rows.isEmpty
        ? versionOf(db)
        : int.tryParse(rows.first['value'] as String);
  }

  /// Whether the pack is Korean's, which pronounces words in Hangul and
  /// Revised Romanization (`hangul`, `rr`) and gives the hanja of
  /// Sino-Korean words with their Hán-Việt reading, instead of IPA. Kept
  /// per open pack, on the isolate that reads it.
  static final _korean = Expando<bool>();
  static bool _isKorean(Database db) => _korean[db] ??= db
      .select("SELECT 1 FROM pragma_table_info('entry') WHERE name = 'hangul'")
      .isNotEmpty;

  static const _common =
      'id, word, pos, pos_rank, level, rank, senses, en, ex, ex_vi, ex_src, needs';
  static String _columns(Database db) => _isKorean(db)
      ? '$_common, hangul, rr, hanja, hanviet'
      : '$_common, uk, us';

  static List<DictEntry> _entries(
    Database db,
    String where,
    List<Object?> args,
  ) => [
    for (final r in db.select(
      'SELECT ${_columns(db)} FROM entry WHERE $where',
      args,
    ))
      _entry(db, r),
  ];

  static DictEntry _entry(Database db, Row r) {
    final korean = _isKorean(db);
    final senses = (jsonDecode(r['senses'] as String) as List)
        .cast<List<dynamic>>()
        .where((s) => (s.first as String).isNotEmpty)
        .map(
          (s) =>
              DictSense(s.first as String, s.skip(1).cast<String>().toList()),
        )
        .toList();
    final word = r['word'] as String;
    final pron = korean
        ? koreanPronunciation(word, r['hangul'] as String, r['rr'] as String)
        : null;
    return DictEntry(
      id: 'pack:${r['id']}',
      word: word,
      partOfSpeech: r['pos'] as String,
      posRank: r['pos_rank'] as int,
      level: r['level'] as String?,
      rank: r['rank'] as int?,
      uk: pron ?? r['uk'] as String,
      us: pron ?? r['us'] as String,
      hanja: korean ? r['hanja'] as String : '',
      hanviet: korean ? r['hanviet'] as String : '',
      senses: senses,
      definition: r['en'] as String,
      example: r['ex'] as String,
      exampleMeaning: r['ex_vi'] as String,
      exampleSource: r['ex_src'] as String,
      needsMeaning: r['needs'] == 1,
    );
  }

  @override
  Future<List<DictEntry>> entries(String key) => _runner.run(_entriesOf, [key]);
  static List<DictEntry> _entriesOf(Database db, List<Object?> a) =>
      _entries(db, 'norm = ? ORDER BY id', a);

  @override
  Future<List<DictForm>> forms(String key) => _runner.run(_formsOf, [key]);
  static List<DictForm> _formsOf(Database db, List<Object?> a) => [
    for (final r in db.select(
      'SELECT lemma, label, pos FROM form WHERE form = ?',
      a,
    ))
      DictForm(r['lemma'] as String, r['label'] as String, r['pos'] as String),
  ];

  @override
  Future<List<String>> variants(String key) => _runner.run(_variantsOf, [key]);
  static List<String> _variantsOf(Database db, List<Object?> a) => [
    for (final r in db.select('SELECT canonical FROM alt WHERE variant = ?', a))
      r['canonical'] as String,
  ];

  @override
  Future<List<DictEntry>> startingWith(String key, {int limit = 8}) =>
      _runner.run(_startingWith, [key, '$key\u{FFFF}', limit]);
  static List<DictEntry> _startingWith(Database db, List<Object?> a) =>
      _entries(
        db,
        'norm > ? AND norm < ? ORDER BY needs, coalesce(rank, 1000000000), '
        'length(norm) LIMIT ?',
        a,
      );

  @override
  Future<List<(String, int?)>> commonKeys(
    String first, {
    required int minLength,
    required int maxLength,
  }) =>
      _runner.run(_commonKeys, [first, '$first\u{FFFF}', minLength, maxLength]);
  static List<(String, int?)> _commonKeys(Database db, List<Object?> a) => [
    for (final r in db.select(
      'SELECT norm, min(rank) AS rank FROM entry WHERE norm >= ? AND norm < ? '
      'AND length(norm) BETWEEN ? AND ? AND instr(norm, \' \') = 0 '
      'AND (level IS NOT NULL OR rank <= 30000) GROUP BY norm',
      a,
    ))
      (r['norm'] as String, r['rank'] as int?),
  ];

  @override
  Future<List<DictEntry>> withMeaning(String text, {int limit = 60}) => _runner
      .run(_withMeaning, ['"${text.replaceAll('"', ' ').trim()}"', limit]);
  static List<DictEntry> _withMeaning(Database db, List<Object?> a) {
    final ids = [
      for (final r in db.select(
        'SELECT rowid FROM vi_index WHERE vi_index MATCH ? LIMIT 400',
        [a[0]],
      ))
        r['rowid'] as int,
    ];
    if (ids.isEmpty) return const [];
    return _entries(
      db,
      'id IN (${ids.join(',')}) ORDER BY level IS NULL, '
      'coalesce(rank, 1000000000) LIMIT ?',
      [a[1]],
    );
  }

  @override
  Future<List<DictEntry>> phrasesWith(String key, {int limit = 12}) async {
    if (key.isEmpty || key.contains(' ')) return const [];
    final found = await _runner.run(_phrasesWith, [
      '$key %',
      '% $key',
      '% $key %',
      '$key %',
      limit * 3,
    ]);
    // One entry a phrase: *look-out* and *look out* share a key, and a
    // phrase may be listed under several parts of speech.
    final seen = <String>{};
    return [
      for (final e in found)
        if (seen.add(dictKey(e.word))) e,
    ].take(limit).toList();
  }

  static List<DictEntry> _phrasesWith(Database db, List<Object?> a) => _entries(
    db,
    '(norm LIKE ? OR norm LIKE ? OR norm LIKE ?) AND needs = 0 '
    'ORDER BY norm NOT LIKE ?, coalesce(rank, 1000000000), length(norm) '
    'LIMIT ?',
    a,
  );

  @override
  Future<List<(DictEntry, int)>> onTopic(String topic) =>
      _runner.run(_onTopic, [topic]);
  static List<(DictEntry, int)> _onTopic(Database db, List<Object?> a) {
    if (!_hasTopics(db)) return const [];
    return [
      for (final r in db.select(
        'SELECT ${_columns(db).split(', ').map((c) => 'e.$c').join(', ')}, '
        't.sense FROM topic t JOIN entry e ON e.id = t.entry '
        'WHERE t.topic = ? ORDER BY e.id, t.sense',
        a,
      ))
        (_entry(db, r), r['sense'] as int),
    ];
  }

  static bool _hasTopics(Database db) => db
      .select(
        "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'topic'",
      )
      .isNotEmpty;

  @override
  Future<List<DictEntry>> similar(
    String partOfSpeech, {
    int? rank,
    int limit = 30,
  }) => _runner.run(_similar, [partOfSpeech, rank ?? 0, limit]);
  static List<DictEntry> _similar(Database db, List<Object?> a) => _entries(
    db,
    "pos = ? AND needs = 0 AND instr(norm, ' ') = 0 AND rank IS NOT NULL "
    'ORDER BY abs(rank - ?) LIMIT ?',
    a,
  );

  @override
  Future<List<DictEntry>> withExamples({
    String? level,
    String? topic,
    int limit = 40,
  }) => _runner.run(_withExamples, [level, topic, limit]);
  static List<DictEntry> _withExamples(Database db, List<Object?> a) {
    final [level as String?, topic as String?, limit as int] = a;
    if (topic != null && !_hasTopics(db)) return const [];
    return _entries(
      db,
      "ex <> '' AND ex_vi <> ''"
      '${level != null ? ' AND level = ?' : ''}'
      '${topic != null ? ' AND id IN (SELECT entry FROM topic WHERE topic = ?)' : ''}'
      ' ORDER BY random() LIMIT ?',
      [?level, ?topic, limit],
    );
  }

  @override
  void close() => _runner.close();
}

/// How a Korean word is said, for a card: krdict's standard pronunciation
/// in brackets when it differs from the spelling, then its romanization
/// (학교: `[학꾜] hakgyo`, 가다: `gada`).
String koreanPronunciation(String word, String hangul, String rr) {
  final said = hangul.replaceAll('ː', '');
  if (hangul.isEmpty || said == word) return rr;
  return rr.isEmpty ? '[$hangul]' : '[$hangul] $rr';
}

/// [DictionaryDetailCache] in `dictionary-details.db` beside the packs: one
/// row per pair and key, the body as the Worker sent it. Losing it only
/// means asking the server again.
class SqliteDictionaryDetailCache implements DictionaryDetailCache {
  final String directory;
  SqliteDictionaryDetailCache(this.directory);

  Database? _db;

  Database _open() => _db ??= () {
    Directory(directory).createSync(recursive: true);
    final db = sqlite3.open('$directory/dictionary-details.db');
    db.execute(
      'CREATE TABLE IF NOT EXISTS detail(pair TEXT NOT NULL, key TEXT NOT NULL, '
      'version INTEGER NOT NULL, body TEXT NOT NULL, PRIMARY KEY (pair, key)) '
      'WITHOUT ROWID',
    );
    return db;
  }();

  @override
  Future<DictionaryDetailBody?> read(String pair, String key) async {
    final rows = _open().select(
      'SELECT version, body FROM detail WHERE pair = ? AND key = ?',
      [pair, key],
    );
    if (rows.isEmpty) return null;
    return DictionaryDetailBody(
      rows.first['version'] as int,
      rows.first['body'] as String,
    );
  }

  @override
  Future<void> write(
    String pair,
    Map<String, DictionaryDetailBody> bodies,
  ) async {
    final db = _open();
    final put = db.prepare(
      'INSERT OR REPLACE INTO detail(pair, key, version, body) VALUES(?,?,?,?)',
    );
    try {
      db.execute('BEGIN');
      for (final MapEntry(:key, :value) in bodies.entries) {
        put.execute([pair, key, value.version, value.json]);
      }
      db.execute('COMMIT');
    } catch (_) {
      db.execute('ROLLBACK');
      rethrow;
    } finally {
      put.close();
    }
  }
}
