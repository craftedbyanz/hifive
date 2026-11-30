import 'package:flutter/cupertino.dart';

import '../../core/design/design.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/repositories.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'deck_edit_sheet.dart';
import 'deck_screen.dart';
import 'word_count_picker.dart';

/// Makes a deck from a suggested topic (Home's "Hifive đề xuất"): the
/// learner only chooses how many words, and the dictionary on the device
/// picks them at random for their level from [topics] (none: anywhere in
/// the dictionary, for "Làm tôi bất ngờ"). Then the new deck opens.
Future<void> openTopicDeck(
  BuildContext context, {
  required String title,
  required int icon,
  required List<String> topics,
}) async {
  final deck = await sheet<Deck>(
    context,
    TopicDeckSheet(title: title, icon: icon, topics: topics),
  );
  if (deck == null || !context.mounted) return;
  toast(context, context.t.deckGenerated(deck.words.length));
  await go<void>(context, DeckScreen(deck: deck));
}

class TopicDeckSheet extends StatefulWidget {
  final String title;

  /// The new deck's icon, by its number in [deckIcons].
  final int icon;
  final List<String> topics;
  const TopicDeckSheet({
    super.key,
    required this.title,
    required this.icon,
    required this.topics,
  });

  @override
  State<TopicDeckSheet> createState() => _TopicDeckSheetState();
}

class _TopicDeckSheetState extends State<TopicDeckSheet> {
  static const maxCards = 50;
  var count = 10;
  var making = false;

  Future<void> _make() async {
    final state = AppScope.read(context), t = context.t;
    setState(() => making = true);
    try {
      final deck = await state.topicDeck(
        topics: widget.topics,
        title: widget.title,
        description: t.deckFromTopic,
        icon: widget.icon,
        count: count,
      );
      state.feedback.success();
      if (mounted) Navigator.pop(context, deck);
    } on GenerateException {
      if (!mounted) return;
      setState(() => making = false);
      toast(context, t.generateNoWords);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final surprise = widget.topics.isEmpty;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        23,
        14,
        23,
        MediaQuery.paddingOf(context).bottom + 24,
      ),
      child: Column(
        key: const ValueKey('topic-deck-sheet'),
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: surprise ? Palette.chipSpecial : Palette.settingsPage,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  surprise
                      ? CupertinoIcons.sparkles
                      : deckIcons[widget.icon.clamp(0, deckIcons.length - 1)],
                  size: 21,
                  color: surprise ? Palette.chipSpecialIcon : D.ink,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.title,
                  style: D.text(21, weight: FontWeight.w800, spacing: -.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            surprise ? t.surpriseSheetBody : t.topicSheetBody,
            style: D.text(14, color: D.secondary, height: 1.4),
          ),
          const SizedBox(height: 26),
          WordCountPicker(
            value: count,
            max: maxCards,
            onChanged: (v) => setState(() => count = v),
          ),
          const SizedBox(height: 28),
          ActionButton(
            making ? t.generatingDeck : t.deckCreate,
            key: const ValueKey('topic-deck-create'),
            icon: CupertinoIcons.sparkles,
            onTap: making || !state.topicDecks ? null : _make,
          ),
          if (!state.topicDecks) ...[
            const SizedBox(height: 10),
            Text(
              t.dictDownloading,
              textAlign: TextAlign.center,
              style: D.text(12.5, color: D.muted),
            ),
          ],
        ],
      ),
    );
  }
}
