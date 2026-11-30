part of 'journal_entry_screen.dart';

/// AI's feedback: the scores, the mistakes with their fixes, and a more
/// natural version to read, hear and copy.
class _ReviewView extends StatelessWidget {
  final JournalReview review;

  /// Whether it just came: the score counts up and the parts come in turn.
  final bool animate;
  const _ReviewView({super.key, required this.review, this.animate = false});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.read(context);
    var n = 0;
    Widget reveal(Widget child) =>
        _Reveal(index: n++, animate: animate, child: child);
    return Column(
      key: const ValueKey('journal-result'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        reveal(
          Surface(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
            radius: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CapsLabel(t.journalScoreCaps),
                const SizedBox(height: 2),
                _CountUp(
                  value: review.overall,
                  animate: animate,
                  builder: (shown, _) => Text(
                    '$shown',
                    key: const ValueKey('journal-score'),
                    style: D.text(
                      44,
                      weight: FontWeight.w800,
                      spacing: -1,
                      color: journalScoreColor(shown),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                for (final (label, score) in [
                  (t.journalGrammar, review.grammar),
                  (t.journalSpelling, review.spelling),
                  (t.journalNaturalness, review.naturalness),
                ])
                  _CountUp(
                    value: score,
                    animate: animate,
                    builder: (shown, _) =>
                        _ScoreBar(label: label, score: shown),
                  ),
                if (review.summary.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    review.summary,
                    style: D.text(14, color: D.secondary, height: 1.4),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        CapsLabel(t.journalIssuesCaps),
        const SizedBox(height: 10),
        if (review.issues.isEmpty)
          Text(t.journalNoIssues, style: D.text(14, color: D.green))
        else
          for (final (i, issue) in review.issues.indexed) ...[
            reveal(_IssueCard(key: ValueKey('journal-issue-$i'), issue: issue)),
            const SizedBox(height: 10),
          ],
        if (review.rewrite.isNotEmpty) ...[
          const SizedBox(height: 14),
          CapsLabel(t.journalRewriteCaps),
          const SizedBox(height: 10),
          reveal(
            Surface(
              key: const ValueKey('journal-rewrite'),
              padding: const EdgeInsets.fromLTRB(16, 14, 8, 8),
              radius: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SelectableText(
                    review.rewrite,
                    style: D.system(15.5, height: 1.45),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      IconButton(
                        tooltip: t.dictSpeak,
                        onPressed: () => state.speak(review.rewrite),
                        icon: const Icon(
                          CupertinoIcons.speaker_2,
                          size: 20,
                          color: D.secondary,
                        ),
                      ),
                      IconButton(
                        key: const ValueKey('journal-copy'),
                        tooltip: t.journalCopied,
                        onPressed: () async {
                          await Clipboard.setData(
                            ClipboardData(text: review.rewrite),
                          );
                          if (context.mounted) toast(context, t.journalCopied);
                        },
                        icon: const Icon(
                          CupertinoIcons.doc_on_doc,
                          size: 19,
                          color: D.secondary,
                        ),
                      ),
                    ],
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

class _ScoreBar extends StatelessWidget {
  final String label;
  final int score;
  const _ScoreBar({required this.label, required this.score});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(
      children: [
        SizedBox(
          width: 104,
          child: Text(label, style: D.text(13, color: D.secondary)),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: score / 100,
              minHeight: 7,
              backgroundColor: D.line,
              color: journalScoreColor(score),
            ),
          ),
        ),
        SizedBox(
          width: 38,
          child: Text(
            '$score',
            textAlign: TextAlign.right,
            style: D.text(13, weight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );
}

/// One mistake: what was written, struck out, the fix, and why.
class _IssueCard extends StatelessWidget {
  final JournalIssue issue;
  const _IssueCard({super.key, required this.issue});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final kind = switch (issue.kind) {
      JournalIssueKind.grammar => t.journalGrammar,
      JournalIssueKind.spelling => t.journalSpelling,
      JournalIssueKind.naturalness => t.journalNaturalness,
    };
    return Surface(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      radius: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kind.toUpperCase(),
            style: CapsLabel.smallStyle.copyWith(color: D.blue),
          ),
          const SizedBox(height: 6),
          Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: issue.original,
                  style: D
                      .system(15, color: Palette.wrong)
                      .copyWith(
                        decoration: TextDecoration.lineThrough,
                        decorationColor: Palette.wrong,
                      ),
                ),
                const TextSpan(text: '  →  '),
                TextSpan(
                  text: issue.fix,
                  style: D.system(15, weight: FontWeight.w600, color: D.green),
                ),
              ],
            ),
          ),
          if (issue.note.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              issue.note,
              style: D.text(13, color: D.secondary, height: 1.4),
            ),
          ],
        ],
      ),
    );
  }
}
