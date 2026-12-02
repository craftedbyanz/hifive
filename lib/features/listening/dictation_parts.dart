part of 'dictation_screen.dart';

/// "Câu 3/10" and a bar that fills.
class _Progress extends StatelessWidget {
  final int index, total;
  const _Progress({required this.index, required this.total});

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Text(
        '${index + 1}/$total',
        key: const ValueKey('dictation-progress'),
        style: D.text(13, weight: FontWeight.w700, color: D.secondary),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: (index + 1) / total),
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => LinearProgressIndicator(
              value: v,
              minHeight: 7,
              backgroundColor: D.line,
              color: Palette.listenInk,
            ),
          ),
        ),
      ),
    ],
  );
}

/// The play button, rings spreading from it and bars dancing beside it
/// while the sentence plays, and the slow switch.
class _Player extends StatelessWidget {
  final AnimationController wave;
  final bool slow;
  final VoidCallback onPlay, onSlow;
  const _Player({
    required this.wave,
    required this.slow,
    required this.onPlay,
    required this.onSlow,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Surface(
      radius: 24,
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
      child: AnimatedBuilder(
        animation: wave,
        builder: (_, _) {
          final playing = wave.isAnimating;
          final v = wave.value;
          return Row(
            children: [
              SizedBox.square(
                dimension: 76,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (playing)
                      for (final k in [0.0, .5])
                        Builder(
                          builder: (_) {
                            final p = (v * 4 + k) % 1;
                            return Container(
                              width: 56 + 20 * p,
                              height: 56 + 20 * p,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Palette.listenInk.withValues(
                                  alpha: .18 * (1 - p),
                                ),
                              ),
                            );
                          },
                        ),
                    PressFade(
                      key: const ValueKey('dictation-play'),
                      onTap: onPlay,
                      child: Container(
                        width: 56,
                        height: 56,
                        decoration: const BoxDecoration(
                          color: Palette.listenInk,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          playing
                              ? CupertinoIcons.speaker_3_fill
                              : CupertinoIcons.play_fill,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      for (var i = 0; i < 14; i++)
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          width: 4,
                          height: playing
                              ? 8 +
                                    26 *
                                        (.5 + .5 * math.sin(v * 40 + i * .9))
                                            .abs()
                              : 6,
                          decoration: BoxDecoration(
                            color: playing
                                ? Palette.listenInk.withValues(alpha: .75)
                                : D.line,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              PressFade(
                key: const ValueKey('dictation-slow'),
                onTap: onSlow,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: slow ? Palette.listenInk : D.background,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(
                      color: slow ? Palette.listenInk : D.line,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        CupertinoIcons.tortoise_fill,
                        size: 15,
                        color: slow ? Colors.white : D.secondary,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        t.dictationSlow,
                        style: D.text(
                          12.5,
                          weight: FontWeight.w700,
                          color: slow ? Colors.white : D.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Typing what was heard: the field, the hint once asked, and the buttons.
class _Typing extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focus;
  final String? hint;
  final VoidCallback onHint, onCheck;
  const _Typing({
    super.key,
    required this.controller,
    required this.focus,
    required this.hint,
    required this.onHint,
    required this.onCheck,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Surface(
          radius: 22,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
          child: TextField(
            key: const ValueKey('dictation-text'),
            controller: controller,
            focusNode: focus,
            minLines: 3,
            maxLines: null,
            autocorrect: false,
            enableSuggestions: false,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => onCheck(),
            style: D.system(17, height: 1.45),
            decoration: InputDecoration(
              hintText: t.dictationTypeHint,
              hintStyle: D.system(17, color: D.muted, height: 1.45),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              filled: false,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          child: hint == null
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Row(
                    children: [
                      const Icon(
                        CupertinoIcons.lightbulb_fill,
                        size: 15,
                        color: D.orange,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        hint!,
                        key: const ValueKey('dictation-hint-text'),
                        style: D.system(
                          16,
                          weight: FontWeight.w700,
                          color: D.orange,
                        ),
                      ),
                    ],
                  ),
                ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            PressFade(
              key: const ValueKey('dictation-hint'),
              onTap: onHint,
              child: Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(99),
                  border: Border.all(color: D.line),
                ),
                child: Row(
                  children: [
                    const Icon(
                      CupertinoIcons.lightbulb,
                      size: 17,
                      color: D.secondary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      t.dictationHint,
                      style: D.text(
                        15,
                        weight: FontWeight.w700,
                        color: D.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ActionButton(
                t.dictationCheck,
                key: const ValueKey('dictation-check'),
                icon: CupertinoIcons.checkmark_alt,
                onTap: onCheck,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// A checked sentence: the words as said, right ones green, misheard ones
/// red with what was typed struck out, missed ones on an orange line; the
/// accuracy, the meaning, reading aloud (coming soon), and the buttons.
class _Checked extends StatelessWidget {
  final DictationCheck check;
  final DictationSentence sentence;
  final bool last;
  final VoidCallback onRetry, onNext, onSpeak;
  const _Checked({
    super.key,
    required this.check,
    required this.sentence,
    required this.last,
    required this.onRetry,
    required this.onNext,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final spans = <InlineSpan>[];
    for (final (i, w) in check.words.indexed) {
      if (i > 0) spans.add(const TextSpan(text: ' '));
      switch (w.mark) {
        case DictationMark.right:
          spans.add(
            TextSpan(
              text: w.said,
              style: const TextStyle(color: D.green),
            ),
          );
        case DictationMark.wrong:
          spans
            ..add(
              TextSpan(
                text: w.typed,
                style: const TextStyle(
                  color: Palette.wrong,
                  decoration: TextDecoration.lineThrough,
                  decorationColor: Palette.wrong,
                ),
              ),
            )
            ..add(const TextSpan(text: ' '))
            ..add(
              TextSpan(
                text: w.said,
                style: TextStyle(
                  color: D.ink,
                  fontWeight: FontWeight.w800,
                  backgroundColor: Palette.wrong.withValues(alpha: .1),
                ),
              ),
            );
        case DictationMark.missing:
          spans.add(
            TextSpan(
              text: w.said,
              style: TextStyle(
                color: D.orange,
                fontWeight: FontWeight.w800,
                decoration: TextDecoration.underline,
                decorationColor: D.orange,
                decorationThickness: 2,
                backgroundColor: D.orange.withValues(alpha: .08),
              ),
            ),
          );
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Surface(
          radius: 22,
          padding: const EdgeInsets.fromLTRB(16, 14, 10, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: check.accuracy.toDouble()),
                    duration: const Duration(milliseconds: 700),
                    curve: Curves.easeOutCubic,
                    builder: (_, v, _) => Text(
                      check.perfect
                          ? t.dictationPerfect
                          : t.dictationAccuracy(v.round()),
                      key: const ValueKey('dictation-accuracy'),
                      style: D.text(
                        15,
                        weight: FontWeight.w800,
                        color: check.perfect ? D.green : D.orange,
                      ),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: t.dictSpeak,
                    onPressed: onSpeak,
                    icon: const Icon(
                      CupertinoIcons.speaker_2,
                      size: 20,
                      color: D.secondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text.rich(
                TextSpan(children: spans),
                key: const ValueKey('dictation-marked'),
                style: D.system(17, height: 1.55),
              ),
              if (check.extra.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  t.dictationExtra(check.extra.join(', ')),
                  style: D.text(13, color: Palette.wrong),
                ),
              ],
              if (sentence.meaning.isNotEmpty) ...[
                const SizedBox(height: 10),
                const Divider(height: 1, color: D.line),
                const SizedBox(height: 10),
                Text(
                  sentence.meaning,
                  key: const ValueKey('dictation-meaning'),
                  style: D.text(14.5, color: D.secondary, height: 1.4),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        Opacity(
          opacity: .55,
          child: Surface(
            key: const ValueKey('dictation-speak-soon'),
            radius: 18,
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
            child: Row(
              children: [
                const Icon(CupertinoIcons.mic_fill, color: Palette.listenInk),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    t.dictationSpeak,
                    style: D.text(13.5, weight: FontWeight.w600),
                  ),
                ),
                const SoonBadge(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            if (!check.perfect) ...[
              PressFade(
                key: const ValueKey('dictation-retry'),
                onTap: onRetry,
                child: Container(
                  height: 50,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: D.line),
                  ),
                  child: Text(
                    t.dictationRetry,
                    style: D.text(
                      15,
                      weight: FontWeight.w700,
                      color: D.secondary,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              child: ActionButton(
                last ? t.dictationFinish : t.dictationNext,
                key: const ValueKey('dictation-next'),
                icon: CupertinoIcons.arrow_right,
                onTap: onNext,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// The lesson's end: the average accuracy in a ring, the sentences right
/// in full, the minutes, and the words misheard to hear again.
class _Result extends StatelessWidget {
  final List<int> scores;
  final int seconds;
  final List<String> misheard;
  final VoidCallback onAgain;
  final ValueChanged<String> onSpeak;
  const _Result({
    required this.scores,
    required this.seconds,
    required this.misheard,
    required this.onAgain,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final average = scores.isEmpty
        ? 0
        : (scores.reduce((a, b) => a + b) / scores.length).round();
    final perfect = scores.where((s) => s == 100).length;
    final words = <String>[];
    final seen = <String>{};
    for (final w in misheard) {
      if (seen.add(w.toLowerCase())) words.add(w);
    }
    final color = average >= 80
        ? D.green
        : average >= 50
        ? D.orange
        : Palette.wrong;
    return ListView(
      key: const ValueKey('dictation-result'),
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.paddingOf(context).bottom + 24,
      ),
      children: [
        Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: average / 100),
            duration: const Duration(milliseconds: 1100),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => SizedBox.square(
              dimension: 140,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CircularProgressIndicator(
                    value: v,
                    strokeWidth: 10,
                    strokeCap: StrokeCap.round,
                    backgroundColor: D.line,
                    color: color,
                  ),
                  Center(
                    child: Text(
                      '${(v * 100).round()}%',
                      key: const ValueKey('dictation-average'),
                      style: D.text(34, weight: FontWeight.w800, color: color),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          t.dictationResultTitle,
          textAlign: TextAlign.center,
          style: D.text(22, weight: FontWeight.w800),
        ),
        const SizedBox(height: 6),
        Text(
          '${t.dictationResultPerfect(perfect, scores.length)} · '
          '${t.dictationMinutes(math.max(1, (seconds / 60).round()))}',
          textAlign: TextAlign.center,
          style: D.text(14, color: D.secondary),
        ),
        if (words.isNotEmpty) ...[
          const SizedBox(height: 24),
          CapsLabel(t.dictationMissedCaps),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final w in words.take(16))
                ActionChip(
                  avatar: const Icon(CupertinoIcons.speaker_2, size: 15),
                  label: Text(w, style: D.system(14.5)),
                  onPressed: () => onSpeak(w),
                ),
            ],
          ),
        ],
        const SizedBox(height: 26),
        ActionButton(
          t.dictationAgain,
          key: const ValueKey('dictation-again'),
          icon: CupertinoIcons.arrow_clockwise,
          onTap: onAgain,
        ),
      ],
    );
  }
}

/// A recorded lesson's audio coming down: how much of it.
class _Downloading extends StatelessWidget {
  final ValueNotifier<double> received;

  /// Opens tic-tac-toe for a long download; null for a short one.
  final VoidCallback? onPlay;
  const _Downloading({required this.received, this.onPlay});

  @override
  Widget build(BuildContext context) => Center(
    child: ValueListenableBuilder<double>(
      valueListenable: received,
      builder: (context, v, _) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 160,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: v > 0 ? v : null,
                minHeight: 7,
                backgroundColor: D.line,
                color: Palette.listenInk,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.t.dictationAudioDownloading((v * 100).round()),
            key: const ValueKey('dictation-downloading'),
            style: D.text(14, color: D.secondary),
          ),
          if (onPlay case final play?) ...[
            const SizedBox(height: 18),
            PlayWhileWaiting(onTap: play),
          ],
        ],
      ),
    ),
  );
}

/// A recorded lesson's audio couldn't be fetched: offline, most likely.
class _AudioFailed extends StatelessWidget {
  final VoidCallback onRetry;
  const _AudioFailed({required this.onRetry});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(32),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(CupertinoIcons.wifi_slash, size: 34, color: D.muted),
        const SizedBox(height: 12),
        Text(
          context.t.dictationAudioFailed,
          key: const ValueKey('dictation-audio-failed'),
          textAlign: TextAlign.center,
          style: D.text(15, color: D.secondary, height: 1.4),
        ),
        const SizedBox(height: 16),
        ActionButton(
          context.t.retry,
          key: const ValueKey('dictation-audio-retry'),
          onTap: onRetry,
        ),
      ],
    ),
  );
}
