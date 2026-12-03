import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictation/recorded.dart';
import '../../domain/reading/reading.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../listening/listening.dart' show recordedCourseName;
import 'read_screen.dart';

/// "Đọc hiểu" (docs/learning-methods-plan.md, step 5): the SQ3R steps, the
/// texts due for review today, and the prose courses of the recorded pack
/// (stories, news, talks) to read from.
class ReadingScreen extends StatefulWidget {
  const ReadingScreen({super.key});

  @override
  State<ReadingScreen> createState() => _ReadingScreenState();
}

class _ReadingScreenState extends State<ReadingScreen> {
  late final AppState _app = AppScope.read(context);
  late Future<List<RecordedCourse>> _courses = _app.readingCourseList();
  var _downloading = false;

  @override
  void initState() {
    super.initState();
    unawaited(_app.refreshRecorded());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final state = AppScope.of(context);
    // The pack just arrived: read the courses again.
    if (_downloading && !state.recordedDownloading) {
      _courses = _app.readingCourseList();
    }
    _downloading = state.recordedDownloading;
  }

  Future<void> _review(ReadingRecord r) async {
    final lesson = await _app.recordedLesson(r.lesson);
    if (!mounted || lesson == null) return;
    await go<void>(context, ReadScreen(lesson: lesson, review: true));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final due = state.readingsDue;
    return AppPage(
      title: t.readingTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('reading-home'),
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          const Sq3rSteps(),
          const SizedBox(height: 10),
          Text(
            t.readingIntro,
            style: D.text(14, color: D.secondary, height: 1.45),
          ),
          if (due.isNotEmpty) ...[
            const SizedBox(height: 20),
            CapsLabel(t.readingDueCaps(due.length).toUpperCase()),
            const SizedBox(height: 8),
            for (final r in due)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Surface(
                  key: ValueKey('reading-due-${r.lesson}'),
                  onTap: () => _review(r),
                  radius: 16,
                  padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
                  child: Row(
                    children: [
                      const Icon(
                        CupertinoIcons.arrow_counterclockwise,
                        size: 18,
                        color: Palette.listenInk,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          r.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: D.text(14.5, weight: FontWeight.w700),
                        ),
                      ),
                      const Icon(
                        CupertinoIcons.chevron_right,
                        size: 16,
                        color: D.muted,
                      ),
                    ],
                  ),
                ),
              ),
          ],
          const SizedBox(height: 20),
          FutureBuilder<List<RecordedCourse>>(
            future: _courses,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Center(child: CupertinoActivityIndicator());
              }
              final courses = snap.data ?? const <RecordedCourse>[];
              if (courses.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      if (state.recordedDownloading) ...[
                        const CupertinoActivityIndicator(),
                        const SizedBox(width: 10),
                      ],
                      Expanded(
                        child: Text(
                          state.recordedDownloading
                              ? t.dictationRecordedLoading
                              : t.readingNoTexts,
                          key: const ValueKey('reading-empty'),
                          style: D.text(14, color: D.secondary, height: 1.4),
                        ),
                      ),
                    ],
                  ),
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CapsLabel(t.readingCoursesCaps.toUpperCase()),
                  const SizedBox(height: 8),
                  for (final c in courses)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Surface(
                        key: ValueKey('reading-course-${c.slug}'),
                        onTap: () =>
                            go<void>(context, ReadingCourseScreen(course: c)),
                        radius: 16,
                        padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                recordedCourseName(t, c),
                                style: D.text(15, weight: FontWeight.w700),
                              ),
                            ),
                            Text(
                              t.readingTextCount(c.lessons),
                              style: D.text(12.5, color: D.secondary),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              CupertinoIcons.chevron_right,
                              size: 16,
                              color: D.muted,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

/// The five SQ3R steps in a line; [current] (0–4) marked.
class Sq3rSteps extends StatelessWidget {
  final int? current;
  const Sq3rSteps({super.key, this.current});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final labels = [
      t.sq3rSurvey,
      t.sq3rQuestion,
      t.sq3rRead,
      t.sq3rRecite,
      t.sq3rReview,
    ];
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        key: const ValueKey('sq3r-steps'),
        children: [
          for (final (i, label) in labels.indexed) ...[
            if (i > 0)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Icon(
                  CupertinoIcons.chevron_right,
                  size: 10,
                  color: D.muted,
                ),
              ),
            Container(
              key: ValueKey('sq3r-step-$i'),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: i == current ? Palette.listenInk : Palette.listenSoft,
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(
                label,
                style: D.text(
                  12.5,
                  weight: FontWeight.w700,
                  color: i == current ? Colors.white : D.ink,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A course's texts by level, each with how much was recalled.
class ReadingCourseScreen extends StatefulWidget {
  final RecordedCourse course;
  const ReadingCourseScreen({super.key, required this.course});

  @override
  State<ReadingCourseScreen> createState() => _ReadingCourseScreenState();
}

class _ReadingCourseScreenState extends State<ReadingCourseScreen> {
  late final Future<List<RecordedLesson>> _lessons = AppScope.read(context)
      .recordedLessons(widget.course.id);
  String? _level;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    return AppPage(
      title: recordedCourseName(t, widget.course),
      background: Palette.settingsPage,
      child: FutureBuilder<List<RecordedLesson>>(
        future: _lessons,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CupertinoActivityIndicator());
          }
          final all = snap.data ?? const <RecordedLesson>[];
          final levels = {
            for (final l in all)
              if (l.level != null) l.level!,
          }.toList()..sort();
          final shown = [
            for (final l in all)
              if (_level == null || l.level == _level) l,
          ];
          return ListView(
            key: const ValueKey('reading-texts'),
            padding: EdgeInsets.fromLTRB(
              20,
              4,
              20,
              MediaQuery.paddingOf(context).bottom + 24,
            ),
            children: [
              if (levels.length > 1) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final lv in [null, ...levels])
                      ChoiceChip(
                        key: ValueKey('reading-filter-${lv ?? 'all'}'),
                        label: Text(lv ?? t.dictationAllLevels),
                        selected: _level == lv,
                        onSelected: (_) => setState(() => _level = lv),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              for (final l in shown)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _TextRow(
                    key: ValueKey('reading-text-${l.id}'),
                    lesson: l,
                    record: state.readingOf(l.id),
                    onTap: () => go<void>(context, ReadScreen(lesson: l)),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _TextRow extends StatelessWidget {
  final RecordedLesson lesson;
  final ReadingRecord? record;
  final VoidCallback onTap;
  const _TextRow({
    super.key,
    required this.lesson,
    required this.record,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final r = record;
    final best = r?.best;
    return Surface(
      onTap: onTap,
      radius: 16,
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: D.text(14.5, weight: FontWeight.w700, height: 1.25),
                ),
                const SizedBox(height: 3),
                Text(
                  [
                    ?lesson.level,
                    t.readingMinutes(readingMinutes(lesson.ms * 150 ~/ 60000)),
                  ].join(' · '),
                  style: D.text(12, color: D.secondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (best != null)
            PillBadge('$best%', color: best >= 70 ? D.green : D.orange)
          else if (r != null)
            const Icon(
              CupertinoIcons.checkmark_circle_fill,
              size: 20,
              color: Palette.listenInk,
            )
          else
            const Icon(CupertinoIcons.book, size: 18, color: D.muted),
        ],
      ),
    );
  }
}
