/// An example sentence with its Vietnamese translation and where it comes
/// from (`tatoeba:…`, `wiktionary`, `ai:<model>`).
class DictExample {
  final String text, meaning, source;
  const DictExample(this.text, {this.meaning = '', this.source = ''});
}

/// One sense of a [DictDetail], in full.
class DictDetailSense {
  /// Vietnamese meanings, the main one first.
  final List<String> meanings;

  /// A learner's English definition, and its Vietnamese explanation.
  final String definition, explanation;

  /// Label codes (`informal`, `vulgar`, `offensive`…; see `dictLabel`).
  final List<String> labels;

  /// Topic codes (`food`, `travel`…).
  final List<String> topics;
  final List<DictExample> examples;
  final List<String> synonyms, antonyms;

  const DictDetailSense({
    this.meanings = const [],
    this.definition = '',
    this.explanation = '',
    this.labels = const [],
    this.topics = const [],
    this.examples = const [],
    this.synonyms = const [],
    this.antonyms = const [],
  });

  /// Whether a learner should be warned before reading it.
  bool get rude => labels.contains('vulgar') || labels.contains('offensive');
}

/// A word in one part of speech with everything the dictionary has on it:
/// the server's half of an entry whose short meanings are in the pack
/// (docs/dictionary-plan.md). Read from the JSON the Worker serves.
class DictDetail {
  final String word, partOfSpeech;
  final List<DictDetailSense> senses;

  /// Phrases and idioms built on the word.
  final List<String> phrases;

  const DictDetail({
    required this.word,
    required this.partOfSpeech,
    this.senses = const [],
    this.phrases = const [],
  });

  static List<String> _strings(Object? v) => v is List
      ? [
          for (final x in v)
            if (x is String && x.isNotEmpty) x,
        ]
      : const [];

  static String _string(Object? v) => v is String ? v : '';

  /// Reads one entry; anything malformed is left out rather than thrown.
  static DictDetail? fromJson(Object? json) {
    if (json is! Map) return null;
    final word = _string(json['word']), pos = _string(json['pos']);
    if (word.isEmpty || pos.isEmpty) return null;
    return DictDetail(
      word: word,
      partOfSpeech: pos,
      senses: [
        for (final s
            in json['senses'] is List ? json['senses'] as List : const [])
          if (s is Map)
            DictDetailSense(
              meanings: _strings(s['vi']),
              definition: _string(s['def']),
              explanation: _string(s['def_vi']),
              labels: _strings(s['labels']),
              topics: _strings(s['domains']),
              examples: [
                for (final x
                    in s['examples'] is List ? s['examples'] as List : const [])
                  if (x is Map && _string(x['text']).isNotEmpty)
                    DictExample(
                      _string(x['text']),
                      meaning: _string(x['vi']),
                      source: _string(x['src']),
                    ),
              ],
              synonyms: _strings(s['synonyms']),
              antonyms: _strings(s['antonyms']),
            ),
      ],
      phrases: _strings(json['phrases']),
    );
  }

  /// Reads the entries of one key, as the Worker and the cache hold them.
  static List<DictDetail> listFromJson(Object? json) => [
    for (final e in json is List ? json : const []) ?fromJson(e),
  ];
}
