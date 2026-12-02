/// FlowLetter's tiles: the pieces a word is spelled from.
library;

final _letter = RegExp(r'\p{L}', unicode: true);

/// The tiles [word] is put back together from, in order: its letters in
/// capitals (an English word's A–Z), or for Korean its syllable blocks
/// (사과 → 사, 과), which is how a Korean word is read and typed. Spaces,
/// hyphens and other marks are left out.
List<String> flowTiles(String word) => [
  for (final r in word.toUpperCase().runes)
    if (_letter.hasMatch(String.fromCharCode(r))) String.fromCharCode(r),
];
