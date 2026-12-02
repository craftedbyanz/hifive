/// Reading a Korean word as written in a sentence back to its dictionary
/// form: a noun without its particles (학교에서 → 학교), a verb or adjective
/// without its ending (갔어요 → 가다, 먹었다 → 먹다, 더워 → 덥다). The rules
/// only propose candidates; the dictionary keeps those it has.
library;

const _base = 0xac00, _last = 0xd7a3;

/// Whether [text] has a Hangul syllable.
bool hasHangul(String text) => text.runes.any((r) => r >= _base && r <= _last);

bool _isSyllable(int rune) => rune >= _base && rune <= _last;

// Jamo indexes inside a precomposed syllable.
const _vowels = [
  'ㅏ', 'ㅐ', 'ㅑ', 'ㅒ', 'ㅓ', 'ㅔ', 'ㅕ', 'ㅖ', 'ㅗ', 'ㅘ', 'ㅙ', //
  'ㅚ', 'ㅛ', 'ㅜ', 'ㅝ', 'ㅞ', 'ㅟ', 'ㅠ', 'ㅡ', 'ㅢ', 'ㅣ',
];
const _finals = [
  '', 'ㄱ', 'ㄲ', 'ㄳ', 'ㄴ', 'ㄵ', 'ㄶ', 'ㄷ', 'ㄹ', 'ㄺ', 'ㄻ', 'ㄼ', 'ㄽ', //
  'ㄾ', 'ㄿ', 'ㅀ', 'ㅁ', 'ㅂ', 'ㅄ', 'ㅅ', 'ㅆ', 'ㅇ', 'ㅈ', 'ㅊ', 'ㅋ', 'ㅌ',
  'ㅍ', 'ㅎ',
];

(int, String, String) _split(int rune) {
  final n = rune - _base;
  return (n ~/ 588, _vowels[n % 588 ~/ 28], _finals[n % 28]);
}

String _join(int initial, String vowel, [String fin = '']) =>
    String.fromCharCode(
      _base +
          initial * 588 +
          _vowels.indexOf(vowel) * 28 +
          _finals.indexOf(fin),
    );

/// Particles and the copula a noun is written with, longest first.
const _particles = [
  '에게서는', '한테서는', '으로부터', '에서부터', '이라도', '에서는', '에서도', //
  '에게는', '에게도', '한테는', '으로는', '이라고', '이에요', '입니다', '까지는',
  '부터는', '이었어', '이었다', '에서', '에게', '한테', '께서', '으로', '까지',
  '부터', '보다', '처럼', '마다', '조차', '밖에', '이나', '이랑', '하고', '에는',
  '에도', '로는', '와는', '과는', '이야', '이다', '예요', '이고', '이면', '인데',
  '라도', '라고', '이', '가', '을', '를', '은', '는', '에', '의', '도', '로', '와',
  '과', '만', '랑', '나', '야', '요', '들',
];

/// Endings a verb or adjective is written with after its stem's last
/// syllable (which may have changed: 갔, 해, 들), longest first.
const _endings = [
  '었어요', '았어요', '였어요', '습니다', '습니까', '었는데', '았는데', '겠어요', //
  '으세요', '으니까', '으면서', '으려고', '을까요', '을게요', '잖아요', '었다',
  '았다', '었어', '았어', '었지', '았지', '었고', '았고', '었니', '았니', '었을',
  '았을', '었던', '았던', '어요', '아요', '어서', '아서', '어도', '아도', '어야',
  '아야', '니다', '니까', '는데', '은데', '는다', '다고', '세요', '셨어', '겠다',
  '겠어', '잖아', '지만', '면서', '려고', '으면', '으니', '을까', '는지', '은지',
  '네요', '고요', '어라', '아라', '었', '았', '다', '요', '고', '서', '지', '는',
  '니', '네', '게', '기', '면', '며', '도', '죠', '어', '아', '은', '을', '음',
  '자', '까', '던', '래', '대', '나', '냐', '',
];

/// Vowels a stem's vowel contracts into before 아/어, and back.
const _uncontract = {
  'ㅘ': ['ㅗ'],
  'ㅝ': ['ㅜ'],
  'ㅕ': ['ㅣ'],
  'ㅐ': ['ㅏ'],
  'ㅙ': ['ㅚ'],
  'ㅓ': ['ㅡ'],
  'ㅏ': ['ㅡ'],
};

