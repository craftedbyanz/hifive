import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:sqlite3/sqlite3.dart';

import '../../domain/dictionary/entry.dart';
import '../../domain/dictionary/lookup.dart' show dictKey;
import '../../domain/repositories/dictionary_repository.dart';

/// Dictionary packs installed as SQLite files in [directory], one per pair
/// (`dictionary-en-vi.db`). A pack is reference data, not the learner's: it
/// is never synced and losing it only means downloading it again.
class SqliteDictionaryStore implements DictionaryStore {
  final String directory;
  SqliteDictionaryStore(this.directory);

  String _path(String pair) => '$directory/dictionary-$pair.db';

  @override
  Future<int?> version(String pair) async {
    final index = await open(pair);
    final v = index?.version;
    index?.close();
    return v;
  }

  @override
  Future<int?> detailsVersion(String pair) async {
    final index = await open(pair);
    final v = index?.detailsVersion;
    index?.close();
    return v;
  }

  @override
  Future<SqliteDictionaryIndex?> open(String pair) async {
    final file = File(_path(pair));
    if (!file.existsSync()) return null;
    try {
      return SqliteDictionaryIndex(
        sqlite3.open(file.path, mode: OpenMode.readOnly),
      );
    } on Object {
      return null;
    }
  }

  @override
  Future<void> install(DictionaryPackInfo pack, List<int> bytes) async {
    if (bytes.length != pack.bytes ||
        sha256.convert(bytes).toString() != pack.sha256) {
      throw const FormatException('The dictionary pack does not match.');
    }
    // The file is gzipped; a client that already inflated it hands over
    // the SQLite file itself.
    final raw = bytes.length > 2 && bytes[0] == 0x1f && bytes[1] == 0x8b
        ? gzip.decode(bytes)
        : bytes;
    Directory(directory).createSync(recursive: true);
    final part = File('${_path(pack.pair)}.part');
    await part.writeAsBytes(raw, flush: true);
    try {
      final db = sqlite3.open(part.path, mode: OpenMode.readOnly);
      try {
        final check = db.select('PRAGMA quick_check').first.values.first;
        final version = SqliteDictionaryIndex(db).version;
        if (check != 'ok' || version != pack.version) {
          throw const FormatException('The dictionary pack is damaged.');
        }
      } finally {
        db.close();
      }
      await part.rename(_path(pack.pair));
    } catch (_) {
      if (part.existsSync()) part.deleteSync();
      rethrow;
    }
  }
}

/// A pack written by vilex's `export`:
/// tables `entry`, `form`, `alt`, `meta` and the full-text table `vi_index`
/// over the meanings.
class SqliteDictionaryIndex implements DictionaryIndex {
  final Database _db;
  SqliteDictionaryIndex(this._db);

  /// The pack's version, from its `meta` table.
  int? get version {
    final rows = _db.select("SELECT value FROM meta WHERE key = 'version'");
    return rows.isEmpty ? null : int.tryParse(rows.first['value'] as String);
  }

  /// The export whose full entries the server holds: `meta.details_version`
  /// from pack 4 on, else the pack's own version.
  int? get detailsVersion {
    final rows = _db.select(
      "SELECT value FROM meta WHERE key = 'details_version'",
    );
    return rows.isEmpty ? version : int.tryParse(rows.first['value'] as String);
  }

  /// Whether the pack is Korean's, which pronounces words in Hangul and
  /// Revised Romanization (`hangul`, `rr`) and gives the hanja of
  /// Sino-Korean words with their Hán-Việt reading, instead of IPA.
  late final bool _korean = _db
      .select("SELECT 1 FROM pragma_table_info('entry') WHERE name = 'hangul'")
      .isNotEmpty;

  static const _common =
      'id, word, pos, pos_rank, level, rank, senses, en, ex, ex_vi, ex_src, needs';
  String get _columns =>
      _korean ? '$_common, hangul, rr, hanja, hanviet' : '$_common, uk, us';

  List<DictEntry> _entries(String where, List<Object?> args) => [
    for (final r in _db.select(
      'SELECT $_columns FROM entry WHERE $where',
      args,
    ))
      _entry(r),
  ];

