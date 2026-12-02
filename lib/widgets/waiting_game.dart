import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '../core/design/design.dart';
import '../domain/game/game.dart';
import '../l10n/l10n.dart';
import '../state/state.dart';
import 'buttons.dart';
import 'confetti_painter.dart';
import 'press.dart';

/// Tic-tac-toe against the bot, played while something takes a while: AI
/// making a deck or checking a journal entry, a long lesson downloading.
/// The learner is X and starts each round; the bot answers after a short
/// think. Marks are drawn stroke by stroke, the winning three light up, and
/// a win throws confetti. The game never closes itself: when the wait is
/// over a banner says so ([ready]) or says why it failed ([failure]), and
/// the learner plays on until "Tiếp tục".
class WaitingGame extends StatefulWidget {
  /// What finished, once it has.
  final String? ready;

  /// Why it failed, when it did.
  final String? failure;
  final VoidCallback onContinue;
  const WaitingGame({
    super.key,
    required this.onContinue,
    this.ready,
    this.failure,
  });

  @override
  State<WaitingGame> createState() => _WaitingGameState();
}

class _WaitingGameState extends State<WaitingGame>
    with SingleTickerProviderStateMixin {
  final _random = Random();
  late final _confetti = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  var _board = TicBoard();
  var _level = TicLevel.medium;
  var _botThinking = false;
  Timer? _bot;

  @override
  void dispose() {
    _bot?.cancel();
    _confetti.dispose();
    super.dispose();
  }

  void _tap(int cell) {
    if (_board.over || _botThinking || _board.cells[cell] != null) return;
    final feedback = AppScope.read(context).feedback..tap();
    setState(() => _board = _board.play(cell, TicMark.x));
    if (_finish(feedback)) return;
    setState(() => _botThinking = true);
    _bot = Timer(const Duration(milliseconds: 550), () {
      if (!mounted) return;
      setState(() {
        _board = _board.play(ticMove(_board, _level, _random), TicMark.o);
        _botThinking = false;
      });
      _finish(feedback);
    });
  }

  /// Ends the round if it is over: confetti for the learner's win.
  bool _finish(FeedbackService feedback) {
    if (!_board.over) return false;
    if (_board.winner == TicMark.x) {
      feedback.success();
      if (!MediaQuery.disableAnimationsOf(context)) _confetti.forward(from: 0);
    } else {
      feedback.impact();
    }
    return true;
  }

  void _again() {
    _bot?.cancel();
    _confetti.reset();
    setState(() {
      _board = TicBoard();
      _botThinking = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final status = switch (_board) {
      final b when b.winner == TicMark.x => t.ticYouWin,
      final b when b.winner == TicMark.o => t.ticBotWin,
      final b when b.draw => t.ticDraw,
      _ when _botThinking => t.ticBotTurn,
      _ => t.ticYourTurn,
    };
    final line = _board.line;
    return Stack(
      key: const ValueKey('waiting-game'),
      clipBehavior: Clip.none,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              child: widget.failure != null
                  ? Container(
                      key: const ValueKey('wait-failed-banner'),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Palette.dangerFill,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            CupertinoIcons.exclamationmark_circle_fill,
                            size: 17,
                            color: Palette.dangerInk,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.failure!,
                              style: D.text(13, weight: FontWeight.w600),
                            ),
                          ),
                        ],
                      ),
                    )
                  : widget.ready != null
                  ? Container(
                      key: const ValueKey('wait-ready-banner'),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: D.green.withValues(alpha: .12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            CupertinoIcons.checkmark_seal_fill,
                            size: 17,
                            color: D.green,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              widget.ready!,
                              style: D.text(13, weight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            Center(
              child: Text(
                t.ticCaps,
                style: D.text(
                  10.5,
                  weight: FontWeight.w600,
                  color: Palette.settingsHint,
                  spacing: .9,
                ),
              ),
            ),
            const SizedBox(height: 8),
            CupertinoSlidingSegmentedControl<TicLevel>(
              key: const ValueKey('tic-level'),
              groupValue: _level,
              onValueChanged: (v) {
                if (v == null) return;
                setState(() => _level = v);
                _again();
              },
              children: {
                for (final (level, label) in [
                  (TicLevel.easy, t.difficultyEasy),
                  (TicLevel.medium, t.ticMedium),
                  (TicLevel.hard, t.difficultyHard),
                ])
                  level: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(
                      label,
                      style: D.text(12.5, weight: FontWeight.w600),
                    ),
                  ),
              },
            ),
            const SizedBox(height: 18),
            Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  status,
                  key: ValueKey(status),
                  style: D.text(21, weight: FontWeight.w800),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: SizedBox.square(
                dimension: 210,
                child: Stack(
                  children: [
                    const Positioned.fill(
                      child: CustomPaint(painter: _GridPainter()),
                    ),
                    GridView.count(
                      crossAxisCount: 3,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      children: [
                        for (var i = 0; i < 9; i++)
                          GestureDetector(
                            key: ValueKey('tic-cell-$i'),
                            behavior: HitTestBehavior.opaque,
                            onTap: () => _tap(i),
                            child: _board.cells[i] == null
                                ? const SizedBox.expand()
                                : _Mark(
                                    key: ValueKey('tic-mark-$i'),
                                    mark: _board.cells[i]!,
                                    lit: line?.contains(i) ?? false,
                                  ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const _MarkGlyph(TicMark.x, size: 13),
                const SizedBox(width: 5),
                Text(t.ticYou, style: D.text(12.5)),
                const SizedBox(width: 22),
                const _MarkGlyph(TicMark.o, size: 13),
                const SizedBox(width: 5),
                Text(t.ticBot, style: D.text(12.5)),
              ],
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                if (_board.over) ...[
                  Expanded(
                    child: ActionButton(
                      t.ticAgain,
                      key: const ValueKey('tic-again'),
                      onTap: _again,
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: ActionButton(
                    t.continueStep,
                    key: const ValueKey('tic-continue'),
                    outlined: _board.over,
                    onTap: widget.onContinue,
                  ),
                ),
              ],
            ),
          ],
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _confetti,
              builder: (_, _) => _confetti.isAnimating
                  ? CustomPaint(painter: ConfettiPainter(_confetti.value))
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ],
    );
  }
}

class _GridPainter extends CustomPainter {
  const _GridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = D.ink
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (final f in [1 / 3, 2 / 3]) {
      canvas
        ..drawLine(
          Offset(size.width * f, 4),
          Offset(size.width * f, size.height - 4),
          paint,
        )
        ..drawLine(
          Offset(4, size.height * f),
          Offset(size.width - 4, size.height * f),
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(_GridPainter old) => false;
}

/// A mark drawn in as it is played; part of the winning three, it pulses
/// in the win colour.
class _Mark extends StatelessWidget {
  final TicMark mark;
  final bool lit;
  const _Mark({super.key, required this.mark, required this.lit});

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: const Duration(milliseconds: 260),
    curve: Curves.easeOutCubic,
    builder: (_, v, _) => AnimatedScale(
      scale: lit ? 1.12 : 1,
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutBack,
      child: CustomPaint(
        painter: _MarkPainter(
          mark,
          v,
          lit ? (mark == TicMark.x ? D.green : D.orange) : D.ink,
        ),
      ),
    ),
  );
}

/// A small, finished mark, for the key under the board.
class _MarkGlyph extends StatelessWidget {
  final TicMark mark;
  final double size;
  const _MarkGlyph(this.mark, {required this.size});

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _MarkPainter(mark, 1, D.ink, inset: 0)),
  );
}

class _MarkPainter extends CustomPainter {
  final TicMark mark;
  final double drawn;
  final Color color;
  final double inset;
  _MarkPainter(this.mark, this.drawn, this.color, {this.inset = .24});

  @override
  void paint(Canvas canvas, Size size) {
    final r = (Offset.zero & size).deflate(size.shortestSide * inset);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = max(2, size.shortestSide * .085)
      ..strokeCap = StrokeCap.round;
    if (mark == TicMark.o) {
      canvas.drawArc(r, -pi / 2, 2 * pi * drawn, false, paint);
      return;
    }
    // X: the first stroke, then the second.
    final first = (drawn * 2).clamp(0.0, 1.0);
    final second = (drawn * 2 - 1).clamp(0.0, 1.0);
    canvas.drawLine(
      r.topLeft,
      Offset.lerp(r.topLeft, r.bottomRight, first)!,
      paint,
    );
    if (second > 0) {
      canvas.drawLine(
        r.topRight,
        Offset.lerp(r.topRight, r.bottomLeft, second)!,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_MarkPainter old) =>
      old.drawn != drawn || old.color != color || old.mark != mark;
}

/// "Chờ lâu? Chơi cờ caro ›": the way into [WaitingGame].
class PlayWhileWaiting extends StatelessWidget {
  final VoidCallback onTap;

  /// White on a dark or coloured page.
  final bool light;
  const PlayWhileWaiting({super.key, required this.onTap, this.light = false});

  @override
  Widget build(BuildContext context) {
    final ink = light ? Colors.white : D.blue;
    return PressFade(
      key: const ValueKey('play-while-waiting'),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        decoration: BoxDecoration(
          color: light
              ? Colors.white.withValues(alpha: .18)
              : D.blue.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(CupertinoIcons.game_controller_solid, size: 16, color: ink),
            const SizedBox(width: 7),
            Text(
              context.t.deckGeneratingPlay,
              style: D.text(13, weight: FontWeight.w700, color: ink),
            ),
            const SizedBox(width: 3),
            Icon(CupertinoIcons.chevron_right, size: 13, color: ink),
          ],
        ),
      ),
    );
  }
}

/// [WaitingGame] in a bottom sheet, over a page that goes on waiting: the
/// banner follows [outcome] (what finished, or why it failed) and only
/// "Tiếp tục" closes it.
Future<void> playWhileWaiting(
  BuildContext context,
  ValueListenable<({String? ready, String? failure})> outcome,
) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  backgroundColor: Colors.transparent,
  barrierColor: Palette.sheetBarrier,
  elevation: 0,
  builder: (ctx) => Padding(
    padding: const EdgeInsets.fromLTRB(9, 0, 9, 9),
    child: ClipRSuperellipse(
      borderRadius: BorderRadius.circular(38),
      child: ColoredBox(
        color: Colors.white,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            23,
            22,
            23,
            MediaQuery.paddingOf(ctx).bottom + 18,
          ),
          child: ValueListenableBuilder(
            valueListenable: outcome,
            builder: (ctx, o, _) => WaitingGame(
              ready: o.ready,
              failure: o.failure,
              onContinue: () => Navigator.pop(ctx),
            ),
          ),
        ),
      ),
    ),
  ),
);
