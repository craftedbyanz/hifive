part of 'dictionary_entry_screen.dart';

/// A phrase holding the word: its text, and its own entry when the
/// dictionary has one.
typedef _Phrase = ({String text, DictEntry? entry});

/// The phrases of [word]: the full entry's first (when signed in), then
/// those with an entry of their own on the device, one each.
Future<List<_Phrase>> _phrasesOf(
  AppState state,
  DictEntry word,
  Future<List<DictDetail>> details,
) async {
  final (all, own) = await (
    details.then((d) => d, onError: (_) => const <DictDetail>[]),
    state.phrasesFor(word.word),
  ).wait;
  final detail =
      all.where((d) => d.partOfSpeech == word.partOfSpeech).firstOrNull ??
      all.firstOrNull;
  final byKey = {for (final e in own) dictKey(e.word): e};
  final seen = <String>{};
  return [
    for (final p in detail?.phrases ?? const <String>[])
      if (seen.add(dictKey(p))) (text: p, entry: byKey[dictKey(p)]),
    for (final e in own)
      if (seen.add(dictKey(e.word))) (text: e.word, entry: e),
  ].take(16).toList();
}

/// "Cụm từ": chips that open each phrase's entry, so it can be learned as a
/// card of its own; a phrase already in a deck carries a tick.
class _Phrases extends StatelessWidget {
  final List<_Phrase> phrases;
  final ValueChanged<_Phrase> onOpen;
  const _Phrases({required this.phrases, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    return Column(
      key: const ValueKey('dict-phrases'),
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 18),
        CapsLabel(t.dictPhrases.toUpperCase()),
        const SizedBox(height: 4),
        Text(
          t.dictPhrasesHint,
          style: D.text(12.5, color: D.secondary, height: 1.35),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final p in phrases)
              _PhraseChip(
                phrase: p,
                learning: state.deckWith(p.text) != null,
                onTap: () => onOpen(p),
              ),
          ],
        ),
      ],
    );
  }
}

class _PhraseChip extends StatelessWidget {
  final _Phrase phrase;
  final bool learning;
  final VoidCallback onTap;
  const _PhraseChip({
    required this.phrase,
    required this.learning,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: PressFade(
      key: ValueKey('dict-phrase-${phrase.text}'),
      onTap: onTap,
      child: Container(
        constraints: const BoxConstraints(minHeight: 36),
        padding: const EdgeInsets.fromLTRB(12, 6, 10, 6),
        decoration: BoxDecoration(
          color: learning
              ? D.green.withValues(alpha: .1)
              : D.blue.withValues(alpha: .1),
          borderRadius: BorderRadius.circular(99),
          border: Border.all(
            color: (learning ? D.green : D.blue).withValues(alpha: .25),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                phrase.text,
                style: D.system(14, weight: FontWeight.w600, color: D.ink),
              ),
            ),
            const SizedBox(width: 5),
            Icon(
              learning ? CupertinoIcons.checkmark_alt : CupertinoIcons.plus,
              key: ValueKey(
                learning
                    ? 'dict-phrase-in-deck-${phrase.text}'
                    : 'dict-phrase-add-${phrase.text}',
              ),
              size: 14,
              color: learning ? D.green : D.blue,
            ),
          ],
        ),
      ),
    ),
  );
}
