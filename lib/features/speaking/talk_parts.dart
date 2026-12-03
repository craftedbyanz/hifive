part of 'talk_screen.dart';

/// The three rounds as pills: done ones ticked, the one running marked.
class _Rounds extends StatelessWidget {
  final int done;
  final bool current;
  const _Rounds({required this.done, required this.current});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Row(
      children: [
        for (final (i, length) in talkRounds.indexed) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              key: ValueKey('talk-round-${i + 1}'),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                color: i < done
                    ? Palette.listenInk
                    : i == done && current
                    ? Palette.listenSoft
                    : Colors.white,
                borderRadius: BorderRadius.circular(99),
                border: Border.all(
                  color: i == done && current ? Palette.listenInk : D.line,
                ),
              ),
              alignment: Alignment.center,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (i < done) ...[
                    const Icon(
                      CupertinoIcons.checkmark_alt,
                      size: 14,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    t.speakMinutes(length.inMinutes),
                    style: D.text(
                      13,
                      weight: FontWeight.w700,
                      color: i < done ? Colors.white : D.ink,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// The topic's ideas to prepare from; [compact] in one line while talking.
class _Ideas extends StatelessWidget {
  final SpeakingTopic topic;
  final bool compact;
  const _Ideas({required this.topic, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    if (compact) {
      return Text(
        topic.ideas.join(' · '),
        style: D.system(13, color: D.secondary, height: 1.4),
      );
    }
    return Surface(
      key: const ValueKey('talk-ideas'),
      radius: 18,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CapsLabel(t.speakIdeas.toUpperCase()),
          const SizedBox(height: 8),
          for (final idea in topic.ideas)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 7, right: 8),
                    child: Icon(
                      CupertinoIcons.circle_fill,
                      size: 6,
                      color: Palette.listenInk,
                    ),
                  ),
                  Expanded(child: Text(idea, style: D.system(15, height: 1.4))),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// The time left in a ring.
class _Countdown extends StatelessWidget {
  final Duration left, total;
  const _Countdown({required this.left, required this.total});

  @override
  Widget build(BuildContext context) {
    final s = left.inSeconds.clamp(0, total.inSeconds);
    final text = '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
    return Center(
      child: SizedBox(
        width: 150,
        height: 150,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SizedBox.expand(
              child: CircularProgressIndicator(
                value: total.inSeconds == 0 ? 0 : s / total.inSeconds,
                strokeWidth: 8,
                color: Palette.listenInk,
                backgroundColor: Palette.listenSoft,
                strokeCap: StrokeCap.round,
              ),
            ),
            Text(
              text,
              key: const ValueKey('talk-left'),
              style: D
                  .text(34, weight: FontWeight.w800)
                  .copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
            ),
          ],
        ),
      ),
    );
  }
}

/// A round's numbers: words a minute, pauses, fillers; [before] the first
/// round's, to show the change.
class _RoundCard extends StatelessWidget {
  final RoundStats stats;
  final RoundStats? before;
  const _RoundCard({required this.stats, this.before});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final b = before;
    Widget metric(String key, int value, String label, int? was) => Expanded(
      child: Column(
        children: [
          Text(
            '$value',
            key: ValueKey(key),
            style: D.text(24, weight: FontWeight.w800),
          ),
          Text(
            label,
            textAlign: TextAlign.center,
            style: D.text(12, color: D.secondary),
          ),
          if (was != null && was != value)
            Text(
              '${value > was ? '+' : ''}${value - was}',
              style: D.text(11.5, weight: FontWeight.w700, color: D.secondary),
            ),
        ],
      ),
    );
    return Surface(
      key: ValueKey('talk-stats-${stats.round}'),
      radius: 20,
      padding: const EdgeInsets.fromLTRB(12, 14, 12, 14),
      child: Column(
        children: [
          Text(
            t.speakRoundDone(stats.round),
            style: D.text(15, weight: FontWeight.w800, color: D.green),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              metric(
                'talk-wpm',
                stats.wordsPerMinute,
                t.speakWpm,
                b?.wordsPerMinute,
              ),
              metric('talk-pauses', stats.pauses, t.speakPauses, b?.pauses),
              metric('talk-fillers', stats.fillers, t.speakFillers, b?.fillers),
            ],
          ),
        ],
      ),
    );
  }
}

/// The three rounds side by side, each to hear again.
class _Compare extends StatelessWidget {
  final List<RoundStats> stats;
  final ValueChanged<int>? onPlay;
  const _Compare({required this.stats, this.onPlay});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final head = D.text(12, color: D.secondary, weight: FontWeight.w600);
    Widget cell(String text, {TextStyle? style}) => Expanded(
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: style ?? D.text(15, weight: FontWeight.w700),
      ),
    );
    return Surface(
      key: const ValueKey('talk-compare'),
      radius: 20,
      padding: const EdgeInsets.fromLTRB(12, 12, 8, 8),
      child: Column(
        children: [
          Row(
            children: [
              const SizedBox(width: 56),
              cell(t.speakWpm, style: head),
              cell(t.speakPauses, style: head),
              cell(t.speakFillers, style: head),
              const SizedBox(width: 44),
            ],
          ),
          for (final (i, s) in stats.indexed)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Row(
                children: [
                  SizedBox(
                    width: 56,
                    child: Text(
                      t.speakMinutes(talkRounds[i].inMinutes),
                      style: D.text(13, weight: FontWeight.w700),
                    ),
                  ),
                  cell('${s.wordsPerMinute}'),
                  cell('${s.pauses}'),
                  cell('${s.fillers}'),
                  SizedBox(
                    width: 44,
                    child: onPlay == null
                        ? null
                        : IconButton(
                            key: ValueKey('talk-play-${i + 1}'),
                            tooltip: t.speakPlayRound(i + 1),
                            onPressed: () => onPlay!(i),
                            icon: const Icon(
                              CupertinoIcons.play_circle_fill,
                              color: Palette.listenInk,
                            ),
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

/// The AI's feedback: three scores, how the rounds improved, better ways
/// to say things, and advice.
class _FeedbackCard extends StatelessWidget {
  final SpeakingFeedback feedback;
  const _FeedbackCard({required this.feedback});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final f = feedback;
    Widget score(String label, int value) => Expanded(
      child: Column(
        children: [
          Text('$value', style: D.text(22, weight: FontWeight.w800)),
          Text(label, style: D.text(12, color: D.secondary)),
        ],
      ),
    );
    return Surface(
      key: const ValueKey('talk-feedback'),
      radius: 20,
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              score(t.speakFluency, f.fluency),
              score(t.speakVocabulary, f.vocabulary),
              score(t.speakGrammar, f.grammar),
            ],
          ),
          if (f.progress.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(f.progress, style: D.text(14, height: 1.45)),
          ],
          for (final tip in f.tips) ...[
            const SizedBox(height: 10),
            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: tip.original,
                    style: const TextStyle(
                      color: Palette.wrong,
                      decoration: TextDecoration.lineThrough,
                      decorationColor: Palette.wrong,
                    ),
                  ),
                  const TextSpan(text: '  →  '),
                  TextSpan(
                    text: tip.better,
                    style: const TextStyle(
                      color: D.green,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              style: D.system(15, height: 1.4),
            ),
            if (tip.note.isNotEmpty)
              Text(
                tip.note,
                style: D.text(13, color: D.secondary, height: 1.4),
              ),
          ],
          if (f.summary.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              f.summary,
              style: D.text(14, weight: FontWeight.w600, height: 1.45),
            ),
          ],
        ],
      ),
    );
  }
}