/// Nouns [word] may be with its particles taken off (학교에서 → 학교,
/// 난 → 나), longest particle first.
List<String> koreanNounBases(String word) {
  final out = <String>[];
  for (final p in _particles) {
    if (word.length > p.length && word.endsWith(p)) {
      out.add(word.substring(0, word.length - p.length));
    }
  }
  // A shortened 는 or 를 on a word ending in a vowel: 난, 날 → 나.
  final last = word.runes.last;
  if (_isSyllable(last)) {
    final (i, v, f) = _split(last);
    if (f == 'ㄴ' || f == 'ㄹ') {
      out.add(word.substring(0, word.length - 1) + _join(i, v));
    }
  }
  return out;
}

/// Stems the written [prefix] may be (the part of a predicate before its
/// ending): itself, its last syllable without an added final (간, 갈, 갑,
/// 갔 → 가) or with its vowel uncontracted (해 → 하, 와 → 오), and the
/// irregular ㄷ (들 → 듣), ㅂ (더워 → 덥), ㄹ (사 → 살), 르 (불러 → 부르) and
/// 하 (마땅치 → 마땅하) stems.
Set<String> _stems(String prefix) {
  final out = <String>{prefix};
  final runes = prefix.runes.toList();
  final last = runes.last;
  if (!_isSyllable(last)) return out;
  final head = String.fromCharCodes(runes.take(runes.length - 1));
  final (i, v, f) = _split(last);
  final open = <String>[if (f.isEmpty) v];
  if (['ㄴ', 'ㄹ', 'ㅁ', 'ㅂ', 'ㅆ'].contains(f)) {
    open.add(v);
    out.add(head + _join(i, v));
  }
  for (final vv in [...open]) {
    for (final u in _uncontract[vv] ?? const <String>[]) {
      out.add(head + _join(i, u));
    }
    if (vv == 'ㅐ' && i == 18) out.add('$head하'); // 해, 했 → 하
  }
  if (f == 'ㄹ') out.add(head + _join(i, v, 'ㄷ')); // 들어 → 듣
  if (f.isEmpty || f == 'ㄴ' || f == 'ㅂ') {
    out.add(head + _join(i, v, 'ㄹ')); // 사는 → 살
  }
  if (prefix.endsWith('치') || prefix.endsWith('케')) out.add('$head하');
  if (runes.length >= 2 && (v == 'ㅝ' || v == 'ㅘ') && i == 11) {
    // 더워, 도와 → 덥, 돕
    final prev = runes[runes.length - 2];
    if (_isSyllable(prev)) {
      final (pi, pv, pf) = _split(prev);
      if (pf.isEmpty) {
        out.add(
          String.fromCharCodes(runes.take(runes.length - 2)) +
              _join(pi, pv, 'ㅂ'),
        );
      }
    }
  }
  if (runes.length >= 2 && i == 5 && (v == 'ㅓ' || v == 'ㅏ')) {
    // 불러, 몰라 → 부르, 모르
    final prev = runes[runes.length - 2];
    if (_isSyllable(prev)) {
      final (pi, pv, pf) = _split(prev);
      if (pf == 'ㄹ') {
        out.add(
          '${String.fromCharCodes(runes.take(runes.length - 2))}'
          '${_join(pi, pv)}르',
        );
      }
    }
  }
  return out;
}

/// Verbs and adjectives (as dictionary forms, ending in 다) [word] may be
/// a written form of: 갔어요 → 가다, 먹었다 → 먹다, 공부했어 → 공부하다.
List<String> koreanPredicateBases(String word) {
  final out = <String>{};
  final runes = word.runes.toList();
  for (var k = runes.length; k >= 1; k--) {
    final prefix = String.fromCharCodes(runes.take(k));
    final rest = String.fromCharCodes(runes.skip(k));
    if (!_endings.contains(rest)) continue;
    for (final s in _stems(prefix)) {
      out.add('$s다');
    }
  }
  out.remove(word);
  return out.toList();
}
