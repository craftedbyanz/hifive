part of 'journal_entry_screen.dart';

/// The line under the entry while AI checks it: a sparkle that breathes
/// and what is being done, one step after another, each fading up in place
/// of the last. The steps are paced for a check of about four seconds; the
/// last one waits for the answer. The entry itself shows the reading
/// (`_MarkedController.reading`).
class _ReviewStatus extends StatefulWidget {
  const _ReviewStatus();

  @override
  State<_ReviewStatus> createState() => _ReviewStatusState();
}

class _ReviewStatusState extends State<_ReviewStatus>
    with SingleTickerProviderStateMixin {
  static const stepEvery = Duration(milliseconds: 1300);
  late final _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  Timer? _steps;
  var _step = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _breath.stop();
    } else if (!_breath.isAnimating) {
      _breath.repeat(reverse: true);
    }
  }

  @override
  void initState() {
    super.initState();
    _steps = Timer.periodic(stepEvery, (_) {
      if (_step < 4) setState(() => _step++);
    });
  }

  @override
  void dispose() {
    _steps?.cancel();
    _breath.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final steps = [
      t.journalStepReading,
      t.journalStepSpelling,
      t.journalStepGrammar,
      t.journalStepNatural,
      t.journalStepRewrite,
    ];
    return SizedBox(
      key: const ValueKey('journal-reviewing'),
      height: 52,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _breath,
            builder: (_, child) {
              final v = Curves.easeInOut.transform(_breath.value);
              return Opacity(
                opacity: .55 + .45 * v,
                child: Transform.scale(scale: .88 + .12 * v, child: child),
              );
            },
            child: const Icon(
              CupertinoIcons.sparkles,
              size: 18,
              color: D.violet,
            ),
          ),
          const SizedBox(width: 8),
          Flexible(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, a) => FadeTransition(
                opacity: a,
                child: SlideTransition(
                  position: Tween(
                    begin: const Offset(0, .25),
                    end: Offset.zero,
                  ).animate(a),
                  child: child,
                ),
              ),
              child: Text(
                steps[_step],
                key: ValueKey(_step),
                style: D.text(
                  14.5,
                  weight: FontWeight.w600,
                  color: D.secondary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A check's overall score as a ring that fills to it, the number inside,
/// both in the score's color.
class _ScoreRing extends StatelessWidget {
  final int score;

  /// Whether it just came: the ring fills and the number counts up.
  final bool animate;
  const _ScoreRing({required this.score, required this.animate});

  @override
  Widget build(BuildContext context) => _CountUp(
    value: score,
    animate: animate,
    builder: (shown, progress) => SizedBox.square(
      dimension: 84,
      child: CustomPaint(
        painter: _RingPainter(
          fraction: score / 100 * progress,
          color: journalScoreColor(shown),
        ),
        child: Center(
          child: Text(
            '$shown',
            key: const ValueKey('journal-score'),
            style: D.text(
              28,
              weight: FontWeight.w800,
              spacing: -.8,
              color: journalScoreColor(shown),
            ),
          ),
        ),
      ),
    ),
  );
}

class _RingPainter extends CustomPainter {
  final double fraction;
  final Color color;
  const _RingPainter({required this.fraction, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 7.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    canvas.drawArc(
      rect,
      0,
      2 * math.pi,
      false,
      Paint()
        ..color = D.line
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    if (fraction <= 0) return;
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * fraction.clamp(0, 1),
      false,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.fraction != fraction || old.color != color;
}

/// Fades and slides [child] in, [index] steps after the first, when
/// [animate]; shown at once otherwise.
class _Reveal extends StatelessWidget {
  final int index;
  final bool animate;
  final Widget child;
  const _Reveal({
    required this.index,
    required this.animate,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    if (!animate || MediaQuery.disableAnimationsOf(context)) return child;
    final delay = index * 90;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 420 + delay),
      curve: Interval(delay / (420 + delay), 1, curve: Curves.easeOutCubic),
      builder: (_, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, 12 * (1 - v)),
          child: child,
        ),
      ),
      child: child,
    );
  }
}

/// [value] counted up from 0 when [animate], for the scores.
class _CountUp extends StatelessWidget {
  final int value;
  final bool animate;
  final Widget Function(int shown, double progress) builder;
  const _CountUp({
    required this.value,
    required this.animate,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    if (!animate || MediaQuery.disableAnimationsOf(context)) {
      return builder(value, 1);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 1100),
      curve: Curves.easeOutCubic,
      builder: (_, v, _) => builder((value * v).round(), v),
    );
  }
}
