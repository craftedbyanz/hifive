import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../domain/game/game.dart';
import '../../domain/models/models.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

/// The word games of "Trò chơi từ vựng".
enum VocabGame {
  /// FlowLetter: put a word's letters (or syllables) back in order.
  flow,

  /// Chọn từ: a Vietnamese meaning and four words to pick from.
  choice,
}

/// What the setup sheet hands back: the words to play, the round's title
/// and, for Chọn từ, whether questions are timed.
class GameSetup {
  final List<FlashWord> words;
  final String title;
  final bool timed;
  const GameSetup(this.words, this.title, {this.timed = true});
}

/// Before a round of [game]: where its words come from (today's due
/// words, a deck, a dictionary topic) and, for Chọn từ, whether each
/// question is timed. Closes with the [GameSetup] picked, so the round
/// opens once the sheet is gone.
class GameSetupSheet extends StatefulWidget {
  final VocabGame game;
  const GameSetupSheet({super.key, required this.game});

  @override
  State<GameSetupSheet> createState() => _GameSetupSheetState();
}

class _GameSetupSheetState extends State<GameSetupSheet> {
  var _timed = true;
  String? _loading;

  bool get _flow => widget.game == VocabGame.flow;

  /// The words of [words] the game can play: FlowLetter needs two tiles.
  List<FlashWord> _playable(Iterable<FlashWord> words) => [
    for (final w in words)
      if (!_flow || flowTiles(w.word).length > 1) w,
  ];

  /// The fewest words a round needs.
  int get _least => _flow ? 1 : 2;

  void _pick(List<FlashWord> words, String title) =>
      Navigator.pop(context, GameSetup(words, title, timed: _timed));

  Future<void> _topic(AppState state, String id, String name) async {
    setState(() => _loading = id);
    final words = _playable(await state.topicWords(id));
    if (!mounted) return;
    setState(() => _loading = null);
    _pick(words, name);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final due = _playable(state.dueWords(state.now())).take(20).toList();
    final decks = [
      for (final d in state.decks)
        if (_playable(d.words).length >= _least) (d, _playable(d.words)),
    ];
    return Column(
      key: ValueKey('game-setup-${widget.game.name}'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SheetTitle(_flow ? t.gameSetupFlow : t.choiceTitle),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
          child: Text(
            _flow ? t.flowTagline : '${t.choiceTagline} ${t.choicePlayHint}',
            style: D.text(14, color: D.secondary, height: 1.4),
          ),
        ),
        if (!_flow)
          SwitchListTile.adaptive(
            key: const ValueKey('choice-timed'),
            value: _timed,
            onChanged: (v) => setState(() => _timed = v),
            title: Text(t.choiceTimed(choiceSeconds)),
            subtitle: Text(t.choiceRelaxed),
            activeTrackColor: D.green,
          ),
        if (due.length >= _least)
          ListTile(
            key: const ValueKey('game-due'),
            leading: const Icon(
              CupertinoIcons.arrow_2_circlepath,
              color: D.green,
            ),
            title: Text(t.gameDueWords),
            subtitle: Text('${t.wordsCount(due.length)} · ${t.gameDueHint}'),
            onTap: () => _pick(due, t.gameDueWords),
          ),
        if (decks.isEmpty)
          Padding(
            key: const ValueKey('game-no-decks'),
            padding: const EdgeInsets.symmetric(vertical: 20),
            child: Text(
              t.noDecks,
              textAlign: TextAlign.center,
              style: D.text(15, color: D.secondary),
            ),
          )
        else ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
            child: CapsLabel(t.choiceDecksCaps),
          ),
          for (final (deck, words) in decks)
            ListTile(
              key: ValueKey('game-deck-${deck.id}'),
              leading: const Icon(Icons.style_rounded),
              title: Text(deck.title),
              subtitle: Text(t.wordsCount(words.length)),
              onTap: () => _pick(List.of(words), deck.title),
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
                    key: ValueKey('game-topic-$id'),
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
