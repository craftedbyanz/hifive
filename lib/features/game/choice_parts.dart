part of 'choice_screen.dart';

/// Close, progress, the streak's flame and the score, with the points of a
/// right answer floating up from it.
class _TopBar extends StatelessWidget {
  final int index, total, score, streak, gained, answers;
  final VoidCallback onClose;
  const _TopBar({
    required this.index,
    required this.total,
    required this.score,
    required this.streak,
    required this.gained,
    required this.answers,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 20, 0),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: t.close,
            child: PressFade(
              key: const ValueKey('choice-close'),
              onTap: onClose,
              child: const SizedBox.square(
                dimension: 44,
                child: Icon(
                  CupertinoIcons.xmark,
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(5),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: (index + (answers > index ? 1 : 0)) / total),
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                builder: (_, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 8,
                  backgroundColor: Colors.white.withValues(alpha: .18),
                  color: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            '${index + 1}/$total',
            style: D.text(13, weight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(width: 10),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            transitionBuilder: (child, a) => ScaleTransition(
              scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
              child: child,
            ),
            child: streak >= 2
                ? Container(
                    key: ValueKey('choice-streak-$streak'),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .2),
                      borderRadius: BorderRadius.circular(99),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          CupertinoIcons.flame_fill,
                          size: 14,
                          color: Palette.gameBest,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          'x$streak',
                          style: D.text(
                            13,
                            weight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          const SizedBox(width: 10),
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.centerRight,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(end: score.toDouble()),
                duration: const Duration(milliseconds: 450),
                curve: Curves.easeOutCubic,
                builder: (_, v, _) => Text(
                  '${v.round()}',
                  key: const ValueKey('choice-score'),
                  style: D.text(
                    20,
                    weight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              if (gained > 0)
                Positioned(
                  right: 0,
                  top: -4,
                  child: TweenAnimationBuilder<double>(
                    key: ValueKey('choice-gain-$answers'),
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOutCubic,
                    builder: (_, v, child) => Opacity(
                      opacity: (1 - v).clamp(0, 1),
                      child: Transform.translate(
                        offset: Offset(0, -28 * v),
                        child: child,
                      ),
                    ),
                    child: Text(
                      '+$gained',
                      style: D.text(
                        16,
                        weight: FontWeight.w800,
                        color: Palette.gameBest,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The seconds left as a ring that empties, green, then orange from 40%,
/// red from 20%; still once the question is answered.
class _TimerRing extends StatelessWidget {
  final AnimationController clock;
  final bool stopped;
  const _TimerRing({required this.clock, required this.stopped});

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: clock,
    builder: (_, _) {
      final left = 1 - clock.value;
      final color = left > .4
          ? Colors.white
          : left > .2
          ? Palette.gameBest
          : Palette.wrong;
      return SizedBox.square(
        key: const ValueKey('choice-timer'),
        dimension: 58,
        child: CustomPaint(
          painter: _RingPainter(left, color),
          child: Center(
            child: Text(
              '${(left * choiceSeconds).ceil()}',
              style: D.text(18, weight: FontWeight.w800, color: color),
            ),
          ),
        ),
      );
    },
  );
}

class _RingPainter extends CustomPainter {
  final double left;
  final Color color;
  const _RingPainter(this.left, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 5.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    canvas.drawArc(
      rect,
      0,
      2 * math.pi,
      false,
      Paint()
        ..color = Colors.white.withValues(alpha: .2)
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * left,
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
      old.left != left || old.color != color;
}

/// One question: the meaning on a card, the hint under it once asked, and
/// the four answers.
class _QuestionView extends StatelessWidget {
  final ChoiceQuestion question;
  final int? picked;
  final bool hinted;
  final ValueChanged<int> onPick;
  final VoidCallback? onHint;
  final String? timeUp;
  const _QuestionView({
    super.key,
    required this.question,
    required this.picked,
    required this.hinted,
    required this.onPick,
    required this.onHint,
    required this.timeUp,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final q = question;
    final pos = q.card.partOfSpeech;
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        Container(
          key: const ValueKey('choice-prompt'),
          padding: const EdgeInsets.fromLTRB(20, 26, 20, 22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(26),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .12),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              Text(
                q.prompt,
                textAlign: TextAlign.center,
                style: D.text(26, weight: FontWeight.w800, spacing: -.5),
              ),
              if (pos.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(pos, style: CapsLabel.smallStyle.copyWith(color: D.muted)),
              ],
              AnimatedSize(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeOutCubic,
                child: hinted
                    ? Padding(
                        padding: const EdgeInsets.only(top: 14),
                        child: Text(
                          q.hint,
                          key: const ValueKey('choice-hint-text'),
                          textAlign: TextAlign.center,
                          style: D.system(15, color: D.secondary, height: 1.4),
                        ),
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 44,
          child: Center(
            child: timeUp != null
                ? Text(
                    timeUp!,
                    style: D.text(
                      15,
                      weight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  )
                : onHint != null && !hinted && picked == null
                ? PressFade(
                    key: const ValueKey('choice-hint'),
                    onTap: onHint,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            CupertinoIcons.lightbulb,
                            size: 16,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            t.choiceHint,
                            style: D.text(
                              14,
                              weight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : null,
          ),
        ),
        for (final (i, o) in q.options.indexed) ...[
          if (i > 0) const SizedBox(height: 10),
          _Option(
            key: ValueKey('choice-option-$i'),
            index: i,
            option: o,
            state: picked == null
                ? _OptionState.open
                : i == q.answer
                ? _OptionState.right
                : i == picked
                ? _OptionState.wrong
                : _OptionState.faded,
            onTap: () => onPick(i),
          ),
        ],
      ],
    );
  }
}

enum _OptionState { open, right, wrong, faded }

/// One answer. It comes in a moment after the one above; once the question
/// is answered the right one turns green and hops, a wrong pick turns red,
/// shakes and says what it means, and the others fade.
class _Option extends StatelessWidget {
  final int index;
  final ChoiceOption option;
  final _OptionState state;
  final VoidCallback onTap;
  const _Option({
    super.key,
    required this.index,
    required this.option,
    required this.state,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (state) {
      _OptionState.right => (D.green, Colors.white),
      _OptionState.wrong => (Palette.wrong, Colors.white),
      _ => (Colors.white, D.ink),
    };
    Widget tile = AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      constraints: const BoxConstraints(minHeight: 64),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  option.word,
                  style: D.system(19, weight: FontWeight.w700, color: fg),
                ),
                if (option.pronunciation.isNotEmpty)
                  Text(
                    option.pronunciation,
                    style: D.text(12.5, color: fg.withValues(alpha: .65)),
                  ),
                if (state == _OptionState.wrong && option.meaning.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '= ${option.meaning}',
                      key: const ValueKey('choice-wrong-meaning'),
                      style: D.text(
                        13.5,
                        weight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (state == _OptionState.right)
            const Icon(
              CupertinoIcons.checkmark_circle_fill,
              color: Colors.white,
              size: 22,
            )
          else if (state == _OptionState.wrong)
            const Icon(
              CupertinoIcons.xmark_circle_fill,
              color: Colors.white,
              size: 22,
            ),
        ],
      ),
    );
    if (state == _OptionState.right) {
      tile = TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 420),
        builder: (_, v, child) => Transform.scale(
          scale: 1 + .06 * math.sin(v * math.pi),
          child: child,
        ),
        child: tile,
      );
    } else if (state == _OptionState.wrong) {
      tile = TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 420),
        builder: (_, v, child) => Transform.translate(
          offset: Offset(math.sin(v * math.pi * 6) * 9 * (1 - v), 0),
          child: child,
        ),
        child: tile,
      );
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 260 + index * 70),
      curve: Interval(
        index * 70 / (260 + index * 70),
        1,
        curve: Curves.easeOutCubic,
      ),
      builder: (_, v, child) => Opacity(
        opacity: state == _OptionState.faded ? .55 * v : v,
        child: Transform.translate(
          offset: Offset(0, 14 * (1 - v)),
          child: child,
        ),
      ),
      child: PressFade(
        onTap: state == _OptionState.open ? onTap : null,
        child: tile,
      ),
    );
  }
}

/// No question could be made: too few words with a meaning.
class _Empty extends StatelessWidget {
  final VoidCallback onClose;
  const _Empty({required this.onClose});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            t.choiceNotEnough,
            key: const ValueKey('choice-not-enough'),
            textAlign: TextAlign.center,
            style: D.text(17, weight: FontWeight.w700, color: Colors.white),
          ),
          const SizedBox(height: 20),
          PressFade(
            onTap: onClose,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(t.close, style: D.text(15, weight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }
}
