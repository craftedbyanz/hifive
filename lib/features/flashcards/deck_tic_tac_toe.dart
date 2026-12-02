part of 'deck_list_screen.dart';

/// Tic-tac-toe against the bot while AI makes the deck. The learner is X
/// and starts each round; the bot answers after a short think. Marks are
/// drawn stroke by stroke, the winning three light up, and a win throws
/// confetti. The game is never closed for the deck: when it is ready, or
/// could not be made, a banner says so and the learner plays on until
/// "Tiếp tục".
class _TicTacToe extends StatefulWidget {
  final bool ready;

  /// Why the deck could not be made, when it couldn't.
  final String? failure;
  final VoidCallback onContinue;
  const _TicTacToe({
    required this.ready,
    required this.onContinue,
    this.failure,
  });

  @override
  State<_TicTacToe> createState() => _TicTacToeState();
}

class _TicTacToeState extends State<_TicTacToe>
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
      key: const ValueKey('deck-tic-tac-toe'),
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
                      key: const ValueKey('deck-failed-banner'),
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
                  : widget.ready
                  ? Container(
                      key: const ValueKey('deck-ready-banner'),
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
                              t.deckReadyBanner,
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
