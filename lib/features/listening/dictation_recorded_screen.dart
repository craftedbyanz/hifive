import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictation/recorded.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'dictation_screen.dart';

/// A recorded course's name in the interface language; tests' names stay
/// as they are.
String recordedCourseName(AppLocalizations t, RecordedCourse course) =>
    switch (course.slug) {
      'english-conversations' => t.dictationCourseConversations,
      'short-stories' => t.dictationCourseStories,
      'stories-for-kids' => t.dictationCourseKids,
      'numbers' => t.dictationCourseNumbers,
      'spelling-names' => t.dictationCourseSpelling,
      'news' => t.dictationCourseNews,
      'toeic' => 'TOEIC',
      'ielts-listening' => 'IELTS Listening',
      'toefl-listening' => 'TOEFL Listening',
      'medical-english-oet' => t.dictationCourseMedical,
      'ted-ed' => 'TED-Ed',
      'youtube' => t.dictationCourseYoutube,
      _ => course.title,
    };

IconData _courseIcon(String slug) => switch (slug) {
  'english-conversations' => CupertinoIcons.chat_bubble_2_fill,
  'short-stories' || 'stories-for-kids' => CupertinoIcons.book_fill,
  'numbers' => CupertinoIcons.number,
  'spelling-names' => CupertinoIcons.textformat_abc,
  'news' => CupertinoIcons.news_solid,
  'medical-english-oet' => CupertinoIcons.heart_fill,
  'ted-ed' || 'youtube' => CupertinoIcons.play_rectangle_fill,
  _ => CupertinoIcons.doc_text_fill,
};

/// "Nghe – Chép"'s recorded courses (docs/dictation-plan.md): real voices,
/// each lesson's audio downloaded when it is opened. Hidden when the
/// studied language has none.
class RecordedCourses extends StatefulWidget {
  /// Courses open in Nói theo.
  final bool shadowing;
  const RecordedCourses({super.key, this.shadowing = false});

  @override
  State<RecordedCourses> createState() => _RecordedCoursesState();
}

class _RecordedCoursesState extends State<RecordedCourses> {
  late final AppState _app = AppScope.read(context);
  late Future<List<RecordedCourse>> _courses = _app.recordedCourses();
  var _downloading = false;
  String? _lang;

