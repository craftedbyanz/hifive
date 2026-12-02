import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../domain/models/models.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'deck_edit_sheet.dart';
import 'dictionary_result_row.dart';
import 'dictionary_screen.dart';

part 'dictionary_phrases.dart';

/// One dictionary entry: every meaning to choose from (up to three go on
/// the card), the learner's own wording, the example and its sources.
/// Adding pops with the card; [deck] null means saved words.
class DictionaryEntryScreen extends StatefulWidget {
  final DictEntry entry;
  final Deck? deck;
  const DictionaryEntryScreen({super.key, required this.entry, this.deck});

  @override
  State<DictionaryEntryScreen> createState() => _DictionaryEntryScreenState();
}

class _DictionaryEntryScreenState extends State<DictionaryEntryScreen> {
  static const maxMeanings = 3;
  late final List<int> _picked = widget.entry.senses.isEmpty ? [] : [0];
  late final _meaning = TextEditingController(text: _joined);
  late bool _editing = widget.entry.needsMeaning;

  /// Whether the learner changed the wording, which then wins over ticks.
  var _edited = false;

  /// The server's full entries for the word (docs/dictionary-plan.md).
  late final Future<List<DictDetail>> _details = AppScope.read(context)
      .dictionaryDetail(widget.entry.word);

  /// This entry's part of speech among [details], once loaded.
  DictDetail? _detail;

  /// Phrases holding the word, from the full entry and the device.
  late final Future<List<_Phrase>> _phrases = _phrasesOf(
    AppScope.read(context),
    widget.entry,
    _details,
  );

  String get _joined => widget.entry.meaningOf(_picked..sort());

  @override
  void dispose() {
    _meaning.dispose();
    super.dispose();
  }

  void _toggle(int i) {
    setState(() {
      if (_picked.contains(i)) {
        if (_picked.length > 1) _picked.remove(i);
      } else if (_picked.length < maxMeanings) {
        _picked.add(i);
      }
      if (!_edited) _meaning.text = _joined;
    });
  }

  void _add() {
    final state = AppScope.read(context);
    final meaning = _meaning.text.trim();
    if (meaning.isEmpty) return;
    // A pack entry without an example takes the first full one.
    final example = widget.entry.example.isEmpty
        ? _detail?.senses
              .expand((s) => s.examples)
              .map((x) => x.text)
              .firstOrNull
        : null;
    final card = state.addFromDictionary(
      widget.entry,
      deck: widget.deck,
      picked: _picked,
      meaning: _edited || widget.entry.needsMeaning ? meaning : null,
      example: example,
    );
    state.feedback.tap();
    Navigator.of(context).pop(card);
  }

  /// Opens the entry of a related word, when the dictionary has it.
  Future<void> _openWord(String word) async {
    final state = AppScope.read(context);
    state.feedback.tap();
    final found = await state.lookupWord(word);
    final hit = found.hits
        .where((h) => h.match != DictMatch.suggestion)
        .firstOrNull;
    if (hit == null || !mounted) return;
    final card = await go<FlashWord>(
      context,
      DictionaryEntryScreen(entry: hit.entry, deck: widget.deck),
    );
    if (card != null && mounted) Navigator.of(context).pop(card);
  }

  /// Opens a phrase's own entry, or, without one, a card to fill in; what
  /// is added is a card of its own, and this word's page stays.
  Future<void> _openPhrase(_Phrase p) async {
    final state = AppScope.read(context);
    state.feedback.tap();
    var entry = p.entry;
    if (entry == null) {
      final found = await state.lookupWord(p.text);
      entry = found.hits
          .where((h) => h.match == DictMatch.exact)
          .firstOrNull
          ?.entry;
    }
    if (!mounted) return;
    final card = entry != null
        ? await go<FlashWord>(
            context,
            DictionaryEntryScreen(entry: entry, deck: widget.deck),
          )
        : await sheet<FlashWord>(
            context,
            AddWordSheet(deck: widget.deck ?? state.savedDeck(), word: p.text),
          );
    if (card != null && mounted) {
      toast(context, context.t.dictPhraseAdded(card.word));
      setState(() {});
    }
  }

