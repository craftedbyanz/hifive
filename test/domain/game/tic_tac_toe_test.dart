import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/game/game.dart';

void main() {
  TicBoard board(String cells) => TicBoard([
    for (final c in cells.split(''))
      switch (c) {
        'x' => TicMark.x,
        'o' => TicMark.o,
        _ => null,
      },
  ]);

  test('three in a row wins; a full board without one is a draw', () {
    expect(board('xxx oo   ').winner, TicMark.x);
    expect(board('xxx oo   ').line, [0, 1, 2]);
    expect(board('o x o x o').winner, TicMark.o);
    expect(board('xoxxoooxx').draw, isTrue);
    expect(board('x        ').over, isFalse);
  });

  test('medium wins when it can, else blocks', () {
    final random = Random(1);
    // O can win at 5.
    expect(ticMove(board('xx oo  x '), TicLevel.medium, random), 5);
    // X threatens 2; O must block.
    expect(ticMove(board('xx  o    '), TicLevel.medium, random), 2);
  });

  test('hard never loses, whatever the learner plays', () {
    final random = Random(7);
    var games = 0;
    void play(TicBoard b) {
      if (b.over) {
        games++;
        expect(b.winner, isNot(TicMark.x), reason: '$games: ${b.cells}');
        return;
      }
      for (final c in b.free) {
        final afterX = b.play(c, TicMark.x);
        if (afterX.over) {
          play(afterX);
          continue;
        }
        play(afterX.play(ticMove(afterX, TicLevel.hard, random), TicMark.o));
      }
    }

    play(TicBoard());
    expect(games, greaterThan(100));
  });
}
