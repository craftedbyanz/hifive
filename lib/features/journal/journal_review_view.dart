part of 'journal_entry_screen.dart';

/// AI's feedback: the scores, the mistakes with their fixes, and a more
/// natural version to read, hear and copy.
class _ReviewView extends StatelessWidget {
  final JournalReview review;

  /// Whether it just came: the score counts up and the parts come in turn.
  final bool animate;

  /// Where the mistakes are in the text as it is now, the text itself, and
  /// how to put one's fix in it.
  final List<IssueSpan> spans;
  final String text;
  final ValueChanged<int> onApply;

  /// Whether fixes can be put in the text: not for an earlier check read
  /// again.
  final bool canApply;
  const _ReviewView({
    super.key,
    required this.review,
    required this.spans,
    required this.text,
    required this.onApply,
    this.animate = false,
    this.canApply = true,
  });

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
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            radius: 24,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _ScoreRing(score: review.overall, animate: animate),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CapsLabel(t.journalScoreCaps),
                          if (review.summary.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              review.summary,
                              style: D.text(
                                13.5,
                                color: D.secondary,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                for (final (label, score) in [
                  (t.journalGrammar, review.grammar),
                  (t.journalSpelling, review.spelling),
                  (t.journalNaturalness, review.naturalness),
                ])
                  _CountUp(
                    value: score,
                    animate: animate,
                    builder: (shown, _) =>
                        JournalScoreBar(label: label, score: shown),
                  ),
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
            reveal(
              _IssueCard(
                key: ValueKey('journal-issue-$i'),
                issue: issue,
                index: i,
                // Still in the text: it can be fixed in place. Gone, with its
                // fix there instead: fixed.
                inText: canApply && spans.any((s) => s.issue == i),
                fixed:
                    canApply &&
                    !spans.any((s) => s.issue == i) &&
                    issue.fix.isNotEmpty &&
                    text.toLowerCase().contains(issue.fix.toLowerCase()),
                onApply: () => onApply(i),
              ),
            ),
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
                  _TappableRewrite(text: review.rewrite),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(
                        CupertinoIcons.hand_point_right,
                        size: 14,
                        color: D.muted,
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          t.journalTapWord,
                          style: D.text(12, color: D.muted, height: 1.35),
                        ),
                      ),
                    ],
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

/// One mistake: what was written, struck out, the fix, and why.
class _IssueCard extends StatelessWidget {
  final JournalIssue issue;
  final int index;
  final bool inText, fixed;
  final VoidCallback onApply;
  const _IssueCard({
    super.key,
    required this.issue,
    required this.index,
    required this.inText,
    required this.fixed,
    required this.onApply,
  });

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
          Row(
            children: [
              Expanded(
                child: Text(
                  kind.toUpperCase(),
                  style: CapsLabel.smallStyle.copyWith(color: D.blue),
                ),
              ),
              if (fixed)
                Row(
                  key: ValueKey('journal-fixed-$index'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      CupertinoIcons.checkmark_alt,
                      size: 14,
                      color: D.green,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      t.journalFixed,
                      style: D.text(
                        12,
                        weight: FontWeight.w700,
                        color: D.green,
                      ),
                    ),
                  ],
                ),
            ],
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
          if (inText && issue.fix.isNotEmpty) ...[
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: PressFade(
                key: ValueKey('journal-apply-$index'),
                onTap: onApply,
                child: Container(
                  constraints: const BoxConstraints(minHeight: 44),
                  alignment: Alignment.centerLeft,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        CupertinoIcons.wand_stars,
                        size: 16,
                        color: D.blue,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        t.journalApplyFix,
                        style: D.text(
                          14,
                          weight: FontWeight.w700,
                          color: D.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Every check of the day, oldest first: when, how many mistakes, the
/// score. An earlier one opens to read what was written then and how it
/// was marked.
class _Attempts extends StatelessWidget {
  final List<JournalAttempt> attempts;
  const _Attempts({required this.attempts});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final time = MaterialLocalizations.of(context);
    return Column(
      key: const ValueKey('journal-attempts'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CapsLabel(t.journalAttemptsCaps),
        const SizedBox(height: 10),
        Surface(
          radius: 20,
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              for (final (i, a) in attempts.indexed) ...[
                if (i > 0) const Divider(height: 1, indent: 16, color: D.line),
                PressFade(
                  key: ValueKey('journal-attempt-$i'),
                  onTap: i == attempts.length - 1
                      ? null
                      : () => _open(context, a, i + 1),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                i == attempts.length - 1
                                    ? '${t.journalAttempt(i + 1)} · '
                                          '${t.journalAttemptLatest}'
                                    : t.journalAttempt(i + 1),
                                style: D.text(14, weight: FontWeight.w700),
                              ),
                              Text(
                                '${time.formatTimeOfDay(TimeOfDay.fromDateTime(a.review.at.toLocal()))}'
                                ' · ${t.journalIssueCount(a.review.issues.length)}',
                                style: D.text(12.5, color: D.secondary),
                              ),
                            ],
                          ),
                        ),
                        JournalScoreBadge(score: a.review.overall),
                        SizedBox(
                          width: 22,
                          child: i == attempts.length - 1
                              ? null
                              : const Icon(
                                  CupertinoIcons.chevron_right,
                                  size: 15,
                                  color: D.muted,
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  static Future<void> _open(BuildContext context, JournalAttempt a, int n) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        backgroundColor: Colors.transparent,
        builder: (_) => _AttemptSheet(attempt: a, number: n),
      );
}

/// An earlier check read again: the entry as it was then, its mistakes
/// marked, and the feedback it got.
class _AttemptSheet extends StatelessWidget {
  final JournalAttempt attempt;
  final int number;
  const _AttemptSheet({required this.attempt, required this.number});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final text = attempt.text;
    final spans = issueSpans(text, attempt.review.issues);
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: .9,
      maxChildSize: .95,
      builder: (context, scroll) => Container(
        key: const ValueKey('journal-attempt-sheet'),
        decoration: const BoxDecoration(
          color: Palette.settingsPage,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: ListView(
          controller: scroll,
          padding: EdgeInsets.fromLTRB(
            20,
            10,
            20,
            MediaQuery.paddingOf(context).bottom + 24,
          ),
          children: [
            Center(
              child: Container(
                width: 36,
                height: 5,
                decoration: BoxDecoration(
                  color: D.line,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              '${t.journalAttempt(number)} · '
              '${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(attempt.review.at.toLocal()))}',
              style: D.text(20, weight: FontWeight.w800, spacing: -.4),
            ),
            const SizedBox(height: 14),
            CapsLabel(t.journalAttemptText),
            const SizedBox(height: 8),
            Surface(
              radius: 20,
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
              child: Text.rich(
                TextSpan(children: _markedSpans(text, spans)),
                style: D.system(15.5, height: 1.45),
              ),
            ),
            const SizedBox(height: 20),
            _ReviewView(
              review: attempt.review,
              spans: spans,
              text: text,
              onApply: (_) {},
              canApply: false,
            ),
          ],
        ),
      ),
    );
  }
}
