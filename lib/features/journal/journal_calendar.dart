part of 'journal_screen.dart';

/// One month of the journal: a dot under each day written, in the color of
/// its first check's score (hollow when never checked). Tapping a written
/// day, or today, opens it; the arrows or a swipe change the month, from the
/// first one written to this one.
class _Calendar extends StatelessWidget {
  final DateTime month, today, earliest;
  final Map<String, JournalEntry> entries;
  final ValueChanged<DateTime> onMonth;
  final ValueChanged<String> onOpen;
  const _Calendar({
    required this.month,
    required this.today,
    required this.earliest,
    required this.entries,
    required this.onMonth,
    required this.onOpen,
  });

  DateTime get _thisMonth => DateTime(today.year, today.month);
  bool get _canBack => month.isAfter(earliest);
  bool get _canForward => month.isBefore(_thisMonth);

  void _shift(int by) => onMonth(DateTime(month.year, month.month + by));

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final m = MaterialLocalizations.of(context);
    // Weekday names from the locale's first day of the week.
    final first = m.firstDayOfWeekIndex;
    final names = [
      for (var i = 0; i < 7; i++) m.narrowWeekdays[(first + i) % 7],
    ];
    return Surface(
      key: const ValueKey('journal-calendar'),
      radius: 24,
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 12),
      child: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onHorizontalDragEnd: (d) {
          final v = d.primaryVelocity ?? 0;
          if (v > 250 && _canBack) _shift(-1);
          if (v < -250 && _canForward) _shift(1);
        },
        child: Column(
          children: [
            Row(
              children: [
                _MonthArrow(
                  key: const ValueKey('journal-month-back'),
                  icon: CupertinoIcons.chevron_left,
                  label: t.journalPrevMonth,
                  onTap: _canBack ? () => _shift(-1) : null,
                ),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: Text(
                      _capitalized(m.formatMonthYear(month)),
                      key: ValueKey(
                        'journal-month-${month.year}-${month.month}',
                      ),
                      textAlign: TextAlign.center,
                      style: D.text(16, weight: FontWeight.w800, spacing: -.2),
                    ),
                  ),
                ),
                _MonthArrow(
                  key: const ValueKey('journal-month-next'),
                  icon: CupertinoIcons.chevron_right,
                  label: t.journalNextMonth,
                  onTap: _canForward ? () => _shift(1) : null,
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                for (final n in names)
                  Expanded(
                    child: Text(
                      n,
                      textAlign: TextAlign.center,
                      style: D.text(
                        11.5,
                        weight: FontWeight.w700,
                        color: D.muted,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              switchInCurve: Curves.easeOutCubic,
              transitionBuilder: (child, a) =>
                  FadeTransition(opacity: a, child: child),
              child: _MonthGrid(
                key: ValueKey(month),
                month: month,
                first: first,
                today: today,
                entries: entries,
                onOpen: onOpen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthArrow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;
  const _MonthArrow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: PressFade(
      onTap: onTap,
      child: SizedBox.square(
        dimension: 44,
        child: Icon(icon, size: 18, color: onTap == null ? D.line : D.ink),
      ),
    ),
  );
}

class _MonthGrid extends StatelessWidget {
  final DateTime month, today;
  final int first;
  final Map<String, JournalEntry> entries;
  final ValueChanged<String> onOpen;
  const _MonthGrid({
    super.key,
    required this.month,
    required this.first,
    required this.today,
    required this.entries,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    // DateTime.weekday is 1 (Monday) to 7 (Sunday); the locale's index is
    // 0 (Sunday) to 6.
    final lead =
        (DateTime(month.year, month.month).weekday % 7 - first + 7) % 7;
    final length = DateTime(month.year, month.month + 1, 0).day;
    final todayKey = AppState.dayKey(today);
    final cells = <Widget>[
      for (var i = 0; i < lead; i++) const SizedBox.shrink(),
      for (var d = 1; d <= length; d++)
        _DayCell(
          day: AppState.dayKey(DateTime(month.year, month.month, d, 12)),
          number: d,
          todayKey: todayKey,
          entries: entries,
          onOpen: onOpen,
        ),
    ];
    final rows = <Widget>[];
    for (var i = 0; i < cells.length; i += 7) {
      final row = cells.sublist(i, math.min(i + 7, cells.length));
      rows.add(
        Row(
          children: [
            for (final c in row) Expanded(child: c),
            for (var k = row.length; k < 7; k++) const Spacer(),
          ],
        ),
      );
    }
    return Column(children: rows);
  }
}

class _DayCell extends StatelessWidget {
  final String day, todayKey;
  final int number;
  final Map<String, JournalEntry> entries;
  final ValueChanged<String> onOpen;
  const _DayCell({
    required this.day,
    required this.number,
    required this.todayKey,
    required this.entries,
    required this.onOpen,
  });

  @override
  Widget build(BuildContext context) {
    final entry = entries[day];
    final isToday = day == todayKey;
    final future = day.compareTo(todayKey) > 0;
    final score = entry?.firstReview?.overall;
    final color = score == null ? D.blue : journalScoreColor(score);
    final open = entry != null || isToday;
    return PressFade(
      key: ValueKey('journal-cal-$day'),
      onTap: open ? () => onOpen(day) : null,
      child: SizedBox(
        height: 46,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 30,
              height: 30,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isToday ? D.ink : null,
              ),
              child: Text(
                '$number',
                style: D.text(
                  14,
                  weight: entry != null || isToday
                      ? FontWeight.w700
                      : FontWeight.w500,
                  color: isToday
                      ? Colors.white
                      : future
                      ? D.line
                      : entry != null
                      ? D.ink
                      : D.muted,
                ),
              ),
            ),
            const SizedBox(height: 3),
            SizedBox.square(
              dimension: 6,
              child: entry == null
                  ? null
                  : DecoratedBox(
                      key: ValueKey('journal-dot-$day'),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: score == null ? null : color,
                        border: score == null
                            ? Border.all(color: color, width: 1.4)
                            : null,
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

/// [text] with its first letter in capitals ("tháng 12 năm 2026" →
/// "Tháng 12 năm 2026").
String _capitalized(String text) =>
    text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
