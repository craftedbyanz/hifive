import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../domain/game/game.dart';
import '../../domain/models/models.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'choice_screen.dart';

/// Before a "Chọn từ" round: where its words come from (today's due words,
/// a deck, a dictionary topic) and whether each question is timed.
class ChoiceSetupSheet extends StatefulWidget {
  /// Opens the round; the sheet closes first.
  final void Function(ChoiceScreen round) onPlay;
  const ChoiceSetupSheet({super.key, required this.onPlay});

  @override
  State<ChoiceSetupSheet> createState() => _ChoiceSetupSheetState();
}

class _ChoiceSetupSheetState extends State<ChoiceSetupSheet> {
  var _timed = true;
  String? _loading;

  void _play(List<FlashWord> words, String title) {
    Navigator.pop(context);
    widget.onPlay(ChoiceScreen(words: words, title: title, timed: _timed));
  }

  Future<void> _topic(AppState state, String id, String name) async {
    setState(() => _loading = id);
    final words = await state.topicWords(id);
    if (!mounted) return;
    setState(() => _loading = null);
    _play(words, name);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final due = state.dueWords(state.now()).take(20).toList();
    final decks = state.decks.where((d) => d.words.length >= 2).toList();
    return Column(
      key: const ValueKey('choice-setup'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTitle(t.choiceTitle),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Text(
            '${t.choiceTagline} ${t.choicePlayHint}',
            style: D.text(14, color: D.secondary, height: 1.4),
          ),
        ),
        SwitchListTile.adaptive(
          key: const ValueKey('choice-timed'),
          value: _timed,
          onChanged: (v) => setState(() => _timed = v),
          title: Text(t.choiceTimed(choiceSeconds)),
          subtitle: Text(t.choiceRelaxed),
          activeTrackColor: D.green,
        ),
        if (due.isNotEmpty)
          ListTile(
            key: const ValueKey('choice-due'),
            leading: const Icon(
              CupertinoIcons.arrow_2_circlepath,
              color: D.green,
            ),
            title: Text(t.gameDueWords),
            subtitle: Text(t.wordsCount(due.length)),
            onTap: () => _play(due, t.gameDueWords),
          ),
        if (decks.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            child: CapsLabel(t.choiceDecksCaps),
          ),
          for (final deck in decks)
            ListTile(
              key: ValueKey('choice-deck-${deck.id}'),
              leading: const Icon(Icons.style_rounded),
              title: Text(deck.title),
              subtitle: Text(t.wordsCount(deck.words.length)),
              onTap: () => _play(List.of(deck.words), deck.title),
            ),
        ],
        if (state.dictionaryReady) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
            child: CapsLabel(t.choiceTopicsCaps),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final id in dictTopics)
                  ActionChip(
                    key: ValueKey('choice-topic-$id'),
                    avatar: _loading == id
                        ? const CupertinoActivityIndicator(radius: 7)
                        : null,
                    label: Text(topicName(t, id)),
                    onPressed: _loading != null
                        ? null
                        : () => _topic(state, id, topicName(t, id)),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
