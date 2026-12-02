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
}
