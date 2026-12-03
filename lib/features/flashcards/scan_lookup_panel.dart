import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;

import '../../core/design/design.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/sentence_translator.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'deck_edit_sheet.dart';
import 'dictionary_entry_screen.dart';
import 'dictionary_result_row.dart';
import 'dictionary_screen.dart' show savedDeckTitle;

/// Cards added during one dictionary visit, by entry id (or `manual:<id>`),
/// shared by the dictionary and its scan so the count and undo agree.
typedef AddedWords = Map<String, (Deck, FlashWord)>;

/// The meaning of a word picked in a scanned photo or the live camera,
/// shown under it while the photo stays in view: the best few entries with
/// 🔊 and [+], or a way to type the word in. A card added here takes the
/// [sentence] it was found in as its example. When [translatable], the
/// whole sentence can be put into Vietnamese ([AppState.translateSentence]).
class ScanLookupPanel extends StatefulWidget {
  final String query;
  final String sentence;

  /// Shown above the results (the live camera's words to pick from).
  final Widget? header;

  /// Where cards go; null means saved words.
  final Deck? deck;
  final AddedWords added;
  final VoidCallback onClose;
  final bool translatable;
  const ScanLookupPanel({
    super.key,
    required this.query,
    required this.sentence,
    required this.deck,
    required this.added,
    required this.onClose,
    this.header,
    this.translatable = true,
  });

  @override
  State<ScanLookupPanel> createState() => _ScanLookupPanelState();
}

class _ScanLookupPanelState extends State<ScanLookupPanel> {
  Future<DictResult>? _result;

  /// The sentence in Vietnamese, once asked for.
  Future<String>? _translation;

  @override
  void initState() {
    super.initState();
    _lookUp();
  }

  @override
  void didUpdateWidget(ScanLookupPanel old) {
    super.didUpdateWidget(old);
    if (old.query != widget.query) _lookUp();
    if (old.sentence != widget.sentence) _translation = null;
  }

  void _translate() {
    final state = AppScope.read(context);
    state.feedback.tap();
    // Its failure is shown by the FutureBuilder, which listens only from
    // the next frame.
    final translation = state.translateSentence(widget.sentence)..ignore();
    setState(() {
      _translation = translation;
    });
  }

  void _lookUp() {
    _result = widget.query.isEmpty
        ? null
        : AppScope.read(context).lookupWord(widget.query);
  }

  Deck? _target(AppState state) =>
      widget.deck ??
      state.decks.where((d) => d.id == state.savedId).firstOrNull;

  String get _example => widget.sentence.isEmpty ? '' : widget.sentence;

  Future<void> _add(DictEntry entry) async {
    final state = AppScope.read(context);
    if (entry.needsMeaning) {
      final deck = widget.deck ?? state.savedDeck();
      final card = await sheet<FlashWord>(
        context,
        AddWordSheet(deck: deck, entry: entry),
      );
      if (card != null && mounted) _remember(entry.id, entry.word, deck, card);
      return;
    }
    final card = state.addFromDictionary(
      entry,
      deck: widget.deck,
      example: _example.isEmpty ? null : _example,
    );
    state.feedback.tap();
    _remember(entry.id, entry.word, _target(state)!, card);
  }

  void _remember(String id, String word, Deck deck, FlashWord card) {
    AppScope.read(context).rememberLookup(word);
    setState(() => widget.added[id] = (deck, card));
  }

  void _undo(DictEntry entry) {
    final added = widget.added.remove(entry.id);
    if (added == null) return;
    AppScope.read(context).removeWord(added.$1, added.$2);
    setState(() {});
  }

  Future<void> _open(DictEntry entry) async {
    final state = AppScope.read(context);
    final card = await go<FlashWord>(
      context,
      DictionaryEntryScreen(entry: entry, deck: widget.deck),
    );
    if (card != null && mounted) {
      _remember(entry.id, entry.word, _target(state)!, card);
    }
  }

  Future<void> _manual() async {
    final state = AppScope.read(context);
    final deck = widget.deck ?? state.savedDeck();
    final card = await sheet<FlashWord>(
      context,
      AddWordSheet(deck: deck, word: widget.query),
    );
    if (card != null && mounted) {
      _remember('manual:${card.id}', card.word, deck, card);
    }
  }

