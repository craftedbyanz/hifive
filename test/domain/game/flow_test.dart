import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/game/game.dart';

void main() {
  test('English words are spelled from capital letters', () {
    expect(flowTiles('ice-cream'), ['I', 'C', 'E', 'C', 'R', 'E', 'A', 'M']);
    expect(flowTiles("don't"), ['D', 'O', 'N', 'T']);
  });

  test('Korean words are spelled from syllable blocks', () {
    expect(flowTiles('사과'), ['사', '과']);
    expect(flowTiles('학교 생활'), ['학', '교', '생', '활']);
    expect(flowTiles('물'), ['물']);
  });

  test('letters are shuffled every way, never into the word itself', () {
    final random = Random(42);
    final tiles = flowTiles('legacy');
    final seen = <String>{};
    for (var i = 0; i < 300; i++) {
      final order = flowScramble(tiles, random);
      expect(order.toList()..sort(), [0, 1, 2, 3, 4, 5]);
      final text = order.map((i) => tiles[i]).join();
      expect(text, isNot('LEGACY'));
      seen.add(text);
    }
    // Not one fixed move (the first letter to the end): many arrangements,
    // and the first letter lands anywhere.
    expect(seen.length, greaterThan(200));
    expect({for (final s in seen) s[0]}, containsAll(['L', 'E', 'G', 'Y']));
  });

  test('equal letters swapped still spell the word, so that never comes', () {
    final random = Random(1);
    final tiles = flowTiles('book');
    for (var i = 0; i < 100; i++) {
      final text = flowScramble(tiles, random).map((i) => tiles[i]).join();
      expect(text, isNot('BOOK'));
    }
    // Nothing to shuffle in a word of one repeated letter.
    expect(flowScramble(flowTiles('aa'), random), [0, 1]);
  });
}
