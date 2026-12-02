part of 'journal_screen.dart';

/// The last 30 days: the average score and its change from the 30 days
/// before, a line through each checked day's score, and the three scores
/// with how many mistakes of each kind were found.
class _ProgressCard extends StatelessWidget {
  final JournalProgress progress;
  const _ProgressCard({required this.progress});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final p = progress;
    final average = p.average;
    return Surface(
      key: const ValueKey('journal-progress'),
      radius: 24,
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: CapsLabel(t.journalProgressCaps)),
              Text(
                t.journalWrittenDays(p.written),
                style: D.text(12, color: D.muted),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (average == null || p.points.length < 2)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Text(
                t.journalProgressEmpty,
                key: const ValueKey('journal-progress-empty'),
                style: D.text(14, color: D.secondary, height: 1.4),
              ),
            )
          else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '$average',
                  key: const ValueKey('journal-average'),
                  style: D.text(
                    34,
                    weight: FontWeight.w800,
                    spacing: -1,
                    color: journalScoreColor(average),
                  ),
                ),
                const SizedBox(width: 8),
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    t.journalAverage,
                    style: D.text(13, color: D.secondary),
                  ),
                ),
                const Spacer(),
                if (p.change case final c? when c != 0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: _Change(change: c),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 92,
              width: double.infinity,
              child: CustomPaint(
                key: const ValueKey('journal-chart'),
                painter: _ScoreLine(
                  points: p.points,
                  days: p.days,
                  last: DateTime.parse(p.points.last.day),
                ),
              ),
            ),
            const SizedBox(height: 12),
            JournalScoreBar(
              label: t.journalGrammar,
              score: p.grammar,
              note: t.journalIssueCount(p.grammarIssues),
            ),
            JournalScoreBar(
              label: t.journalSpelling,
              score: p.spelling,
              note: t.journalIssueCount(p.spellingIssues),
            ),
            JournalScoreBar(
              label: t.journalNaturalness,
              score: p.naturalness,
              note: t.journalIssueCount(p.naturalnessIssues),
            ),
            const SizedBox(height: 6),
            Text(t.journalProgressNote, style: D.text(11.5, color: D.muted)),
          ],
        ],
      ),
    );
  }
}

class _Change extends StatelessWidget {
  final int change;
  const _Change({required this.change});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final up = change > 0;
    final color = up ? D.green : Palette.wrong;
    return Container(
      key: const ValueKey('journal-change'),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            up
                ? CupertinoIcons.arrow_up_right
                : CupertinoIcons.arrow_down_right,
            size: 13,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            up ? t.journalChangeUp(change) : t.journalChangeDown(change.abs()),
            style: D.text(12, weight: FontWeight.w700, color: color),
          ),
        ],
      ),
    );
  }
}

/// The checked days' scores over [days] days ending at the last point: a
/// line with a soft fill under it, a dot on each day, the last one ringed;
/// faint guides at 50 and 80, where the colors change.
class _ScoreLine extends CustomPainter {
  final List<JournalPoint> points;
  final int days;
  final DateTime last;
  const _ScoreLine({
    required this.points,
    required this.days,
    required this.last,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const pad = 6.0;
    final w = size.width - pad * 2, h = size.height - pad * 2;
    final end = DateTime(last.year, last.month, last.day);
    double x(String day) {
      final d = DateTime.parse(day);
      final back = end.difference(DateTime(d.year, d.month, d.day)).inDays;
      return pad + w * (1 - back / math.max(1, days - 1));
    }

    double y(int score) => pad + h * (1 - score / 100);
    final guide = Paint()
      ..color = D.line
      ..strokeWidth = 1;
    for (final s in const [50, 80]) {
      canvas.drawLine(Offset(pad, y(s)), Offset(size.width - pad, y(s)), guide);
    }
    final offsets = [for (final p in points) Offset(x(p.day), y(p.score))];
    // A smooth line: each segment a cubic with flat handles.
    final line = Path()..moveTo(offsets.first.dx, offsets.first.dy);
    for (var i = 1; i < offsets.length; i++) {
      final a = offsets[i - 1], b = offsets[i];
      final mid = (a.dx + b.dx) / 2;
      line.cubicTo(mid, a.dy, mid, b.dy, b.dx, b.dy);
    }
    final fill = Path.from(line)
      ..lineTo(offsets.last.dx, size.height)
      ..lineTo(offsets.first.dx, size.height)
      ..close();
    canvas.drawPath(
      fill,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [D.blue.withValues(alpha: .16), D.blue.withValues(alpha: 0)],
        ).createShader(Offset.zero & size),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = D.blue
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round,
    );
    for (final (i, o) in offsets.indexed) {
      final color = journalScoreColor(points[i].score);
      final lastOne = i == offsets.length - 1;
      canvas.drawCircle(o, lastOne ? 5.5 : 3.5, Paint()..color = Colors.white);
      canvas.drawCircle(o, lastOne ? 4 : 2.6, Paint()..color = color);
    }
  }

  @override
  bool shouldRepaint(_ScoreLine old) =>
      old.points != points || old.days != days || old.last != last;
}