  DictEntry _entry(Row r) {
    final senses = (jsonDecode(r['senses'] as String) as List)
        .cast<List<dynamic>>()
        .where((s) => (s.first as String).isNotEmpty)
        .map(
          (s) =>
              DictSense(s.first as String, s.skip(1).cast<String>().toList()),
        )
        .toList();
    final word = r['word'] as String;
    final pron = _korean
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
      hanja: _korean ? r['hanja'] as String : '',
      hanviet: _korean ? r['hanviet'] as String : '',
      senses: senses,
      definition: r['en'] as String,
      example: r['ex'] as String,
      exampleMeaning: r['ex_vi'] as String,
      exampleSource: r['ex_src'] as String,
      needsMeaning: r['needs'] == 1,
    );
  }

  @override
  Future<List<DictEntry>> entries(String key) async =>
      _entries('norm = ? ORDER BY id', [key]);

  @override
  Future<List<DictForm>> forms(String key) async => [
    for (final r in _db.select(
      'SELECT lemma, label, pos FROM form WHERE form = ?',
      [key],
    ))
      DictForm(r['lemma'] as String, r['label'] as String, r['pos'] as String),
  ];

  @override
  Future<List<String>> variants(String key) async => [
    for (final r in _db.select('SELECT canonical FROM alt WHERE variant = ?', [
      key,
    ]))
      r['canonical'] as String,
  ];

  @override
  Future<List<DictEntry>> startingWith(String key, {int limit = 8}) async =>
      _entries(
        'norm > ? AND norm < ? ORDER BY needs, coalesce(rank, 1000000000), '
        'length(norm) LIMIT ?',
        [key, '$key\u{FFFF}', limit],
      );

  @override
  Future<List<(String, int?)>> commonKeys(
    String first, {
    required int minLength,
    required int maxLength,
  }) async => [
    for (final r in _db.select(
      'SELECT norm, min(rank) AS rank FROM entry WHERE norm >= ? AND norm < ? '
      'AND length(norm) BETWEEN ? AND ? AND instr(norm, \' \') = 0 '
      'AND (level IS NOT NULL OR rank <= 30000) GROUP BY norm',
      [first, '$first\u{FFFF}', minLength, maxLength],
    ))
      (r['norm'] as String, r['rank'] as int?),
  ];

  @override
  Future<List<DictEntry>> withMeaning(String text, {int limit = 60}) async {
    final phrase = '"${text.replaceAll('"', ' ').trim()}"';
    final ids = [
      for (final r in _db.select(
        'SELECT rowid FROM vi_index WHERE vi_index MATCH ? LIMIT 400',
        [phrase],
      ))
        r['rowid'] as int,
    ];
    if (ids.isEmpty) return const [];
    return _entries(
      'id IN (${ids.join(',')}) ORDER BY level IS NULL, '
      'coalesce(rank, 1000000000) LIMIT ?',
      [limit],
    );
  }

  @override
  Future<List<DictEntry>> phrasesWith(String key, {int limit = 12}) async {
    if (key.isEmpty || key.contains(' ')) return const [];
    final found = _entries(
      '(norm LIKE ? OR norm LIKE ? OR norm LIKE ?) AND needs = 0 '
      'ORDER BY norm NOT LIKE ?, coalesce(rank, 1000000000), length(norm) '
      'LIMIT ?',
      ['$key %', '% $key', '% $key %', '$key %', limit * 3],
    );
    // One entry a phrase: *look-out* and *look out* share a key, and a
    // phrase may be listed under several parts of speech.
    final seen = <String>{};
    return [
      for (final e in found)
        if (seen.add(dictKey(e.word))) e,
    ].take(limit).toList();
  }

  @override
  Future<List<(DictEntry, int)>> onTopic(String topic) async {
    final has = _db.select(
      "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'topic'",
    );
    if (has.isEmpty) return const [];
    return [
      for (final r in _db.select(
        'SELECT ${_columns.split(', ').map((c) => 'e.$c').join(', ')}, t.sense '
        'FROM topic t JOIN entry e ON e.id = t.entry WHERE t.topic = ? '
        'ORDER BY e.id, t.sense',
        [topic],
      ))
        (_entry(r), r['sense'] as int),
    ];
  }

  @override
  Future<List<DictEntry>> similar(
    String partOfSpeech, {
    int? rank,
    int limit = 30,
  }) async => _entries(
    "pos = ? AND needs = 0 AND instr(norm, ' ') = 0 AND rank IS NOT NULL "
    'ORDER BY abs(rank - ?) LIMIT ?',
    [partOfSpeech, rank ?? 0, limit],
  );

  @override
  Future<List<DictEntry>> withExamples({
    String? level,
    String? topic,
    int limit = 40,
  }) async {
    final hasTopic =
        topic != null &&
        _db
            .select(
              "SELECT 1 FROM sqlite_master WHERE type = 'table' AND name = 'topic'",
            )
            .isNotEmpty;
    if (topic != null && !hasTopic) return const [];
    return _entries(
      "ex <> '' AND ex_vi <> ''"
      '${level != null ? ' AND level = ?' : ''}'
      '${topic != null ? ' AND id IN (SELECT entry FROM topic WHERE topic = ?)' : ''}'
      ' ORDER BY random() LIMIT ?',
      [?level, ?topic, limit],
    );
  }

  @override
  void close() => _db.close();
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
