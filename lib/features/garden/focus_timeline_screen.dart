import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../core/design/design.dart';
import '../../domain/garden/garden.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../../widgets/garden/garden_art.dart';
import 'tag_sheet.dart';

/// The focus sessions in [from] to [to], newest first, grouped by local day:
/// each with its plant, title or tag, times, minutes and how it ended.
class FocusTimelineScreen extends StatelessWidget {
  final DateTime from, to;

  /// The period as the garden names it, under the title.
  final String period;
  const FocusTimelineScreen({
    super.key,
    required this.from,
    required this.to,
    required this.period,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final sessions = sessionsIn(state.focusSessions, from, to);
    final days = <DateTime, List<FocusSession>>{};
    for (final s in sessions) {
      days.putIfAbsent(DateUtils.dateOnly(s.start), () => []).add(s);
    }
    return AppPage(
      title: t.gardenSessions,
      child: sessions.isEmpty
          ? EmptyView(
              key: const ValueKey('timeline-empty'),
              title: t.gardenSessionsEmpty,
              subtitle: t.gardenSessionsEmptyHint,
              icon: CupertinoIcons.timer,
            )
          : ListView(
              key: const ValueKey('timeline-list'),
              padding: EdgeInsets.fromLTRB(
                16,
                0,
                16,
                MediaQuery.paddingOf(context).bottom + 24,
              ),
              children: [
                Text(
                  '$period · ${t.gardenSessionsCount(sessions.length)}',
                  textAlign: TextAlign.center,
                  style: D.text(
                    13,
                    weight: FontWeight.w600,
                    color: D.secondary,
                  ),
                ),
                for (final MapEntry(key: day, value: list) in days.entries) ...[
                  const SizedBox(height: 18),
                  CapsLabel(
                    DateFormat.MMMMEEEEd(t.localeName)
                        .format(day)
                        .toUpperCase(),
                  ),
                  const SizedBox(height: 8),
                  Surface(
                    radius: 20,
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      children: [
                        for (final (i, s) in list.indexed) ...[
                          if (i > 0)
                            const Divider(height: 1, indent: 76, color: D.line),
                          _SessionRow(session: s, tag: state.tagById(s.tag)),
                        ],
                      ],
                    ),
                  ),
                ],
              ],
            ),
    );
  }
}

/// Sessions that started in [from] to [to], newest first.
List<FocusSession> sessionsIn(
  List<FocusSession> all,
  DateTime from,
  DateTime to,
) => [
  for (final s in all)
    if (!s.start.isBefore(from) && s.start.isBefore(to)) s,
]..sort((a, b) => b.start.compareTo(a.start));

class _SessionRow extends StatelessWidget {
  final FocusSession session;
  final FocusTag tag;
  const _SessionRow({required this.session, required this.tag});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final s = session;
    final time = DateFormat.Hm(t.localeName);
    final name = tagName(t, tag);
    final (label, color) = switch (s.outcome) {
      FocusOutcome.done => (t.focusOutcomeDone, D.green),
      FocusOutcome.withered => (t.focusOutcomeWithered, Palette.wrong),
      FocusOutcome.cancelled => (t.focusOutcomeCancelled, D.muted),
    };
    final minutes = s.outcome == FocusOutcome.done
        ? t.focusMinutes(s.minutes)
        : t.focusMinutesOf(s.minutes, s.plannedMinutes);
    return Padding(
      key: ValueKey('timeline-session-${s.id}'),
      padding: const EdgeInsets.fromLTRB(8, 6, 14, 6),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            height: 56,
            child: s.planted
                ? TreeArt(
                    species: s.species,
                    size: 56,
                    island: false,
                    animate: false,
                    withered: s.outcome == FocusOutcome.withered,
                    bloom: s.bloomed ? 1 : 0,
                  )
                : const Icon(
                    CupertinoIcons.xmark_circle,
                    size: 24,
                    color: D.muted,
                  ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    // Untitled, the tag names the session: its dot stands in
                    // for the tag chip below.
                    if (s.title.isEmpty) ...[
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: tagColor(tag),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Flexible(
                      child: Text(
                        s.title.isEmpty ? name : s.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: D.text(15, weight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  '${time.format(s.start)} – ${time.format(s.end)} · $minutes',
                  style: D.text(12.5, color: D.secondary),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    if (s.title.isNotEmpty)
                      _Chip(text: name, color: tagColor(tag), dot: true),
                    _Chip(text: label, color: color),
                    if (s.bloomed)
                      _Chip(
                        text: t.focusBloomedTag,
                        color: Palette.menuFocus,
                        icon: CupertinoIcons.sparkles,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A small pill: a tag with its coloured dot, or a word in its status
/// colour on a faint tint of it.
class _Chip extends StatelessWidget {
  final String text;
  final Color color;
  final bool dot;
  final IconData? icon;
  const _Chip({
    required this.text,
    required this.color,
    this.dot = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: dot ? D.background : color.withValues(alpha: .12),
      borderRadius: BorderRadius.circular(99),
      border: dot ? Border.all(color: D.line) : null,
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (dot) ...[
          Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
        ],
        if (icon case final i?) ...[
          Icon(i, size: 11, color: color),
          const SizedBox(width: 3),
        ],
        Text(
          text,
          style: D.text(
            11,
            weight: FontWeight.w700,
            color: dot ? D.ink : color,
          ),
        ),
      ],
    ),
  );
}
