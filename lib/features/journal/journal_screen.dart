import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../core/services/screen_lock.dart';
import '../../domain/journal/journal.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'journal_entry_screen.dart';

/// The journal (docs/journal-plan.md): today's entry first, its idea and
/// the streak, the evening reminder, then earlier days.
class JournalScreen extends StatelessWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final today = AppState.dayKey(state.now());
    final entry = state.journalFor(today);
    final past = state.journalEntries.where((e) => e.day != today).toList();
    final bottom = MediaQuery.paddingOf(context).bottom + 24;
    return AppPage(
      title: t.journalTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('journal-list'),
        padding: EdgeInsets.fromLTRB(20, 4, 20, bottom),
        children: [
          _TodayCard(day: today, entry: entry, streak: state.journalStreak),
          const SizedBox(height: 12),
          const _ReminderRow(),
          const SizedBox(height: 26),
          CapsLabel(t.journalPastCaps),
          const SizedBox(height: 10),
          if (past.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Text(
                t.journalEmpty,
                style: D.text(14, color: D.secondary),
              ),
            )
          else
            for (final e in past) ...[
              _PastRow(entry: e),
              const SizedBox(height: 10),
            ],
        ],
      ),
    );
  }
}

/// The date of [day] (`yyyy-mm-dd`) as the app's language writes it.
String journalDate(BuildContext context, String day) {
  final d = DateTime.parse(day);
  return MaterialLocalizations.of(context).formatFullDate(d);
}

class _TodayCard extends StatelessWidget {
  final String day;
  final JournalEntry? entry;
  final int streak;
  const _TodayCard({
    required this.day,
    required this.entry,
    required this.streak,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.read(context);
    final written = entry != null && entry!.text.trim().isNotEmpty;
    return Surface(
      key: const ValueKey('journal-today'),
      onTap: () => go<void>(context, JournalEntryScreen(day: day)),
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
      radius: 24,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  t.journalToday,
                  style: D.text(20, weight: FontWeight.w800, spacing: -.4),
                ),
              ),
              if (streak > 0)
                Text(
                  t.journalStreak(streak),
                  key: const ValueKey('journal-streak'),
                  style: D.text(12.5, weight: FontWeight.w700, color: D.orange),
                ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            journalDate(context, day),
            style: D.text(12.5, color: D.secondary),
          ),
          const SizedBox(height: 14),
          if (written)
            Text(
              entry!.text.trim(),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: D.system(15, height: 1.4),
            )
          else ...[
            CapsLabel(t.journalIdeaCaps),
            const SizedBox(height: 4),
            Text(
              promptFor(state.language.code, day),
              style: D.system(16, weight: FontWeight.w600, height: 1.35),
            ),
          ],
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                written ? CupertinoIcons.pencil : CupertinoIcons.square_pencil,
                size: 18,
                color: D.blue,
              ),
              const SizedBox(width: 6),
              Text(
                written ? t.journalContinue : t.journalWriteToday,
                style: D.text(14, weight: FontWeight.w700, color: D.blue),
              ),
              const Spacer(),
              if (entry?.review case final r?) _ScoreBadge(score: r.overall),
            ],
          ),
        ],
      ),
    );
  }
}

class _PastRow extends StatelessWidget {
  final JournalEntry entry;
  const _PastRow({required this.entry});

  @override
  Widget build(BuildContext context) => Surface(
    key: ValueKey('journal-day-${entry.day}'),
    onTap: () => go<void>(context, JournalEntryScreen(day: entry.day)),
    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
    radius: 18,
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                journalDate(context, entry.day),
                style: D.text(13, weight: FontWeight.w700),
              ),
              const SizedBox(height: 4),
              Text(
                entry.text.trim(),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: D.system(14, color: D.secondary, height: 1.35),
              ),
            ],
          ),
        ),
        if (entry.review case final r?) ...[
          const SizedBox(width: 12),
          _ScoreBadge(score: r.overall),
        ],
      ],
    ),
  );
}

/// A review's overall score in a pill, green when good.
class _ScoreBadge extends StatelessWidget {
  final int score;
  const _ScoreBadge({required this.score});

  @override
  Widget build(BuildContext context) {
    final color = journalScoreColor(score);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        '$score',
        style: D.text(13, weight: FontWeight.w800, color: color),
      ),
    );
  }
}

/// Green from 80, orange from 50, red below.
Color journalScoreColor(int score) => score >= 80
    ? D.green
    : score >= 50
    ? D.orange
    : Palette.wrong;

/// The evening reminder: on or off, at [AppState.journalTime]. Turned on only
/// if iOS lets hifive send notifications.
class _ReminderRow extends StatelessWidget {
  const _ReminderRow();

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    return Surface(
      padding: const EdgeInsets.fromLTRB(16, 10, 12, 10),
      radius: 18,
      child: Row(
        children: [
          const Icon(CupertinoIcons.bell, size: 20, color: D.ink),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.journalReminder,
                  style: D.text(14.5, weight: FontWeight.w600),
                ),
                Text(
                  t.journalReminderAt(state.journalTime),
                  style: D.text(12.5, color: D.secondary),
                ),
              ],
            ),
          ),
          CupertinoSwitch(
            key: const ValueKey('journal-reminder'),
            value: state.journalReminderOn,
            activeTrackColor: D.green,
            onChanged: (on) async {
              if (!on) return state.setJournalReminder(on: false);
              final denied = t.reminderDenied;
              final allowed = await ScreenLock.askPermission();
              if (allowed == false) {
                if (context.mounted) toast(context, denied);
                return;
              }
              state.setJournalReminder(on: true);
            },
          ),
        ],
      ),
    );
  }
}