  String _source(AppLocalizations t, DictEntry e) {
    final from = e.exampleSource;
    if (from.startsWith('tatoeba:')) {
      final authors = from
          .split(':')
          .skip(3)
          .where((a) => a.isNotEmpty)
          .toSet()
          .join(', ');
      return t.dictTatoebaBy(authors.isEmpty ? 'Tatoeba' : authors);
    }
    return from == 'hifive' ? 'hifive' : 'Wiktionary';
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final e = widget.entry;
    final target =
        widget.deck ??
        state.decks.where((d) => d.id == state.savedId).firstOrNull;
    final holder = state.deckWith(e.word, deck: target);
    final inDeck = holder != null && identical(holder, target);
    final ipa = e.ipa(american: state.americanVoice);
    return AppPage(
      title: e.word,
      background: Palette.settingsPage,
      trailing: RoundButton(
        key: const ValueKey('dict-entry-speak'),
        icon: CupertinoIcons.speaker_2_fill,
        label: t.dictSpeak,
        onTap: () => state.speak(e.word),
      ),
      child: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(e.word, style: D.text(28, weight: FontWeight.w800)),
              if (ipa.isNotEmpty)
                Text(ipa, style: D.text(16, color: D.secondary)),
              Text(
                e.partOfSpeech,
                style: D.text(12, weight: FontWeight.w700, color: D.muted),
              ),
              if (e.level case final level?)
                Text(
                  dictLevel(t, level),
                  style: D.text(
                    12,
                    weight: FontWeight.w700,
                    color: Palette.newPillInk,
                  ),
                ),
            ],
          ),
          if (dictHanja(e) case final hanja?)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                hanja,
                key: const ValueKey('dict-entry-hanja'),
                style: D.text(16, color: D.secondary),
              ),
            ),
          if (holder != null && !inDeck)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                t.dictLearningIn(holder.title),
                style: D.text(13, color: D.green),
              ),
            ),
          const SizedBox(height: 18),
          if (e.senses.isNotEmpty) ...[
            CapsLabel(t.dictPickMeanings.toUpperCase()),
            const SizedBox(height: 8),
            Surface(
              radius: 22,
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Column(
                children: [
                  for (final (i, s) in e.senses.indexed)
                    _SenseRow(
                      key: ValueKey('dict-sense-$i'),
                      sense: s,
                      picked: _picked.contains(i),
                      onTap: () => _toggle(i),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          if (e.definition.isNotEmpty) ...[
            CapsLabel(t.dictDefinition.toUpperCase()),
            const SizedBox(height: 6),
            Text(e.definition, style: D.text(15, color: D.secondary)),
            const SizedBox(height: 14),
          ],
          if (_editing)
            TextField(
              key: const ValueKey('dict-meaning-field'),
              controller: _meaning,
              autofocus: e.needsMeaning,
              maxLines: 3,
              minLines: 1,
              onChanged: (_) => setState(() => _edited = true),
              decoration: InputDecoration(
                hintText: t.dictMeaningHint,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
            )
          else
            Align(
              alignment: Alignment.centerLeft,
              child: PressFade(
                key: const ValueKey('dict-edit-meaning'),
                onTap: () => setState(() => _editing = true),
                child: SizedBox(
                  height: 44,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        CupertinoIcons.pencil,
                        size: 16,
                        color: D.blue,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        t.dictEditMeaning,
                        style: D.text(
                          14,
                          weight: FontWeight.w600,
                          color: D.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          FutureBuilder<List<DictDetail>>(
            future: _details,
            builder: (context, snap) {
              final all = snap.data ?? const <DictDetail>[];
              _detail =
                  all
                      .where(
                        (d) =>
                            d.word == e.word &&
                            d.partOfSpeech == e.partOfSpeech,
                      )
                      .firstOrNull ??
                  all
                      .where((d) => d.partOfSpeech == e.partOfSpeech)
                      .firstOrNull;
              if (snap.connectionState != ConnectionState.done) {
                return Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    t.dictDetailsLoading,
                    style: D.text(13, color: D.muted),
                  ),
                );
              }
              if (_detail case final d? when d.senses.isNotEmpty) {
                return _Details(
                  detail: d,
                  onSpeak: state.speak,
                  onWord: _openWord,
                );
              }
              if (state.user == null && state.dictionaryDetails != null) {
                return Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Text(
                    t.dictSignInForMore,
                    key: const ValueKey('dict-sign-in-for-more'),
                    style: D.text(13, color: D.secondary),
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
          if (e.example.isNotEmpty) ...[
            const SizedBox(height: 16),
            CapsLabel(t.dictExample.toUpperCase()),
            const SizedBox(height: 8),
            Surface(
              radius: 22,
              padding: const EdgeInsets.fromLTRB(16, 12, 6, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          e.example,
                          style: D.system(16, weight: FontWeight.w600),
                        ),
                        if (e.exampleMeaning.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              e.exampleMeaning,
                              style: D.system(15, color: D.secondary),
                            ),
                          ),
                      ],
                    ),
                  ),
                  Semantics(
                    button: true,
                    label: t.dictSpeak,
                    child: PressFade(
                      key: const ValueKey('dict-example-speak'),
                      onTap: () => state.speak(e.example),
                      child: const SizedBox(
                        width: 44,
                        height: 44,
                        child: Icon(
                          CupertinoIcons.speaker_2_fill,
                          size: 18,
                          color: D.secondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          FutureBuilder<List<_Phrase>>(
            future: _phrases,
            builder: (context, snap) {
              final phrases = snap.data ?? const <_Phrase>[];
              return phrases.isEmpty
                  ? const SizedBox.shrink()
                  : _Phrases(phrases: phrases, onOpen: _openPhrase);
            },
          ),
          const SizedBox(height: 14),
          Text(
            t.dictSource(
              {
                if (e.curated) 'hifive' else 'Wiktionary',
                if (e.example.isNotEmpty) _source(t, e),
              }.join(' · '),
            ),
            key: const ValueKey('dict-source'),
            style: D.text(12, color: D.muted),
          ),
          const SizedBox(height: 22),
          ListenableBuilder(
            listenable: _meaning,
            builder: (context, _) => ActionButton(
              inDeck
                  ? t.dictInDeck
                  : t.dictAddToDeck(target?.title ?? savedDeckTitle),
              key: const ValueKey('dict-entry-add'),
              icon: inDeck ? CupertinoIcons.checkmark : CupertinoIcons.plus,
              onTap: inDeck || _meaning.text.trim().isEmpty ? null : _add,
            ),
          ),
        ],
      ),
    );
  }
}

class _SenseRow extends StatelessWidget {
  final DictSense sense;
  final bool picked;
  final VoidCallback onTap;
  const _SenseRow({
    super.key,
    required this.sense,
    required this.picked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Semantics(
      checked: picked,
      child: PressFade(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            children: [
              Icon(
                picked
                    ? CupertinoIcons.checkmark_circle_fill
                    : CupertinoIcons.circle,
                size: 22,
                color: picked ? D.ink : D.muted,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(sense.meaning, style: D.text(15.5)),
                    if (sense.labels.isNotEmpty)
                      Text(
                        sense.labels.map((l) => dictLabel(t, l)).join(' · '),
                        style: D.text(12, color: D.secondary),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The server's full senses of one entry, a card each: the meaning, its
/// explanation in Vietnamese and in English, examples to hear, and related
/// words as chips that open their own entry.
class _Details extends StatelessWidget {
  final DictDetail detail;
  final void Function(String) onSpeak, onWord;
  const _Details({
    required this.detail,
    required this.onSpeak,
    required this.onWord,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Column(
      key: const ValueKey('dict-details'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 20),
        CapsLabel(t.dictDetails.toUpperCase()),
        const SizedBox(height: 8),
        for (final (i, s) in detail.senses.indexed) ...[
          if (i > 0) const SizedBox(height: 10),
          _DetailSense(index: i, sense: s, onSpeak: onSpeak, onWord: onWord),
        ],
      ],
    );
  }
}

class _DetailSense extends StatelessWidget {
  final int index;
  final DictDetailSense sense;
  final void Function(String) onSpeak, onWord;
  const _DetailSense({
    required this.index,
    required this.sense,
    required this.onSpeak,
    required this.onWord,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final s = sense;
    final (defTag, defTitle) = dictDefinitionTag(
      t,
      AppScope.read(context).language,
    );
    return Surface(
      key: ValueKey('dict-detail-$index'),
      radius: 22,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 24,
                height: 24,
                margin: const EdgeInsets.only(top: 1, right: 10),
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: D.ink,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${index + 1}',
                  style: D.text(
                    12,
                    weight: FontWeight.w800,
                    color: Colors.white,
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  s.meanings.join(', '),
                  style: D.text(17, weight: FontWeight.w800, height: 1.3),
                ),
              ),
            ],
          ),
          if (s.labels.isNotEmpty) ...[
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final l in s.labels)
                  _Tag(
                    dictLabel(t, l),
                    color: s.rude && (l == 'vulgar' || l == 'offensive')
                        ? Palette.dangerInk
                        : D.secondary,
                  ),
              ],
            ),
          ],
          if (s.explanation.isNotEmpty)
            _Explain(
              key: ValueKey('dict-explain-vi-$index'),
              tag: 'VI',
              title: t.dictExplainVi,
              color: D.green,
              child: Text(s.explanation, style: D.text(15, height: 1.4)),
            ),
          if (s.definition.isNotEmpty)
            _Explain(
              key: ValueKey('dict-explain-en-$index'),
              tag: defTag,
              title: defTitle,
              color: D.blue,
              child: Text(s.definition, style: D.system(15, height: 1.4)),
            ),
          if (s.examples.isNotEmpty) ...[
            const SizedBox(height: 12),
            for (final x in s.examples.take(2))
              _Example(example: x, onSpeak: onSpeak),
          ],
          if (s.synonyms.isNotEmpty) ...[
            const SizedBox(height: 12),
            _RelatedTitle(t.dictSynonymsTitle, D.green),
            const SizedBox(height: 6),
            _WordChips(
              words: s.synonyms,
              color: D.green,
              keyPrefix: 'dict-synonym',
              onWord: onWord,
            ),
          ],
          if (s.antonyms.isNotEmpty) ...[
            const SizedBox(height: 12),
            _RelatedTitle(t.dictAntonymsTitle, D.orange),
            const SizedBox(height: 6),
            _WordChips(
              words: s.antonyms,
              color: D.orange,
              keyPrefix: 'dict-antonym',
              onWord: onWord,
            ),
          ],
        ],
      ),
    );
  }
}

/// A small rounded tag, for a sense's labels.
class _Tag extends StatelessWidget {
  final String text;
  final Color color;
  const _Tag(this.text, {required this.color});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
    decoration: BoxDecoration(
      color: color.withValues(alpha: .1),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      text,
      style: D.text(11.5, weight: FontWeight.w600, color: color),
    ),
  );
}

/// An explanation in one language: a coloured language tag, its name, and
/// the text under them.
class _Explain extends StatelessWidget {
  final String tag, title;
  final Color color;
  final Widget child;
  const _Explain({
    super.key,
    required this.tag,
    required this.title,
    required this.color,
    required this.child,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                tag,
                style: D.text(10, weight: FontWeight.w800, color: Colors.white),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              title,
              style: D.text(12, weight: FontWeight.w700, color: color),
            ),
          ],
        ),
        const SizedBox(height: 4),
        child,
      ],
    ),
  );
}

/// An example sentence behind a coloured bar, its translation and source;
/// tapping it speaks it.
class _Example extends StatelessWidget {
  final DictExample example;
  final void Function(String) onSpeak;
  const _Example({required this.example, required this.onSpeak});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final x = example;
    final authors = x.source.startsWith('tatoeba:')
        ? x.source.split(':').skip(3).where((a) => a.isNotEmpty).toSet()
        : const <String>{};
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: PressFade(
        onTap: () => onSpeak(x.text),
        child: Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
          decoration: BoxDecoration(
            color: Palette.settingsPage,
            borderRadius: BorderRadius.circular(12),
            border: const Border(left: BorderSide(color: D.blue, width: 3)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      x.text,
                      style: D.system(
                        15,
                        weight: FontWeight.w600,
                        height: 1.35,
                      ),
                    ),
                    if (x.meaning.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Text(
                          x.meaning,
                          style: D.system(14, color: D.secondary, height: 1.35),
                        ),
                      ),
                    if (x.source.startsWith('tatoeba:'))
                      Text(
                        t.dictTatoebaBy(
                          authors.isEmpty ? 'Tatoeba' : authors.join(', '),
                        ),
                        style: D.text(11, color: D.muted),
                      ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(left: 6, top: 2),
                child: Icon(
                  CupertinoIcons.speaker_2_fill,
                  size: 16,
                  color: D.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Đồng nghĩa" or "Trái nghĩa" after a coloured dot.
class _RelatedTitle extends StatelessWidget {
  final String text;
  final Color color;
  const _RelatedTitle(this.text, this.color);

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 7,
        height: 7,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      const SizedBox(width: 6),
      Text(
        text,
        style: D.text(12.5, weight: FontWeight.w700, color: D.secondary),
      ),
    ],
  );
}

/// Related words as tinted chips; tapping one looks it up.
class _WordChips extends StatelessWidget {
  final List<String> words;
  final Color color;
  final String keyPrefix;
  final void Function(String) onWord;
  const _WordChips({
    required this.words,
    required this.color,
    required this.keyPrefix,
    required this.onWord,
  });

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final w in words)
        PressFade(
          key: ValueKey('$keyPrefix-$w'),
          onTap: () => onWord(w),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color.withValues(alpha: .1),
              borderRadius: BorderRadius.circular(99),
              border: Border.all(color: color.withValues(alpha: .25)),
            ),
            child: Text(
              w,
              style: D.system(14, weight: FontWeight.w600, color: D.ink),
            ),
          ),
        ),
    ],
  );
}
