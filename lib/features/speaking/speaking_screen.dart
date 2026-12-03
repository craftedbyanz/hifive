import 'package:flutter/cupertino.dart';

import '../../core/design/design.dart';
import '../../domain/speaking/speaking.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'talk_screen.dart';

/// "Luyện nói 4-3-2" (docs/learning-methods-plan.md, step 3): what the
/// method is, and the topics to talk about in the study language.
class SpeakingScreen extends StatelessWidget {
  const SpeakingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final topics = speakingTopics(state.language);
    return AppPage(
      title: t.speakTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('speak-topics'),
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          Container(
            key: const ValueKey('speak-intro'),
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            decoration: BoxDecoration(
              color: Palette.listenSoft,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    for (final (i, m) in const [4, 3, 2].indexed) ...[
                      if (i > 0)
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6),
                          child: Icon(
                            CupertinoIcons.chevron_right,
                            size: 12,
                            color: D.muted,
                          ),
                        ),
                      PillBadge(t.speakMinutes(m), color: Palette.listenInk),
                    ],
                  ],
                ),
                const SizedBox(height: 10),
                Text(t.speakIntro, style: D.text(14, height: 1.45)),
              ],
            ),
          ),
          const SizedBox(height: 18),
          if (topics.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                t.speakSoon,
                key: const ValueKey('speak-soon'),
                textAlign: TextAlign.center,
                style: D.text(15, color: D.secondary, height: 1.4),
              ),
            )
          else ...[
            CapsLabel(t.speakPickTopic.toUpperCase()),
            const SizedBox(height: 8),
            for (final topic in topics)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Surface(
                  key: ValueKey('speak-topic-${topic.id}'),
                  onTap: () => go<void>(context, TalkScreen(topic: topic)),
                  radius: 16,
                  padding: const EdgeInsets.fromLTRB(14, 14, 12, 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          topic.title,
                          style: D.system(15.5, weight: FontWeight.w600),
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
        ],
      ),
    );
  }
}
