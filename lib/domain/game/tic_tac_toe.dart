/// Tic-tac-toe against the device, played while AI makes a deck: the
/// learner is X and starts; the bot is O.
library;

import 'dart:math';

enum TicMark { x, o }

/// How well the bot plays: [easy] at random, [medium] wins or blocks when it
/// can, [hard] never loses.
enum TicLevel { easy, medium, hard }

/// The three in a row that win.
const ticLines = [
  [0, 1, 2], [3, 4, 5], [6, 7, 8], //
  [0, 3, 6], [1, 4, 7], [2, 5, 8], //
  [0, 4, 8], [2, 4, 6],
];

/// A board of nine cells, row by row; null is empty.
class TicBoard {
  final List<TicMark?> cells;
  TicBoard([List<TicMark?>? cells])
    : cells = cells ?? List<TicMark?>.filled(9, null);

  TicBoard play(int cell, TicMark mark) {
    assert(cells[cell] == null);
    return TicBoard([...cells]..[cell] = mark);
  }

  List<int> get free => [
    for (var i = 0; i < 9; i++)
      if (cells[i] == null) i,
  ];

  /// The winning line, if a mark has one.
  List<int>? get line {
    for (final l in ticLines) {
      final m = cells[l[0]];
      if (m != null && cells[l[1]] == m && cells[l[2]] == m) return l;
    }
    return null;
  }

  TicMark? get winner {
    final l = line;
    return l == null ? null : cells[l[0]];
  }

  bool get over => winner != null || free.isEmpty;
  bool get draw => winner == null && free.isEmpty;
}

/// The bot's cell on [board] at [level]; [random] picks among equals.
int ticMove(TicBoard board, TicLevel level, Random random) {
  final free = board.free;
  if (level == TicLevel.easy) return free[random.nextInt(free.length)];
  if (level == TicLevel.medium) {
    // Win, else block; else the middle or any.
    for (final mark in [TicMark.o, TicMark.x]) {
      for (final c in free) {
        if (board.play(c, mark).winner == mark) return c;
      }
    }
    if (free.contains(4) && random.nextBool()) return 4;
    return free[random.nextInt(free.length)];
  }
  // Hard: the best outcome for O whatever X does, sooner wins first.
  var best = -1000;
  final bests = <int>[];
  for (final c in free) {
    final score = _minimax(board.play(c, TicMark.o), false, 1);
    if (score > best) {
      best = score;
      bests
        ..clear()
        ..add(c);
    } else if (score == best) {
      bests.add(c);
    }
  }
  return bests[random.nextInt(bests.length)];
}

int _minimax(TicBoard board, bool botTurn, int depth) {
  final w = board.winner;
  if (w == TicMark.o) return 10 - depth;
  if (w == TicMark.x) return depth - 10;
  if (board.free.isEmpty) return 0;
  var best = botTurn ? -1000 : 1000;
  for (final c in board.free) {
    final s = _minimax(
      board.play(c, botTurn ? TicMark.o : TicMark.x),
      !botTurn,
      depth + 1,
    );
    best = botTurn ? max(best, s) : min(best, s);
  }
  return best;
}
