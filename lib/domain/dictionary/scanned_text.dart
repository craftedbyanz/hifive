/// Text read from a photo for the dictionary's scan: which pieces are words
/// worth looking up, and the sentence a word came from, kept as its card's
/// example.
library;

/// Latin letters, with the accented ones English borrows (*café*), and
/// Hangul syllables and letters for Korean.
const _letter = 'A-Za-zÀ-ÖØ-öø-ÿ가-힣ᄀ-ᇿㄱ-ㆎ';
final _word = RegExp("[$_letter]+(?:['’\\-][$_letter]+)*");

/// The words in [text] that can be looked up, as `(start, end)` offsets:
/// letters with inner apostrophes and hyphens (*don't*, *well-known*);
/// numbers and symbols are left out.
List<(int, int)> wordSpans(String text) => [
  for (final m in _word.allMatches(text)) (m.start, m.end),
];

/// Whether [text] holds a letter that can be looked up.
bool isLookupWord(String text) => _word.hasMatch(text);

/// The text to look up for the words of [line] from [start] to [end]
/// (offsets in [line]): what lies between them, with spaces tidied and
/// edge punctuation dropped (*"Hello,* → *Hello*).
String phraseIn(String line, int start, int end) {
  final raw = line.substring(start, end).replaceAll(RegExp(r'\s+'), ' ');
  return raw
      .replaceAll(RegExp('^[^$_letter]+|[^$_letter]+\$'), '')
      .replaceAll('’', "'");
}

/// The sentence in [text] around [start]–[end], for a card's example:
/// from the end of the previous sentence to the end of this one. One longer
/// than [limit] characters is cut at words around the match, with "…".
String sentenceAround(String text, int start, int end, {int limit = 160}) {
  bool stop(int i) =>
      '.!?'.contains(text[i]) &&
      (i + 1 == text.length || ' "”'.contains(text[i + 1]));
  var from = start;
  while (from > 0 && !stop(from - 1)) {
    from--;
  }
  var to = end;
  while (to < text.length && !stop(to)) {
    to++;
  }
  if (to < text.length) to++;
  final sentence = text.substring(from, to);
  final lead = sentence.length - sentence.trimLeft().length;
  final s = sentence.trim();
  if (s.length <= limit) return s;
  final ms = start - from - lead, me = end - from - lead;
  final room = limit - (me - ms) < 0 ? 0 : limit - (me - ms);
  var a = (ms - room ~/ 2).clamp(0, ms);
  var b = (me + room - (ms - a)).clamp(me, s.length);
  // Snap inward to whole words.
  if (a > 0) {
    final space = s.indexOf(' ', a);
    if (space != -1 && space < ms) a = space + 1;
  }
  if (b < s.length) {
    final space = s.lastIndexOf(' ', b);
    if (space != -1 && space >= me) b = space;
  }
  return '${a > 0 ? '…' : ''}${s.substring(a, b).trim()}'
      '${b < s.length ? '…' : ''}';
}
