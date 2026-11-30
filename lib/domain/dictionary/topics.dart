import 'dart:math';

import 'entry.dart';

/// The topics the dictionary pack tags meanings with (vilex `domains`),
/// stored as these ids, everyday ones first as the form offers them; their
/// names are in the ARB files (`topicName`).
const dictTopics = [
  'food',
  'travel',
  'work',
  'people',
  'feelings',
  'home',
  'clothes',
  'body',
  'health',
  'sports',
  'entertainment',
  'education',
  'places',
  'animals',
  'nature',
  'money',
  'technology',
  'science',
  'arts',
  'language',
  'time',
  'numbers',
  'politics',
  'law',
  'religion',
  'military',
];

const _levels = ['A1', 'A2', 'B1', 'B2', 'C1', 'C2'];

/// How far [entry]'s level is from a learner at [level], as the order a
/// deck takes words in: the learner's own level, one below, one above, two
/// below, any other graded level, then common words no list grades. Null
/// for a rare ungraded word, which a topic deck leaves out.
int? _band(DictEntry entry, String level) {
  final at = _levels.indexOf(level), own = _levels.indexOf(entry.level ?? '');
  if (own < 0) return entry.common ? 5 : null;
  if (at < 0) return 4;
  return switch (own - at) {
    0 => 0,
    -1 => 1,
    1 => 2,
    -2 => 3,
    _ => 4,
  };
}

/// Picks [count] words for a deck from [found], a topic's meanings in the
/// pack (an entry and the place of the meaning in its senses), for a
/// learner at [level]. Words in [skip] (by `wordKey`) are left out, and a
/// word comes once. Within each band of levels the most frequent words are
/// shuffled, so two decks on one topic differ but stay useful.
List<(DictEntry, int)> pickTopicWords(
  List<(DictEntry, int)> found, {
  required String level,
  required int count,
  Set<String> skip = const {},
  Random? random,
}) {
  final rnd = random ?? Random();
  final bands = <int, List<(DictEntry, int)>>{};
  for (final f in found) {
    final (entry, sense) = f;
    if (entry.needsMeaning || sense >= entry.senses.length) continue;
    if (_band(entry, level) case final b?) (bands[b] ??= []).add(f);
  }
  final out = <(DictEntry, int)>[];
  final seen = {...skip};
  final pool = max(20, count * 4);
  for (final b in bands.keys.toList()..sort()) {
    final words = bands[b]!
      ..sort((x, y) => (x.$1.rank ?? 1 << 30).compareTo(y.$1.rank ?? 1 << 30));
    for (final f in words.take(pool).toList()..shuffle(rnd)) {
      if (!seen.add(f.$1.word.trim().toLowerCase())) continue;
      out.add(f);
      if (out.length == count) return out;
    }
  }
  return out;
}
