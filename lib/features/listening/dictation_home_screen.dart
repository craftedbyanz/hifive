import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'dictation_recorded_screen.dart';
import 'dictation_screen.dart';

/// "Nghe – Chép" (docs/dictation-plan.md): the four steps of a sentence,
/// the recorded courses (real voices), then lessons by level (the
/// learner's own first), the sentences of the learner's words, and lessons
/// by topic. Those come from the dictionary pack's translated examples,
/// said by the device's voice.
class DictationHomeScreen extends StatelessWidget {
  const DictationHomeScreen({super.key});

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
    return AppPage(
      title: t.dictationTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('dictation-home'),
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          const _Steps(),
          const SizedBox(height: 22),
          const RecordedCourses(),
          if (!ready)
            Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                t.dictationNeedPack,
                key: const ValueKey('dictation-need-pack'),
                style: D.text(14, color: D.secondary, height: 1.4),
              ),
            ),
          CapsLabel(t.dictationLevelsCaps),
          const SizedBox(height: 10),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.35,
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
          const SizedBox(height: 12),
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
            const SizedBox(height: 22),
            CapsLabel(t.dictationTopicsCaps),
            const SizedBox(height: 10),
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
      ),
    );
  }
}

/// The four steps of a sentence, the last one still to come.
class _Steps extends StatelessWidget {
  const _Steps();

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final steps = [
      (CupertinoIcons.headphones, t.dictationStepListen, false),
      (CupertinoIcons.keyboard, t.dictationStepType, false),
      (CupertinoIcons.checkmark_seal, t.dictationStepCheck, false),
      (CupertinoIcons.mic, t.dictationStepSpeak, true),
    ];
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Palette.listenSoft, Colors.white],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Palette.listenSoft),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            t.dictationTagline,
            style: D.text(14.5, weight: FontWeight.w600, height: 1.4),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final (i, (icon, label, soon)) in steps.indexed) ...[
                if (i > 0)
                  const Icon(
                    CupertinoIcons.chevron_right,
                    size: 12,
                    color: D.muted,
                  ),
                Expanded(
                  child: Opacity(
                    opacity: soon ? .5 : 1,
                    child: Column(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(icon, size: 19, color: Palette.listenInk),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${i + 1}. $label',
                          textAlign: TextAlign.center,
                          style: D.text(11.5, weight: FontWeight.w700),
                        ),
                        if (soon) ...[
                          const SizedBox(height: 3),
                          const FittedBox(child: SoonBadge()),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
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
    padding: const EdgeInsets.all(10),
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
              18,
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
