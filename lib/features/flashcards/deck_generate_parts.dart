part of 'deck_list_screen.dart';

/// AI is picking the words: a cloud of dots turning slowly, what it is
/// doing, and a game to play meanwhile.
class _Generating extends StatefulWidget {
  final int count;
  final VoidCallback onPlay;
  const _Generating({required this.count, required this.onPlay});

  @override
  State<_Generating> createState() => _GeneratingState();
}

class _GeneratingState extends State<_Generating>
    with SingleTickerProviderStateMixin {
  late final _spin = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  );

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
  void dispose() {
    _spin.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Column(
      key: const ValueKey('deck-generating'),
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          t.generatingDeck,
          style: D.text(15, weight: FontWeight.w700, height: 20 / 15),
        ),
        const SizedBox(height: 18),
        SizedBox.square(
          dimension: 170,
          child: AnimatedBuilder(
            animation: _spin,
            builder: (_, _) => CustomPaint(painter: _CloudPainter(_spin.value)),
          ),
        ),
        const SizedBox(height: 18),
        Text(t.deckGeneratingTitle, style: D.text(17, weight: FontWeight.w800)),
        const SizedBox(height: 4),
        Text(
          t.deckGeneratingBody(widget.count),
          style: D.text(13.5, color: Palette.settingsHint),
        ),
        const SizedBox(height: 18),
        PressFade(
          key: const ValueKey('deck-generating-play'),
          onTap: widget.onPlay,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: D.blue.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  CupertinoIcons.game_controller_solid,
                  size: 16,
                  color: D.blue,
                ),
                const SizedBox(width: 7),
                Text(
                  t.deckGeneratingPlay,
                  style: D.text(13, weight: FontWeight.w700, color: D.blue),
                ),
                const SizedBox(width: 3),
                const Icon(
                  CupertinoIcons.chevron_right,
                  size: 13,
                  color: D.blue,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// About three hundred dots on a sphere, turning at [turn] (0–1 a full
/// turn) and breathing a little; nearer dots are larger and brighter.
class _CloudPainter extends CustomPainter {
  final double turn;
  _CloudPainter(this.turn);

  static const _count = 320;

  /// Points spread evenly over a unit sphere (a Fibonacci lattice).
  static final _points = [
    for (var i = 0; i < _count; i++)
      (() {
        final y = 1 - 2 * (i + .5) / _count;
        final r = sqrt(1 - y * y);
        final a = i * pi * (3 - sqrt(5));
        return (r * cos(a), y, r * sin(a));
      })(),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final radius = size.shortestSide / 2 * (.86 + .06 * sin(turn * 4 * pi));
    final a = turn * 2 * pi, tilt = .45;
    final paint = Paint();
    for (final (i, (x, y, z)) in _points.indexed) {
      // Turn about the vertical axis, then tilt towards the viewer.
      final x1 = x * cos(a) + z * sin(a), z1 = -x * sin(a) + z * cos(a);
      final y2 = y * cos(tilt) - z1 * sin(tilt);
      final z2 = y * sin(tilt) + z1 * cos(tilt);
      // A little jitter per dot, so the cloud looks loose.
      final j = 1 + .07 * sin(i * 12.9898 + turn * 6 * pi);
      final near = (z2 + 1) / 2;
      paint.color = Color.lerp(
        D.blue,
        D.turquoise,
        (i % 7) / 6,
      )!.withValues(alpha: .25 + .6 * near);
      canvas.drawCircle(c + Offset(x1, y2) * radius * j, 1 + 1.8 * near, paint);
    }
  }

  @override
  bool shouldRepaint(_CloudPainter old) => old.turn != turn;
}

/// The words AI found, each ticked to keep or not, then added as the deck.
class _WordReview extends StatelessWidget {
  final Deck draft;
  final Set<String> picked;
  final ValueChanged<String> onToggle;
  final VoidCallback onAll, onAdd, onClose;
  const _WordReview({
    required this.draft,
    required this.picked,
    required this.onToggle,
    required this.onAll,
    required this.onAdd,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final words = draft.words;
    final all = picked.length == words.length;
    return Column(
      key: const ValueKey('deck-review'),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SheetTitle(title: t.deckReviewTitle, onClose: onClose),
        const SizedBox(height: 14),
        Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: Palette.settingsPage,
                shape: BoxShape.circle,
              ),
              child: Icon(deckIcons[draft.icon], size: 17, color: D.ink),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                draft.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: D.text(19, weight: FontWeight.w800),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Text(
              t.deckReviewCaps,
              style: D.text(
                10.5,
                weight: FontWeight.w600,
                color: Palette.settingsHint,
                spacing: .6,
              ),
            ),
            const Spacer(),
            Text(
              t.deckReviewSelected(picked.length, words.length),
              key: const ValueKey('deck-review-count'),
              style: D.text(11.5, color: Palette.settingsHint),
            ),
            const SizedBox(width: 8),
            PressFade(
              key: const ValueKey('deck-review-all'),
              onTap: onAll,
              child: Text(
                all ? t.deckReviewNone : t.deckReviewAll,
                style: D.text(11.5, weight: FontWeight.w700, color: D.blue),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * .46,
          ),
          child: ListView.separated(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: words.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, i) {
              final w = words[i];
              final on = picked.contains(w.id);
              return _ReviewRow(
                key: ValueKey('deck-review-${w.word}'),
                word: w,
                on: on,
                index: i,
                onTap: () => onToggle(w.id),
              );
            },
          ),
        ),
        const SizedBox(height: 16),
        ActionButton(
          t.deckReviewAdd(picked.length),
          key: const ValueKey('deck-review-add'),
          icon: CupertinoIcons.checkmark_alt_circle_fill,
          onTap: picked.isEmpty ? null : onAdd,
        ),
      ],
    );
  }
}

