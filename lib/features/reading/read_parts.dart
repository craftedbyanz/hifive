part of 'read_screen.dart';

/// What to do in this step.
class _Tip extends StatelessWidget {
  final String text;
  const _Tip(this.text);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
    decoration: BoxDecoration(
      color: Palette.listenSoft,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Text(text, style: D.text(13.5, height: 1.45)),
  );
}

/// The learner's questions, kept in view while reading and reciting.
class _Questions extends StatelessWidget {
  final List<String> questions;
  const _Questions({required this.questions});

  @override
  Widget build(BuildContext context) => Surface(
    key: const ValueKey('reading-questions'),
    radius: 16,
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CapsLabel(context.t.readingYourQuestions.toUpperCase()),
        const SizedBox(height: 6),
        for (final q in questions)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Text('• $q', style: D.system(14.5, height: 1.4)),
          ),
      ],
    ),
  );
}

final _wordPattern = RegExp(r"[\p{L}][\p{L}'’\-]*", unicode: true);

/// The text in paragraphs; a tap on a word looks it up.
class _TappableText extends StatefulWidget {
  final List<String> paragraphs, sentences;
  final String? selected;
  final void Function(String word, String sentence) onWord;
  const _TappableText({
    required this.paragraphs,
    required this.sentences,
    required this.selected,
    required this.onWord,
  });

  @override
  State<_TappableText> createState() => _TappableTextState();
}

class _TappableTextState extends State<_TappableText> {
  final _recognizers = <TapGestureRecognizer>[];

  @override
  void dispose() {
    _clear();
    super.dispose();
  }

  void _clear() {
    for (final r in _recognizers) {
      r.dispose();
    }
    _recognizers.clear();
  }

  /// The sentence [word] at [offset] of [paragraph] belongs to.
  String _sentenceOf(String paragraph, int offset) {
    var at = 0;
    for (final s in widget.sentences) {
      final i = paragraph.indexOf(s, at);
      if (i < 0) continue;
      if (offset >= i && offset < i + s.length) return s;
      at = i;
    }
    return paragraph;
  }

  @override
  Widget build(BuildContext context) {
    _clear();
    return Column(
      key: const ValueKey('reading-text'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final p in widget.paragraphs)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text.rich(
              TextSpan(children: _spans(p)),
              style: D.system(17, height: 1.6),
            ),
          ),
      ],
    );
  }

  List<InlineSpan> _spans(String p) {
    final spans = <InlineSpan>[];
    var last = 0;
    for (final m in _wordPattern.allMatches(p)) {
      if (m.start > last) spans.add(TextSpan(text: p.substring(last, m.start)));
      final word = m[0]!;
      final r = TapGestureRecognizer()
        ..onTap = () => widget.onWord(word, _sentenceOf(p, m.start));
      _recognizers.add(r);
      spans.add(
        TextSpan(
          text: word,
          recognizer: r,
          style: word == widget.selected
              ? const TextStyle(backgroundColor: Palette.listenSoft)
              : null,
        ),
      );
      last = m.end;
    }
    if (last < p.length) spans.add(TextSpan(text: p.substring(last)));
    return spans;
  }
}

/// What was recalled: coverage and accuracy, the note, points missed,
/// ideas misremembered, and the answers to the learner's questions; or,
/// without the AI, why, with the text below to compare.
class _RecallCard extends StatelessWidget {
  final ReadingRecall? recall;
  final String? error;
  final List<String> questions;
  const _RecallCard({
    required this.recall,
    required this.error,
    required this.questions,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final r = recall;
    if (r == null) {
      return Surface(
        key: const ValueKey('reading-recall'),
        radius: 20,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        child: Text(
          error ?? t.readingErrOffline,
          key: const ValueKey('reading-offline'),
          style: D.text(14, height: 1.45),
        ),
      );
    }
    Widget score(String key, String label, int value) => Expanded(
      child: Column(
        children: [
          Text(
            '$value%',
            key: ValueKey(key),
            style: D.text(24, weight: FontWeight.w800),
          ),
          Text(label, style: D.text(12, color: D.secondary)),
        ],
      ),
    );
    Widget heading(String text) => Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 4),
      child: Text(
        text,
        style: D.text(12, weight: FontWeight.w700, color: D.secondary),
      ),
    );
    final answered = [
      for (final (i, q) in questions.indexed)
        if (i < r.answers.length && r.answers[i].isNotEmpty) (q, r.answers[i]),
    ];
    return Surface(
      key: const ValueKey('reading-recall'),
      radius: 20,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              score('reading-coverage', t.readingCoverage, r.coverage),
              score('reading-accuracy', t.readingAccuracy, r.accuracy),
            ],
          ),
          if (r.note.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(r.note, style: D.text(14, height: 1.45)),
          ],
          if (r.missed.isNotEmpty) ...[
            heading(t.readingMissed),
            for (final m in r.missed)
              Text('• $m', style: D.system(14.5, height: 1.4)),
          ],
          if (r.mistakes.isNotEmpty) ...[
            heading(t.readingMistakes),
            for (final m in r.mistakes)
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: m.said,
                      style: const TextStyle(
                        color: Palette.wrong,
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Palette.wrong,
                      ),
                    ),
                    const TextSpan(text: '  →  '),
                    TextSpan(
                      text: m.fix,
                      style: const TextStyle(color: D.green),
                    ),
                  ],
                ),
                style: D.system(14.5, height: 1.4),
              ),
          ],
          if (answered.isNotEmpty) ...[
            heading(t.readingAnswers),
            for (final (q, a) in answered) ...[
              Text(q, style: D.system(14, weight: FontWeight.w700)),
              Text(a, style: D.system(14.5, height: 1.4)),
              const SizedBox(height: 4),
            ],
          ],
        ],
      ),
    );
  }
}
