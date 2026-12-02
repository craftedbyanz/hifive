import '../dictionary/entry.dart';

/// An inflection link: the typed form is the [label] form of [lemma] as
/// [partOfSpeech] (*went* → *go*, `past`, `VERB`).
class DictForm {
  final String lemma, label, partOfSpeech;
  const DictForm(this.lemma, this.label, this.partOfSpeech);
}

/// A dictionary pack the server offers (`/v1/catalog/manifest`).
class DictionaryPackInfo {
  /// Studied language and explanation language, as `en-vi`.
  final String pair;
  final int version;

  /// The pack's path under `/v1/catalog/`.
  final String path;
  final int bytes;

  /// Hex SHA-256 of the gzipped file.
  final String sha256;
  const DictionaryPackInfo({
    required this.pair,
    required this.version,
    required this.path,
    required this.bytes,
    required this.sha256,
  });
}

/// A searchable word list: the installed pack, or hifive's own decks. Keys
/// are lower-case with spaces for hyphens (`dictKey`).
abstract interface class DictionaryIndex {
  /// Entries whose key is [key].
  Future<List<DictEntry>> entries(String key);

  /// What [key] is an inflection of.
  Future<List<DictForm>> forms(String key);

  /// Keys [key] is another spelling of.
  Future<List<String>> variants(String key);

  /// Entries whose key starts with [key], most frequent first.
  Future<List<DictEntry>> startingWith(String key, {int limit = 8});

  /// Keys of common words that start with [first] and have a length in
  /// [minLength]..[maxLength], with their frequency rank: spelling
  /// correction candidates.
  Future<List<(String, int?)>> commonKeys(
    String first, {
    required int minLength,
    required int maxLength,
  });

  /// Entries whose Vietnamese meaning contains [text], diacritics optional.
  Future<List<DictEntry>> withMeaning(String text, {int limit = 60});

  /// Phrases holding the word [key] (*look after*, *take a look* for
  /// *look*): those starting with it first, then the most frequent.
  Future<List<DictEntry>> phrasesWith(String key, {int limit = 12});

  /// Every meaning tagged with [topic] (one of `dictTopics`): its entry and
  /// its place in the entry's senses. Empty for a pack without topics.
  Future<List<(DictEntry, int)>> onTopic(String topic);

  /// Single words of [partOfSpeech] with a meaning, the most like a word of
  /// frequency rank [rank] (most frequent first when null): the other
  /// answers of a "Chọn từ" question.
  Future<List<DictEntry>> similar(
    String partOfSpeech, {
    int? rank,
    int limit = 30,
  });

  /// Entries whose example has a Vietnamese translation, at [level] and
  /// on [topic] when given, in random order: the sentences of a "Nghe –
  /// Chép" lesson.
  Future<List<DictEntry>> withExamples({
    String? level,
    String? topic,
    int limit = 40,
  });

  /// Releases the index; it is not used afterwards.
  void close();
}

/// Where dictionary packs come from: the Worker.
abstract interface class DictionaryPacks {
  /// The newest pack for [pair], or null when the server has none.
  Future<DictionaryPackInfo?> latest(String pair);

  /// The gzipped pack.
  Future<List<int>> download(DictionaryPackInfo pack);
}

/// The installed packs on the device.
abstract interface class DictionaryStore {
  /// The installed version of [pair], or null.
  Future<int?> version(String pair);

  /// The export whose full entries the server holds for the installed pack
  /// of [pair] (it can be older than the pack), or null.
  Future<int?> detailsVersion(String pair);

  /// The installed pack for [pair], or null when none is installed or it
  /// cannot be read.
  Future<DictionaryIndex?> open(String pair);

  /// Checks [bytes] against [pack] and installs them in place of the
  /// current pack. Throws, and keeps the current pack, when they don't match.
  Future<void> install(DictionaryPackInfo pack, List<int> bytes);
}

/// One key's full entries as the server sent them: the JSON list of
/// entries ([DictDetail.listFromJson]) and the export version it is from.
class DictionaryDetailBody {
  final int version;
  final String json;
  const DictionaryDetailBody(this.version, this.json);
}

/// Why full entries couldn't be fetched.
enum DictionaryDetailError { unauthorized, dailyLimit, unavailable }

class DictionaryDetailException implements Exception {
  final DictionaryDetailError error;
  const DictionaryDetailException(this.error);
  @override
  String toString() => 'DictionaryDetailException($error)';
}

/// The server's full dictionary entries (`/v1/dictionary/<pair>`), which
/// only signed-in learners may read, a limited number a day.
abstract interface class DictionaryDetails {
  /// The entries for [keys] in [pair], by key; a key the server doesn't
  /// have is missing. Throws [DictionaryDetailException].
  Future<Map<String, DictionaryDetailBody>> fetch({
    required String pair,
    required List<String> keys,
    required String idToken,
  });

  /// Tells the server [queries] found nothing in pack [version] of [pair]
  /// (`/v1/dictionary/<pair>/misses`), so a later pack can add them.
  /// Throws [DictionaryDetailException].
  Future<void> reportMisses({
    required String pair,
    required int version,
    required List<String> queries,
    required String idToken,
  });
}

/// Full entries kept on the device once fetched, so a word opened before
/// opens again offline. Reference data like the pack: never synced.
abstract interface class DictionaryDetailCache {
  /// What is kept for [key] in [pair], or null.
  Future<DictionaryDetailBody?> read(String pair, String key);

  /// Keeps [bodies] (by key) in place of what was kept for them.
  Future<void> write(String pair, Map<String, DictionaryDetailBody> bodies);
}