  DictAddState _addState(AppState state, DictEntry entry) {
    if (widget.added.containsKey(entry.id)) return DictAddState.added;
    final target = _target(state);
    final holder = state.deckWith(entry.word, deck: target);
    if (holder != null && identical(holder, target)) {
      return DictAddState.inDeck;
    }
    return DictAddState.add;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final bottom = MediaQuery.paddingOf(context).bottom;
    return Container(
      key: const ValueKey('scan-panel'),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * .5,
      ),
      decoration: const BoxDecoration(
        color: Palette.settingsPage,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 6, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.query.isEmpty ? t.scanPickWord : widget.query,
                    key: const ValueKey('scan-query'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: D.text(
                      widget.query.isEmpty ? 15 : 20,
                      weight: widget.query.isEmpty
                          ? FontWeight.w600
                          : FontWeight.w800,
                      color: widget.query.isEmpty ? D.secondary : D.ink,
                    ),
                  ),
                ),
                Semantics(
                  button: true,
                  label: t.close,
                  child: PressFade(
                    key: const ValueKey('scan-panel-close'),
                    onTap: widget.onClose,
                    child: const SizedBox(
                      width: 44,
                      height: 44,
                      child: Icon(
                        CupertinoIcons.xmark,
                        size: 18,
                        color: D.secondary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_example.isNotEmpty && widget.header == null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
              child: Text(
                '“$_example”',
                key: const ValueKey('scan-sentence'),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: D.text(13.5, color: D.secondary),
              ),
            ),
          if (widget.header case final header?)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 2, 20, 6),
              child: header,
            ),
          if (widget.translatable && _example.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 2, 20, 2),
              child: _translation == null
                  ? _TranslateButton(onTap: _translate)
                  : FutureBuilder<String>(
                      future: _translation,
                      builder: (context, snap) =>
                          _Translation(snap: snap, onRetry: _translate),
                    ),
            ),
          Flexible(
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.fromLTRB(20, 8, 20, bottom + 16),
              children: [
                if (_result case final result?)
                  FutureBuilder<DictResult>(future: result, builder: _results),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _results(BuildContext context, AsyncSnapshot<DictResult> snap) {
    final t = context.t;
    if (snap.connectionState != ConnectionState.done) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 24),
        child: Center(child: CupertinoActivityIndicator()),
      );
    }
    final state = AppScope.of(context);
    final result = snap.data;
    final hits = switch (result?.outcome) {
      DictOutcome.found || DictOutcome.meaning => result!.hits.take(3),
      DictOutcome.suggestions => result!.hits.take(3),
      _ => const <DictHit>[],
    };
    final target = _target(state);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (hits.isEmpty)
          Padding(
            key: const ValueKey('scan-not-found'),
            padding: const EdgeInsets.fromLTRB(4, 4, 4, 12),
            child: Text(
              t.dictNotFound(widget.query),
              style: D.text(15, weight: FontWeight.w700),
            ),
          ),
        if (result?.outcome == DictOutcome.suggestions)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
            child: CapsLabel(t.dictDidYouMean.toUpperCase()),
          ),
        for (final (i, h) in hits.indexed)
          DictResultRow(
            key: ValueKey('dict-result-${h.entry.id}'),
            hit: h,
            featured: i == 0,
            american: state.americanVoice,
            deckName: target?.title ?? savedDeckTitle,
            addState: _addState(state, h.entry),
            learningIn: switch (state.deckWith(h.entry.word, deck: target)) {
              final holder? when !identical(holder, target) => holder.title,
              _ => null,
            },
            onTap: () => _open(h.entry),
            onAdd: () => _add(h.entry),
            onUndo: () => _undo(h.entry),
            onSpeak: () => state.speak(h.entry.word),
          ),
        if (hits.isEmpty)
          DictManualRow(label: t.dictManual(widget.query), onTap: _manual),
      ],
    );
  }
}

class _TranslateButton extends StatelessWidget {
  final VoidCallback onTap;
  const _TranslateButton({required this.onTap});

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: PressFade(
      key: const ValueKey('scan-translate'),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(CupertinoIcons.globe, size: 16, color: D.blue),
            const SizedBox(width: 6),
            Text(
              context.t.scanTranslate,
              style: D.text(14, weight: FontWeight.w700, color: D.blue),
            ),
          ],
        ),
      ),
    ),
  );
}

/// The sentence in Vietnamese, or why it couldn't be translated, with a
/// way to try again.
class _Translation extends StatelessWidget {
  final AsyncSnapshot<String> snap;
  final VoidCallback onRetry;
  const _Translation({required this.snap, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    if (snap.connectionState != ConnectionState.done) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: Align(
          alignment: Alignment.centerLeft,
          child: CupertinoActivityIndicator(key: ValueKey('scan-translating')),
        ),
      );
    }
    if (snap.data case final text? when !snap.hasError) {
      return Container(
        key: const ValueKey('scan-translation'),
        margin: const EdgeInsets.only(top: 4, bottom: 2),
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(text, style: D.text(15, height: 1.4)),
      );
    }
    final error = snap.error;
    final message = switch (error) {
      TranslateException(error: TranslateError.dailyLimit) =>
        t.scanTranslateLimit,
      TranslateException(error: TranslateError.unauthorized) =>
        t.scanTranslateSignIn,
      _ => t.scanTranslateFailed,
    };
    final retry =
        error is! TranslateException ||
        error.error == TranslateError.unavailable;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              message,
              key: const ValueKey('scan-translation-error'),
              style: D.text(13.5, color: D.secondary, height: 1.35),
            ),
          ),
          if (retry)
            PressFade(
              key: const ValueKey('scan-translate-retry'),
              onTap: onRetry,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Text(
                  t.retry,
                  style: D.text(14, weight: FontWeight.w700, color: D.blue),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
