part of 'choice_screen.dart';

/// The end of a round: stars popping in one by one, the score counting up,
/// the XP, the best, the due words reviewed, and the words missed with a
/// way to keep them and to play them again.
class _Result extends StatefulWidget {
  final int score, right, asked, reviewed, best;
  final List<FlashWord> missed;
  final VoidCallback onReplayMissed, onAgain, onClose;
  const _Result({
    required this.score,
    required this.right,
    required this.asked,
    required this.reviewed,
    required this.best,
    required this.missed,
    required this.onReplayMissed,
    required this.onAgain,
    required this.onClose,
  });

  @override
  State<_Result> createState() => _ResultState();
}

class _ResultState extends State<_Result> {
  /// Missed words put in saved words here.
  final _saved = <String>{};

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final app = AppScope.read(context);
    final stars = choiceStars(widget.right, widget.asked);
    final newBest = widget.score > 0 && widget.score >= widget.best;
    final still = MediaQuery.disableAnimationsOf(context);
    return ListView(
      key: const ValueKey('choice-result'),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: PressFade(
            onTap: widget.onClose,
            child: const SizedBox.square(
              dimension: 44,
              child: Icon(CupertinoIcons.xmark, color: Colors.white, size: 20),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < 3; i++)
              Padding(
                padding: EdgeInsets.fromLTRB(6, i == 1 ? 0 : 18, 6, 0),
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: still ? 1 : 0, end: 1),
                  duration: Duration(milliseconds: 500 + i * 220),
                  curve: Interval(
                    i * 220 / (500 + i * 220),
                    1,
                    curve: Curves.elasticOut,
                  ),
                  builder: (_, v, child) =>
                      Transform.scale(scale: v.clamp(0, 2), child: child),
                  child: Icon(
                    CupertinoIcons.star_fill,
                    key: ValueKey('choice-star-$i-${i < stars}'),
                    size: i == 1 ? 64 : 50,
                    color: i < stars
                        ? Palette.gameBest
                        : Colors.white.withValues(alpha: .25),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 14),
        Text(
          stars == 3
              ? t.choiceGreat
              : stars >= 1
              ? t.choiceGood
              : t.choiceKeep,
          textAlign: TextAlign.center,
          style: D.text(24, weight: FontWeight.w800, color: Colors.white),
        ),
        const SizedBox(height: 4),
        TweenAnimationBuilder<double>(
          tween: Tween(
            begin: still ? widget.score.toDouble() : 0,
            end: widget.score.toDouble(),
          ),
          duration: const Duration(milliseconds: 1100),
          curve: Curves.easeOutCubic,
          builder: (_, v, _) => Text(
            '${v.round()}',
            key: const ValueKey('choice-final-score'),
            textAlign: TextAlign.center,
            style: D.text(56, weight: FontWeight.w800, color: Colors.white),
          ),
        ),
        Text(
          t.choiceRight(widget.right, widget.asked),
          textAlign: TextAlign.center,
          style: D.text(15, weight: FontWeight.w600, color: Colors.white),
        ),
        const SizedBox(height: 14),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 8,
          runSpacing: 8,
          children: [
            _Pill(t.choiceXp(widget.score)),
            _Pill(newBest ? t.choiceNewBest : t.choiceBest(widget.best)),
            if (widget.reviewed > 0) _Pill(t.choiceReviewed(widget.reviewed)),
          ],
        ),
        if (widget.missed.isNotEmpty) ...[
          const SizedBox(height: 26),
          Text(
            t.choiceMissedCaps,
            style: CapsLabel.smallStyle.copyWith(
              color: Colors.white.withValues(alpha: .8),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                for (final (i, w) in widget.missed.indexed) ...[
                  if (i > 0)
                    const Divider(height: 1, indent: 16, color: D.line),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                w.word,
                                style: D.system(16, weight: FontWeight.w700),
                              ),
                              Text(
                                choicePrompt(w),
                                style: D.text(13, color: D.secondary),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: t.dictSpeak,
                          onPressed: () => app.speak(w.word),
                          icon: const Icon(
                            CupertinoIcons.speaker_2,
                            size: 19,
                            color: D.secondary,
                          ),
                        ),
                        if (app.deckWith(w.word) == null ||
                            _saved.contains(w.word))
                          TextButton(
                            key: ValueKey('choice-save-$i'),
                            onPressed: _saved.contains(w.word)
                                ? null
                                : () {
                                    app.saveMissed(w);
                                    setState(() => _saved.add(w.word));
                                  },
                            child: Text(
                              _saved.contains(w.word)
                                  ? t.choiceSaved
                                  : t.choiceSave,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          _ResultButton(
            key: const ValueKey('choice-replay-missed'),
            label: t.choiceReplayMissed,
            icon: CupertinoIcons.arrow_counterclockwise,
            light: true,
            onTap: widget.onReplayMissed,
          ),
        ],
        const SizedBox(height: 12),
        _ResultButton(
          key: const ValueKey('choice-again'),
          label: t.choiceAgain,
          icon: CupertinoIcons.play_fill,
          onTap: widget.onAgain,
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill(this.text);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: .18),
      borderRadius: BorderRadius.circular(99),
    ),
    child: Text(
      text,
      style: D.text(13, weight: FontWeight.w700, color: Colors.white),
    ),
  );
}

class _ResultButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool light;
  final VoidCallback onTap;
  const _ResultButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onTap,
    this.light = false,
  });

  @override
  Widget build(BuildContext context) => PressFade(
    onTap: onTap,
    child: Container(
      height: 52,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: light ? Colors.white.withValues(alpha: .18) : Colors.white,
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18, color: light ? Colors.white : D.ink),
          const SizedBox(width: 8),
          Text(
            label,
            style: D.text(
              16,
              weight: FontWeight.w800,
              color: light ? Colors.white : D.ink,
            ),
          ),
        ],
      ),
    ),
  );
}