/// A word of the draft: it slides in after the one before it, and its tick
/// pops when it changes.
class _ReviewRow extends StatelessWidget {
  final FlashWord word;
  final bool on;
  final int index;
  final VoidCallback onTap;
  const _ReviewRow({
    super.key,
    required this.word,
    required this.on,
    required this.index,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: Duration(milliseconds: 260 + 40 * min(index, 10)),
    curve: Curves.easeOutCubic,
    builder: (_, v, child) => Opacity(
      opacity: v,
      child: Transform.translate(offset: Offset(0, 14 * (1 - v)), child: child),
    ),
    child: PressFade(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.fromLTRB(14, 11, 12, 11),
        decoration: BoxDecoration(
          color: on ? Colors.white : Palette.settingsPage,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: on ? Palette.settingsPanel : Colors.transparent,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Opacity(
                opacity: on ? 1 : .5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: word.word,
                            style: D.text(14.5, weight: FontWeight.w700),
                          ),
                          if (word.phonetic.isNotEmpty)
                            TextSpan(
                              text: '  ${word.phonetic}',
                              style: D.text(11.5, color: Palette.settingsHint),
                            ),
                        ],
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      word.meaning,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: D.text(12.5, color: D.secondary, height: 1.3),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            AnimatedScale(
              scale: on ? 1 : .85,
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: on ? D.ink : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: on ? D.ink : Palette.settingsHint,
                    width: 1.5,
                  ),
                ),
                child: on
                    ? const Icon(
                        Icons.check_rounded,
                        size: 15,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// A sheet's title in the middle with the close button at the right.
class _SheetTitle extends StatelessWidget {
  final String title;
  final VoidCallback onClose;
  const _SheetTitle({required this.title, required this.onClose});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 30,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Text(
          title,
          style: D.text(15, weight: FontWeight.w700, height: 20 / 15),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Semantics(
            label: context.t.close,
            child: PressFade(
              key: const ValueKey('deck-form-close'),
              onTap: onClose,
              child: Container(
                width: 30,
                height: 30,
                decoration: const BoxDecoration(
                  color: Palette.settingsPanel,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.close_rounded,
                  size: 19,
                  color: Palette.settingsMuted,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
