/// FlowLetter's tiles: the pieces a word is spelled from.
library;

import 'dart:math';

final _letter = RegExp(r'\p{L}', unicode: true);

/// The tiles [word] is put back together from, in order: its letters in
/// capitals (an English word's A–Z), or for Korean its syllable blocks
/// (사과 → 사, 과), which is how a Korean word is read and typed. Spaces,
/// hyphens and other marks are left out.
List<String> flowTiles(String word) => [
  for (final r in word.toUpperCase().runes)
    if (_letter.hasMatch(String.fromCharCode(r))) String.fromCharCode(r),
];

/// A shuffled order of [tiles], as their places in the word: every
/// arrangement as likely, but never one that already spells the word (two
/// equal letters swapped still spell it). A word whose tiles are all the
/// same can't be shuffled and comes back as it is.
List<int> flowScramble(List<String> tiles, Random random) {
  final order = [for (var i = 0; i < tiles.length; i++) i];
  final word = tiles.join();
  if (tiles.toSet().length < 2) return order;
  while (true) {
    order.shuffle(random);
    if (order.map((i) => tiles[i]).join() != word) return order;
  }
}
