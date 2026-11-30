part of 'journal_entry_screen.dart';

/// What the learner sees while AI reads the entry: an orb that turns and
/// breathes, and the steps of the check one after another. The steps are
/// paced for a check of about four seconds; the last one waits for the
/// answer.
class _ReviewingPanel extends StatefulWidget {
  const _ReviewingPanel();

  @override
  State<_ReviewingPanel> createState() => _ReviewingPanelState();
}

class _ReviewingPanelState extends State<_ReviewingPanel>
    with SingleTickerProviderStateMixin {
  static const stepEvery = Duration(milliseconds: 1100);
  late final _spin = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1800),
  );
  Timer? _steps;
  var _step = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _spin.stop();
    } else if (!_spin.isAnimating) {
      _spin.repeat();
    }
  }

  @override
  void initState() {
    super.initState();
    _steps = Timer.periodic(stepEvery, (_) {
      if (_step < 3) setState(() => _step++);
    });
  }

  @override
  void dispose() {
    _steps?.cancel();
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final steps = [
      t.journalStepSpelling,
      t.journalStepGrammar,
      t.journalStepNatural,
      t.journalStepRewrite,
    ];
    return Surface(
      key: const ValueKey('journal-reviewing'),
      radius: 24,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              AnimatedBuilder(
                animation: _spin,
                builder: (_, _) => CustomPaint(
                  size: const Size.square(40),
                  painter: _OrbPainter(_spin.value),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 280),
                  transitionBuilder: (child, a) => FadeTransition(
                    opacity: a,
                    child: SlideTransition(
                      position: Tween(
                        begin: const Offset(0, .35),
                        end: Offset.zero,
                      ).animate(a),
                      child: child,
                    ),
                  ),
                  child: Text(
                    steps[_step],
                    key: ValueKey(_step),
                    style: D.text(15.5, weight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          for (final (i, s) in steps.indexed)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: i < _step
                        ? const Icon(
                            CupertinoIcons.checkmark_circle_fill,
                            key: ValueKey('done'),
                            size: 18,
                            color: D.green,
                          )
                        : i == _step
                        ? const SizedBox(
                            key: ValueKey('now'),
                            width: 18,
                            height: 18,
                            child: CupertinoActivityIndicator(radius: 7),
                          )
                        : const Icon(
                            CupertinoIcons.circle,
                            key: ValueKey('later'),
                            size: 18,
                            color: D.line,
                          ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    s,
                    style: D.text(
                      13.5,
                      color: i <= _step ? D.ink : D.muted,
                      weight: i == _step ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// A soft orb of blue, violet and green that turns with [phase] (0–1) and
/// breathes, with a sparkle in the middle.
class _OrbPainter extends CustomPainter {
  final double phase;
  const _OrbPainter(this.phase);

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final r = size.width / 2 * (.9 + .1 * math.sin(phase * 2 * math.pi));
    final rect = Rect.fromCircle(center: c, radius: r);
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..shader = SweepGradient(
          colors: const [D.blue, D.violet, D.green, D.blue],
          transform: GradientRotation(phase * 2 * math.pi),
        ).createShader(rect),
    );
    canvas.drawCircle(
      c,
      r * .62,
      Paint()..color = Colors.white.withValues(alpha: .85),
    );
    final star = Path();
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4 - math.pi / 2;
      final len = i.isEven ? r * .42 : r * .14;
      final p = c + Offset(math.cos(a), math.sin(a)) * len;
      i == 0 ? star.moveTo(p.dx, p.dy) : star.lineTo(p.dx, p.dy);
    }
    star.close();
    canvas.drawPath(star, Paint()..color = D.violet);
  }

  @override
  bool shouldRepaint(_OrbPainter old) => old.phase != phase;
}

/// A band of light that sweeps down over the entry while it is read.
class _ScanSweep extends StatefulWidget {
  const _ScanSweep();

  @override
  State<_ScanSweep> createState() => _ScanSweepState();
}

class _ScanSweepState extends State<_ScanSweep>
    with SingleTickerProviderStateMixin {
  late final _sweep = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _sweep.stop();
    } else if (!_sweep.isAnimating) {
      _sweep.repeat();
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: AnimatedBuilder(
        animation: _sweep,
        builder: (_, _) {
          final y = -1.4 + _sweep.value * 2.8;
          return DecoratedBox(
            decoration: BoxDecoration(
              color: D.blue.withValues(alpha: .04),
              gradient: LinearGradient(
                begin: Alignment(0, y - .5),
                end: Alignment(0, y + .5),
                colors: [
                  D.blue.withValues(alpha: 0),
                  D.violet.withValues(alpha: .16),
                  D.blue.withValues(alpha: 0),
                ],
              ),
            ),
          );
        },
      ),
    ),
  );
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
    final start = math.min(.85, index * .12);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + index * 110),
      curve: Interval(start, 1, curve: Curves.easeOutCubic),
      builder: (_, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, 18 * (1 - v)),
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