  @override
  void initState() {
    super.initState();
    unawaited(_app.refreshRecorded());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final state = AppScope.of(context);
    // A pack just installed, or another language studied: read it again.
    if ((_downloading && !state.recordedDownloading) ||
        (_lang != null && _lang != state.language.code)) {
      _courses = _app.recordedCourses();
      if (_lang != state.language.code) unawaited(_app.refreshRecorded());
    }
    _downloading = state.recordedDownloading;
    _lang = state.language.code;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return FutureBuilder<List<RecordedCourse>>(
      future: _courses,
      builder: (context, snap) {
        final courses = snap.data ?? const <RecordedCourse>[];
        if (courses.isEmpty) {
          if (!_downloading) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(bottom: 22),
            child: Row(
              children: [
                const CupertinoActivityIndicator(),
                const SizedBox(width: 10),
                Text(
                  t.dictationRecordedLoading,
                  key: const ValueKey('dictation-recorded-loading'),
                  style: D.text(14, color: D.secondary),
                ),
              ],
            ),
          );
        }
        return Padding(
          padding: const EdgeInsets.only(bottom: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CapsLabel(t.dictationRecordedCaps),
              const SizedBox(height: 4),
              Text(
                t.dictationRecordedHint,
                style: D.text(13, color: D.secondary, height: 1.35),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 2.3,
                children: [
                  for (final c in courses)
                    _CourseTile(
                      key: ValueKey('dictation-course-${c.slug}'),
                      course: c,
                      onTap: () => go<void>(
                        context,
                        RecordedCourseScreen(
                          course: c,
                          shadowing: widget.shadowing,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CourseTile extends StatelessWidget {
  final RecordedCourse course;
  final VoidCallback onTap;
  const _CourseTile({super.key, required this.course, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Surface(
      onTap: onTap,
      radius: 18,
      padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              color: Palette.listenSoft,
              shape: BoxShape.circle,
            ),
            child: Icon(
              _courseIcon(course.slug),
              size: 17,
              color: Palette.listenInk,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recordedCourseName(t, course),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: D.text(13.5, weight: FontWeight.w700, height: 1.2),
                ),
                Text(
                  t.dictationLessonCount(course.lessons),
                  style: D.text(11.5, color: D.secondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// A recorded course's lessons by section, filtered by level, with how far
/// the learner got and whether the audio is on the device.
class RecordedCourseScreen extends StatefulWidget {
  final RecordedCourse course;

  /// Opens in Nói theo instead of Chép.
  final bool shadowing;
  const RecordedCourseScreen({
    super.key,
    required this.course,
    this.shadowing = false,
  });

  @override
  State<RecordedCourseScreen> createState() => _RecordedCourseScreenState();
}

class _RecordedCourseScreenState extends State<RecordedCourseScreen> {
  late final AppState _app = AppScope.read(context);
  late final Future<List<RecordedLesson>> _lessons = _app.recordedLessons(
    widget.course.id,
  );
  Map<int, RecordedProgress> _progress = const {};
  Set<String> _downloaded = const {};
  String? _level;

  /// Lessons open to shadow rather than to write down.
  late var _shadow = widget.shadowing;

  @override
  void initState() {
    super.initState();
    unawaited(_refresh());
  }

  Future<void> _refresh() async {
    final progress = await _app.recordedProgress();
    final downloaded = await _app.recordedDownloaded();
    if (mounted) {
      setState(() {
        _progress = progress;
        _downloaded = downloaded;
      });
    }
  }

  Future<void> _open(RecordedLesson lesson) async {
    await go<void>(
      context,
      DictationScreen(
        title: lesson.title,
        recorded: lesson,
        shadowing: _shadow,
      ),
    );
    await _refresh();
  }

  Future<void> _storage() async {
    final t = context.t;
    final bytes = await _app.recordedAudioBytes();
    if (!mounted) return;
    final mb = bytes / 1e6;
    final size = mb >= 10 ? '${mb.round()} MB' : '${mb.toStringAsFixed(1)} MB';
    final ok = await confirm(
      context,
      t.dictationStorageTitle,
      t.dictationStorageText(size),
      action: t.dictationStorageDelete,
      destructive: true,
    );
    if (!ok) return;
    await _app.clearRecordedAudio();
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return AppPage(
      title: recordedCourseName(t, widget.course),
      background: Palette.settingsPage,
      trailing: IconButton(
        key: const ValueKey('dictation-storage'),
        tooltip: t.dictationStorage,
        icon: const Icon(CupertinoIcons.arrow_down_circle),
        onPressed: _storage,
      ),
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
          final rows = <Object>[];
          String? section;
          for (final l in shown) {
            if (l.section != section) rows.add(section = l.section);
            rows.add(l);
          }
          return CustomScrollView(
            key: const ValueKey('dictation-lessons'),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 6),
                sliver: SliverToBoxAdapter(
                  child: CupertinoSlidingSegmentedControl<bool>(
                    key: const ValueKey('recorded-mode'),
                    groupValue: _shadow,
                    onValueChanged: (v) => setState(() => _shadow = v ?? false),
                    children: {
                      for (final (shadow, icon, label) in [
                        (false, CupertinoIcons.keyboard, t.dictationTitle),
                        (true, CupertinoIcons.mic, t.shadowTitle),
                      ])
                        shadow: Padding(
                          key: ValueKey(
                            shadow ? 'recorded-shadow' : 'recorded-dictation',
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(icon, size: 16, color: Palette.listenInk),
                              const SizedBox(width: 6),
                              Text(
                                label,
                                style: D.text(14, weight: FontWeight.w700),
                              ),
                            ],
                          ),
                        ),
                    },
                  ),
                ),
              ),
              if (levels.length > 1)
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 48,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.fromLTRB(20, 4, 20, 6),
                      children: [
                        for (final lv in [null, ...levels])
                          Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: ChoiceChip(
                              key: ValueKey('dictation-filter-${lv ?? 'all'}'),
                              label: Text(lv ?? t.dictationAllLevels),
                              selected: _level == lv,
                              onSelected: (_) => setState(() => _level = lv),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              SliverPadding(
                padding: EdgeInsets.fromLTRB(
                  20,
                  4,
                  20,
                  MediaQuery.paddingOf(context).bottom + 24,
                ),
                sliver: SliverList.builder(
                  itemCount: rows.length,
                  itemBuilder: (context, i) => switch (rows[i]) {
                    final String title => Padding(
                      padding: EdgeInsets.only(top: i == 0 ? 4 : 18, bottom: 8),
                      child: CapsLabel(title.toUpperCase()),
                    ),
                    final RecordedLesson l => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: _LessonRow(
                        key: ValueKey('dictation-lesson-${l.id}'),
                        lesson: l,
                        progress: _progress[l.id],
                        downloaded: _downloaded.contains(l.file),
                        onTap: () => _open(l),
                      ),
                    ),
                    _ => const SizedBox.shrink(),
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _LessonRow extends StatelessWidget {
  final RecordedLesson lesson;
  final RecordedProgress? progress;
  final bool downloaded;
  final VoidCallback onTap;
  const _LessonRow({
    super.key,
    required this.lesson,
    required this.progress,
    required this.downloaded,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final p = progress;
    final Widget status;
    if (p != null && p.finished) {
      status = PillBadge('${p.best}%', color: D.green);
    } else if (p != null && p.next > 0) {
      status = PillBadge(
        '${p.next}/${lesson.sentences}',
        color: Palette.listenInk,
      );
    } else {
      status = Icon(
        downloaded
            ? CupertinoIcons.checkmark_circle_fill
            : CupertinoIcons.cloud_download,
        size: 20,
        color: downloaded ? Palette.listenInk : D.muted,
      );
    }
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
                    recordedLength(lesson.ms),
                    t.dictationSentenceCount(lesson.sentences),
                  ].join(' · '),
                  style: D.text(12, color: D.secondary),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          status,
        ],
      ),
    );
  }
}
