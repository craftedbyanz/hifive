import 'dart:async';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/repositories.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../community/community.dart';
import 'deck_edit_sheet.dart';
import 'deck_screen.dart';
import 'deck_topics.dart';
import 'dictionary_search_bar.dart';
import 'word_count_picker.dart';

part 'deck_generate_parts.dart';

class DeckListScreen extends StatelessWidget {
  const DeckListScreen({super.key});

  /// Adds a deck someone shared, then opens it.
  static Future<void> _import(BuildContext context) async {
    final deck = await sheet<Deck>(context, const ImportDeckSheet());
    if (deck == null || !context.mounted) return;
    toast(context, context.t.importAdded(deck.title));
    await go<void>(context, DeckScreen(deck: deck));
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    return Stack(
      children: [
        Positioned.fill(
          child: HeaderScrollPage(
            title: context.t.menuFlashcards,
            titleSize: 16.5,
            trailing: state.shares == null
                ? null
                : Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      HeaderRoundButton(
                        key: const ValueKey('deck-explore'),
                        icon: CupertinoIcons.globe,
                        iconSize: 22,
                        label: context.t.communityTitle,
                        onTap: () => go<void>(
                          context,
                          CommunityScreen(
                            onOpenDeck: (c, deck) =>
                                go<void>(c, DeckScreen(deck: deck)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      HeaderRoundButton(
                        key: const ValueKey('deck-import'),
                        icon: CupertinoIcons.tray_arrow_down,
                        iconSize: 22,
                        label: context.t.importDeck,
                        onTap: () => _import(context),
                      ),
                    ],
                  ),
            background: Palette.settingsPage,
            padding: const EdgeInsets.fromLTRB(24, 137, 24, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // The dictionary, under the title rather than as a fourth
                // header button, which covered the title.
                const DictionarySearchBar(key: ValueKey('deck-dictionary')),
                const SizedBox(height: 20),
                if (state.decks.isEmpty)
                  SizedBox(
                    height: 440,
                    // hifive's decks come from the catalog: without them,
                    // most likely it hasn't loaded, so it can be fetched.
                    child: EmptyView(
                      title: context.t.noDecks,
                      subtitle: state.catalog == null
                          ? context.t.noDecksBody
                          : context.t.catalogFailed,
                      action: state.catalog == null
                          ? null
                          : const _CatalogRetry(),
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, c) => Wrap(
                      spacing: 15,
                      runSpacing: 20,
                      children: [
                        for (final deck in state.decks)
                          SizedBox(
                            width: (c.maxWidth - 15) / 2,
                            child: _DeckCard(deck: deck),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
        Positioned(
          right: 24,
          bottom: 66,
          child: Semantics(
            label: context.t.addDeck,
            child: Tooltip(
              message: context.t.addDeck,
              triggerMode: TooltipTriggerMode.manual,
              child: PressFade(
                onTap: () async {
                  final deck = await deckForm(context);
                  if (deck != null && context.mounted) {
                    await go<void>(context, DeckScreen(deck: deck));
                  }
                },
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Palette.deckFab,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: D.ink.withValues(alpha: .18),
                        blurRadius: 16,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    size: 34,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// "Thử lại" for the catalog, with a spinner while it loads.
class _CatalogRetry extends StatefulWidget {
  const _CatalogRetry();
  @override
  State<_CatalogRetry> createState() => _CatalogRetryState();
}

class _CatalogRetryState extends State<_CatalogRetry> {
  var _loading = false;

  Future<void> _retry() async {
    setState(() => _loading = true);
    await AppScope.read(context).refreshCatalog(force: true);
    if (mounted) setState(() => _loading = false);
  }

  @override
  Widget build(BuildContext context) => _loading
      ? const CupertinoActivityIndicator()
      : ActionButton(
          context.t.retry,
          key: const ValueKey('deck-catalog-retry'),
          onTap: _retry,
        );
}

class _DeckCard extends StatelessWidget {
  final Deck deck;
  const _DeckCard({required this.deck});
  @override
  Widget build(BuildContext context) => PressFade(
    key: ValueKey('deck-${deck.id}'),
    onTap: () => go<void>(context, DeckScreen(deck: deck)),
    child: Container(
      height: 128,
      padding: const EdgeInsets.fromLTRB(15, 15, 15, 0),
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedSuperellipseBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        shadows: [
          BoxShadow(
            color: D.ink.withValues(alpha: .025),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Palette.settingsPage,
                  shape: BoxShape.circle,
                ),
                child: Icon(deckIcon(deck), size: 22, color: D.ink),
              ),
              Container(
                height: 24,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Palette.settingsPanel,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text(
                      '${deck.words.length}',
                      style: D.text(
                        12,
                        weight: FontWeight.w500,
                        color: Palette.settingsMuted,
                        height: 1,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(
                      CupertinoIcons.rectangle_stack_fill,
                      size: 14,
                      color: Palette.settingsHint,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 21),
          Text(
            deck.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: D.text(13.3, weight: FontWeight.w700, height: 20 / 13.3),
          ),
          const SizedBox(height: 2),
          Text(
            deck.description,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: D.text(10.2, color: Palette.settingsHint, height: 16 / 10.2),
          ),
        ],
      ),
    ),
  );
}

/// New Deck. Returns a deck made empty for the learner to fill.
Future<Deck?> deckForm(BuildContext context) => showModalBottomSheet<Deck>(
  context: context,
  isScrollControlled: true,
  showDragHandle: false,
  backgroundColor: Colors.transparent,
  barrierColor: Palette.sheetBarrier,
  elevation: 0,
  builder: (ctx) => Padding(
    padding: EdgeInsets.fromLTRB(
      9,
      0,
      9,
      9 + MediaQuery.viewInsetsOf(ctx).bottom,
    ),
    child: const _DeckForm(),
  ),
);

class _DeckForm extends StatefulWidget {
  const _DeckForm();
  @override
  State<_DeckForm> createState() => _DeckFormState();
}

class _DeckFormState extends State<_DeckForm> {
  /// The most words one deck made with AI takes (`worker/src/generate.ts`).
  static const maxCards = 50;
  // Owned by this state because the sheet still builds while it animates closed.
  final title = TextEditingController();
  int count = 10;

  /// The new deck's icon, by its number in [deckIcons].
  int icon = 0;

  /// Where the sheet is: the form, AI picking the words (a game to play
  /// meanwhile), or the words found, to choose from before they're added.
  _Stage stage = _Stage.form;
  bool get generating => stage != _Stage.form;

  /// The deck AI made, not added yet, and the ids of its words kept.
  Deck? draft;

  /// Why making the deck failed while the learner was playing: the game
  /// goes on and says so, and "Tiếp tục" goes back to the form.
  String? failure;
  Set<String> picked = {};

  /// The dictionary topic the name is (`dictTopics`): its words come from
  /// the dictionary on the device. Any other name asks AI.
  String? topic;

  @override
  void dispose() {
    title.dispose();
    super.dispose();
  }

  /// Makes an empty deck with the name and icon chosen, to fill by hand.
  void _create() {
    final name = title.text.trim();
    if (name.isEmpty) return;
    final state = AppScope.read(context);
    final deck = Deck(
      id: state.newId(),
      title: name,
      description: context.t.deckMine,
      icon: icon,
      language: state.language.code,
      words: [],
    );
    state.addDeck(deck);
    Navigator.pop(context, deck);
  }

  /// Asks for the words (AI, or the dictionary for one of its topics)
  /// while the cloud turns, then shows them to choose from. A failure goes
  /// back to the form and says why.
  Future<void> _generate() async {
    final name = title.text.trim();
    if (name.isEmpty || generating) return;
    final state = AppScope.read(context), t = context.t;
    FocusScope.of(context).unfocus();
    setState(() {
      stage = _Stage.generating;
      draft = null;
      failure = null;
    });
    try {
      final deck = topic != null && state.topicDecks
          ? await state.topicDeck(
              topics: [topic!],
              title: name,
              description: t.deckFromTopic,
              icon: icon,
              count: count,
              add: false,
            )
          : await state.generateDeck(
              title: name,
              description: t.deckMadeWithAi,
              icon: icon,
              count: count,
              add: false,
            );
      if (!mounted) return;
      state.feedback.success();
      setState(() {
        draft = deck;
        picked = {for (final w in deck.words) w.id};
        // Mid-game, the game says so and goes on.
        if (stage == _Stage.generating) stage = _Stage.review;
      });
    } on GenerateException catch (e) {
      if (!mounted) return;
      final why = switch (e.error) {
        GenerateError.dailyLimit => t.generateDailyLimit,
        GenerateError.noWords => t.generateNoWords,
        GenerateError.unavailable ||
        GenerateError.unauthorized => t.generateFailed,
      };
      // A game in progress is never closed for it.
      if (stage == _Stage.game) {
        setState(() => failure = why);
        return;
      }
      setState(() => stage = _Stage.form);
      toast(context, why);
    }
  }

  /// Adds the deck with the words kept, then opens it.
  void _add() {
    final d = draft;
    if (d == null || picked.isEmpty) return;
    final state = AppScope.read(context);
    final deck = Deck(
      id: d.id,
      title: d.title,
      description: d.description,
      icon: d.icon,
      language: d.language,
      words: [
        for (final w in d.words)
          if (picked.contains(w.id)) w,
      ],
    );
    state.addDeck(deck);
    toast(context, context.t.deckGenerated(deck.words.length));
    Navigator.pop(context, deck);
  }

  Future<void> _pickIcon() async {
    final picked = await sheet<int>(
      context,
      Padding(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
        child: Builder(
          builder: (ctx) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(ctx.t.deckIcon, style: D.text(20, weight: FontWeight.w800)),
              const SizedBox(height: 14),
              DeckIconGrid(
                selected: icon,
                onPick: (i) => Navigator.of(ctx).pop(i),
              ),
            ],
          ),
        ),
      ),
    );
    if (picked != null && mounted) setState(() => icon = picked);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRSuperellipse(
      borderRadius: BorderRadius.circular(38),
      child: ColoredBox(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(23, 10, 23, 64),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 46,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Palette.ctaDisabled,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(height: 17),
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 240),
                  child: switch (stage) {
                    _Stage.generating => _Generating(
                      count: count,
                      onPlay: () => setState(() => stage = _Stage.game),
                    ),
                    _Stage.game => WaitingGame(
                      key: const ValueKey('deck-tic-tac-toe'),
                      ready: draft != null ? context.t.deckReadyBanner : null,
                      failure: failure,
                      onContinue: () {
                        final why = failure;
                        setState(() {
                          failure = null;
                          stage = why != null
                              ? _Stage.form
                              : draft != null
                              ? _Stage.review
                              : _Stage.generating;
                        });
                        if (why != null) toast(context, why);
                      },
                    ),
                    _Stage.review => _WordReview(
                      draft: draft!,
                      picked: picked,
                      onToggle: (id) {
                        AppScope.read(context).feedback.tap();
                        setState(
                          () => picked.contains(id)
                              ? picked.remove(id)
                              : picked.add(id),
                        );
                      },
                      onAll: () => setState(
                        () => picked = picked.length == draft!.words.length
                            ? {}
                            : {for (final w in draft!.words) w.id},
                      ),
                      onAdd: _add,
                      onClose: () => Navigator.pop(context),
                    ),
                    _Stage.form => Column(
                      key: const ValueKey('deck-form-body'),
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        SizedBox(
                          height: 30,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              Text(
                                context.t.newDeck,
                                style: D.text(
                                  15,
                                  weight: FontWeight.w700,
                                  height: 20 / 15,
                                ),
                              ),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Semantics(
                                  label: context.t.close,
                                  child: PressFade(
                                    key: const ValueKey('deck-form-close'),
                                    onTap: () => Navigator.pop(context),
                                    child: Container(
                                      width: 30,
                                      height: 30,
                                      decoration: const BoxDecoration(
                                        color: Palette.settingsPanel,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.close_rounded,
                                        size: 19,
                                        color: Palette.settingsMuted,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 22),
                        Text(
                          context.t.topicNameCaps,
                          style: D.text(
                            10.5,
                            weight: FontWeight.w600,
                            color: Palette.settingsHint,
                            spacing: .6,
                            height: 13 / 10.5,
                          ),
                        ),
                        const SizedBox(height: 7),
                        TextField(
                          key: const ValueKey('deck-topic'),
                          controller: title,
                          onChanged: (v) =>
                              setState(() => topic = topicNamed(context.t, v)),
                          style: D.text(
                            14.7,
                            weight: FontWeight.w400,
                            height: 20 / 14.7,
                          ),
                          decoration: InputDecoration(
                            hintText: context.t.topicNameHint,
                            hintStyle: D.text(
                              15,
                              color: Palette.settingsHint,
                              height: 20 / 15,
                            ),
                            filled: true,
                            fillColor: Palette.settingsPage,
                            isDense: true,
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 16,
                            ),
                            // A new deck's icon, tapped to choose another.
                            prefixIcon: PressFade(
                              key: const ValueKey('deck-form-icon'),
                              onTap: _pickIcon,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 8,
                                  right: 4,
                                ),
                                child: Container(
                                  width: 34,
                                  height: 34,
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    deckIcons[icon],
                                    size: 18,
                                    color: D.ink,
                                  ),
                                ),
                              ),
                            ),
                            prefixIconConstraints: const BoxConstraints(),
                            enabledBorder: _border,
                            focusedBorder: _border,
                          ),
                        ),
                        if (AppScope.of(context).topicDecks) ...[
                          const SizedBox(height: 14),
                          Text(
                            context.t.topicSuggestCaps,
                            style: D.text(
                              10.5,
                              weight: FontWeight.w600,
                              color: Palette.settingsHint,
                              spacing: .6,
                              height: 13 / 10.5,
                            ),
                          ),
                          const SizedBox(height: 7),
                          SizedBox(
                            height: 34,
                            child: OverflowBox(
                              maxWidth: MediaQuery.sizeOf(context).width,
                              child: TopicChips(
                                selected: topic,
                                onPick: (id) {
                                  AppScope.read(context).feedback.tap();
                                  final name = topicName(context.t, id);
                                  title.value = TextEditingValue(
                                    text: name,
                                    selection: TextSelection.collapsed(
                                      offset: name.length,
                                    ),
                                  );
                                  setState(() => topic = id);
                                },
                              ),
                            ),
                          ),
                        ],
                        const SizedBox(height: 22),
                        // One way to make a deck: AI fills it with words on
                        // the topic. An empty deck is the quiet way out.
                        WordCountPicker(
                          value: count,
                          max: maxCards,
                          onChanged: (v) => setState(() => count = v),
                        ),
                        const SizedBox(height: 28),
                        // AI names the words; the dictionary gives their meanings.
                        ActionButton(
                          generating
                              ? context.t.generatingDeck
                              : context.t.generateDeck,
                          key: const ValueKey('deck-generate'),
                          icon: CupertinoIcons.sparkles,
                          onTap: generating || title.text.trim().isEmpty
                              ? null
                              : _generate,
                        ),
                        const SizedBox(height: 6),
                        Center(
                          child: PressFade(
                            key: const ValueKey('deck-create'),
                            onTap: title.text.trim().isEmpty ? null : _create,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              child: Text(
                                context.t.deckCreateEmpty,
                                textAlign: TextAlign.center,
                                style: D
                                    .text(
                                      13,
                                      weight: FontWeight.w600,
                                      color: title.text.trim().isEmpty
                                          ? Palette.settingsHint
                                          : D.secondary,
                                    )
                                    .copyWith(
                                      decoration: TextDecoration.underline,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static final _border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(16),
    borderSide: const BorderSide(color: Palette.settingsPanel),
  );
}

enum _Stage { form, generating, game, review }
