import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictation/recorded.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'dictation_recorded_screen.dart';
import 'dictation_screen.dart';

/// "Nghe – Chép", the listening page's second tab (docs/dictation-plan.md):
/// what it is in a line, its steps and a nudge to practise daily, the recorded lesson left halfway,
/// the recorded courses (real voices), then short sentences said by the
/// device's voice: by level (the learner's own marked), the learner's own
/// words, and by topic, from the dictionary pack's translated examples.
class DictationHome extends StatelessWidget {
  const DictationHome({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final mine = state.dictationLevel;
    final ready = state.dictionaryReady;
    void open(String title, {String? level, String? topic}) => go<void>(
      context,
      DictationScreen(title: title, level: level, topic: topic),
    );
    return Column(
      key: const ValueKey('dictation-home'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.dictationTagline,
          style: D.text(14, color: D.secondary, height: 1.4),
        ),
        const SizedBox(height: 10),
        const _Steps(),
        const SizedBox(height: 12),
        const _DailyTip(),
        const SizedBox(height: 22),
        const _Continue(),
        const RecordedCourses(),
        CapsLabel(t.dictationSentencesCaps),
        const SizedBox(height: 4),
        Text(
          t.dictationSentencesHint,
          style: D.text(13, color: D.secondary, height: 1.35),
        ),
        const SizedBox(height: 10),
        if (!ready)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(
              t.dictationNeedPack,
              key: const ValueKey('dictation-need-pack'),
              style: D.text(14, color: D.secondary, height: 1.4),
            ),
          ),
        GridView.count(
          crossAxisCount: 3,
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.6,
          children: [
            for (final level in state.dictationLevels)
              _LevelTile(
                key: ValueKey('dictation-level-$level'),
                name: dictLevel(t, level),
                mine: level == mine,
                onTap: ready
                    ? () => open(dictLevel(t, level), level: level)
                    : null,
              ),
          ],
        ),
        const SizedBox(height: 10),
        Surface(
          key: const ValueKey('dictation-mine'),
          onTap: () => open(t.dictationMine),
          radius: 20,
          padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
          child: Row(
            children: [
              const Icon(
                CupertinoIcons.square_stack_3d_up_fill,
                color: Palette.listenInk,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      t.dictationMine,
                      style: D.text(15, weight: FontWeight.w700),
                    ),
                    Text(
                      t.dictationMineHint,
                      style: D.text(12.5, color: D.secondary),
                    ),
                  ],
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
        if (ready) ...[
          const SizedBox(height: 16),
          Text(
            t.dictationTopicsCaps,
            style: D.text(12, weight: FontWeight.w700, color: D.secondary),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final id in dictTopics)
                ActionChip(
                  key: ValueKey('dictation-topic-$id'),
                  label: Text(topicName(t, id)),
                  onPressed: () => open(topicName(t, id), topic: id),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// The steps of a sentence in one line; reading aloud is marked as coming
/// where the phone can't recognise speech (Android for now).
class _Steps extends StatefulWidget {
  const _Steps();

  @override
  State<_Steps> createState() => _StepsState();
}

class _StepsState extends State<_Steps> {
  var _speakSoon = false;

  @override
  void initState() {
    super.initState();
    unawaited(
      AppScope.read(context).speechAccess().then((a) {
        if (mounted && a == SpeechAccess.unsupported) {
          setState(() => _speakSoon = true);
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final steps = [
      (CupertinoIcons.headphones, t.dictationStepListen),
      (CupertinoIcons.keyboard, t.dictationStepType),
      (CupertinoIcons.checkmark_seal, t.dictationStepCheck),
    ];
    Widget step(IconData icon, String label, {bool soon = false}) => Opacity(
      opacity: soon ? .5 : 1,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: Palette.listenInk),
          const SizedBox(width: 4),
          Text(label, style: D.text(12.5, weight: FontWeight.w700)),
        ],
      ),
    );
    const arrow = Padding(
      padding: EdgeInsets.symmetric(horizontal: 6),
      child: Icon(CupertinoIcons.chevron_right, size: 11, color: D.muted),
    );
    return Container(
      key: const ValueKey('dictation-steps'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Palette.listenSoft,
        borderRadius: BorderRadius.circular(16),
      ),
      // One line, made smaller where it wouldn't fit.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            for (final (i, (icon, label)) in steps.indexed) ...[
              if (i > 0) arrow,
              step(icon, label),
            ],
            arrow,
            step(CupertinoIcons.mic, t.dictationStepSpeak, soon: _speakSoon),
            if (_speakSoon) ...[
              const SizedBox(width: 6),
              const SizedBox(height: 18, child: FittedBox(child: SoonBadge())),
            ],
          ],
        ),
      ),
    );
  }
}

/// The recorded lesson the learner left halfway, to go on with.
class _Continue extends StatefulWidget {
  const _Continue();

  @override
  State<_Continue> createState() => _ContinueState();
}

class _ContinueState extends State<_Continue> {
  late final AppState _app = AppScope.read(context);
  late Future<(RecordedLesson, RecordedProgress)?> _last = _app.recordedLast();
  int? _saves;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Progress saved in a lesson: read the lesson to go on with again.
    final saves = AppScope.of(context).recordedSaves;
    if (_saves != null && _saves != saves) _last = _app.recordedLast();
    _saves = saves;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return FutureBuilder<(RecordedLesson, RecordedProgress)?>(
      future: _last,
      builder: (context, snap) {
        final last = snap.data;
        if (last == null) return const SizedBox.shrink();
        final (lesson, progress) = last;
        return Padding(
          padding: const EdgeInsets.only(bottom: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CapsLabel(t.dictationContinueCaps),
              const SizedBox(height: 10),
              Surface(
                key: const ValueKey('dictation-continue'),
                onTap: () => go<void>(
                  context,
                  DictationScreen(title: lesson.title, recorded: lesson),
                ),
                radius: 20,
                padding: const EdgeInsets.fromLTRB(16, 14, 14, 14),
                child: Row(
                  children: [
                    const Icon(
                      CupertinoIcons.play_circle_fill,
                      size: 30,
                      color: Palette.listenInk,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lesson.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: D.text(15, weight: FontWeight.w700),
                          ),
                          Text(
                            lesson.section,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: D.text(12.5, color: D.secondary),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    PillBadge(
                      '${progress.next}/${lesson.sentences}',
                      color: Palette.listenInk,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LevelTile extends StatelessWidget {
  final String name;
  final bool mine;
  final VoidCallback? onTap;
  const _LevelTile({
    super.key,
    required this.name,
    required this.mine,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Surface(
    onTap: onTap,
    radius: 18,
    padding: const EdgeInsets.all(8),
    child: Opacity(
      opacity: onTap == null ? .45 : 1,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: D.text(
              17,
              weight: FontWeight.w800,
              color: mine ? Palette.listenInk : D.ink,
            ),
          ),
          if (mine)
            Text(
              context.t.dictationYourLevel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: D.text(11, weight: FontWeight.w600, color: D.secondary),
            ),
        ],
      ),
    ),
  );
}

/// A reminder that little and often works: at least 30 minutes a day.
class _DailyTip extends StatelessWidget {
  const _DailyTip();

  @override
  Widget build(BuildContext context) => DecoratedBox(
    key: const ValueKey('dictation-daily-tip'),
    decoration: BoxDecoration(
      color: Palette.listenSoft,
      borderRadius: BorderRadius.circular(14),
    ),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
      child: Row(
        children: [
          const Icon(
            CupertinoIcons.clock_fill,
            size: 18,
            color: Palette.listenInk,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              context.t.dictationDailyTip,
              style: D.text(
                13.5,
                weight: FontWeight.w600,
                color: Palette.listenInk,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
