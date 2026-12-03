import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/models/models.dart';
import '../../domain/vocab/vocab.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

/// Opens a recall review of the learned words due now (or, with none due,
/// those coming due soonest, as practice).
Future<void> openRecall(BuildContext context) {
  final state = AppScope.read(context);
  final words = state.recallWords();
  final practice = state.dueWords(state.now()).isEmpty;
  return go<void>(context, RecallScreen(words: words, practice: practice));
}

enum _Answer { right, wrong, gaveUp }

/// "Nhớ lại từ" (docs/learning-methods-plan.md): the Vietnamese meaning and
/// the example with its word blanked; the learner types the word. Right is
/// Tốt, right after a hint Khó, wrong or given up Học lại, and a missed word
/// comes back once at the end. A due word's answer is its review
/// ([AppState.recalled]); in [practice] nothing is due and nothing changes.
class RecallScreen extends StatefulWidget {
  final List<FlashWord> words;
  final bool practice;
  const RecallScreen({super.key, required this.words, this.practice = false});

  @override
  State<RecallScreen> createState() => _RecallScreenState();
}

class _RecallScreenState extends State<RecallScreen> {
  late final AppState _app = AppScope.read(context);
  late final List<FlashWord> _queue = List.of(widget.words);
  late final int _total = _queue.length;
  final _text = TextEditingController();
  final _focus = FocusNode();
  final _watch = Stopwatch()..start();

  /// Words missed once, already put back.
  final _missed = <String>{};
  int _done = 0, _right = 0, _hints = 0;
  _Answer? _answer;

  FlashWord? get _card => _queue.isEmpty ? null : _queue.first;

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _hint() {
    final card = _card;
    if (card == null || _hints >= recallHintsMax(card.word)) return;
    _app.feedback.tap();
    setState(() => _hints++);
    _focus.requestFocus();
  }

  void _settle(_Answer answer) {
    final card = _card;
    if (card == null || _answer != null) return;
    final correct = answer == _Answer.right;
    _app.recalled(
      card,
      correct: correct,
      hints: _hints,
      ms: _watch.elapsedMilliseconds,
    );
    correct ? _app.feedback.success() : _app.feedback.tap();
    if (_app.sound) unawaited(_app.speak(card.word));
    setState(() => _answer = answer);
  }

  void _check() {
    final card = _card;
    if (card == null || _text.text.trim().isEmpty) return;
    _settle(
      recallMatches(_text.text, card.word) ? _Answer.right : _Answer.wrong,
    );
  }

  void _next() {
    final card = _card, answer = _answer;
    if (card == null || answer == null) return;
    setState(() {
      _queue.removeAt(0);
      if (answer == _Answer.right) {
        _right++;
        _done++;
      } else if (_missed.add(card.id)) {
        _queue.add(card);
      } else {
        _done++;
      }
      _answer = null;
      _hints = 0;
      _text.clear();
    });
    _watch
      ..reset()
      ..start();
    if (_queue.isNotEmpty) _focus.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final card = _card;
    return AppPage(
      title: t.recallTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('recall'),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          if (widget.words.isEmpty)
            _Note(t.recallEmpty, key: const ValueKey('recall-empty'))
          else if (card == null)
            ..._finished(t)
          else
            ..._question(t, card),
        ],
      ),
    );
  }

  List<Widget> _finished(AppLocalizations t) => [
    const SizedBox(height: 24),
    const Icon(CupertinoIcons.checkmark_seal_fill, size: 44, color: D.green),
    const SizedBox(height: 12),
    Text(
      t.recallDone(_right, _total),
      key: const ValueKey('recall-done'),
      textAlign: TextAlign.center,
      style: D.text(18, weight: FontWeight.w800),
    ),
    const SizedBox(height: 20),
    ActionButton(
      t.readingDone,
      key: const ValueKey('recall-finish'),
      onTap: () => Navigator.maybePop(context),
    ),
  ];

  List<Widget> _question(AppLocalizations t, FlashWord card) {
    final answer = _answer;
    final clue = recallClue(card);
    return [
      if (widget.practice) ...[
        _Note(t.recallPractice, key: const ValueKey('recall-practice')),
        const SizedBox(height: 12),
      ],
      Text(
        '${(_done + 1).clamp(1, _total)}/$_total',
        key: const ValueKey('recall-progress'),
        style: D.text(13, weight: FontWeight.w700, color: D.secondary),
      ),
      const SizedBox(height: 8),
      Surface(
        radius: 22,
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.recallAsk,
              style: D.text(13, weight: FontWeight.w600, color: D.secondary),
            ),
            const SizedBox(height: 8),
            Text(
              recallPrompt(card),
              key: const ValueKey('recall-meaning'),
              style: D.text(22, weight: FontWeight.w800, height: 1.3),
            ),
            if (clue.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                clue,
                key: const ValueKey('recall-clue'),
                style: D.system(15, color: D.secondary, height: 1.45),
              ),
            ],
            if (_hints > 0 && answer == null) ...[
              const SizedBox(height: 10),
              Text(
                recallHint(card.word, _hints),
                key: const ValueKey('recall-hint-text'),
                style: D
                    .system(20, weight: FontWeight.w700)
                    .copyWith(letterSpacing: 3),
              ),
            ],
          ],
        ),
      ),
      const SizedBox(height: 12),
      TextField(
        key: const ValueKey('recall-text'),
        controller: _text,
        focusNode: _focus,
        autofocus: true,
        enabled: answer == null,
        autocorrect: false,
        enableSuggestions: false,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _check(),
        onChanged: (_) => setState(() {}),
        style: D.system(19, weight: FontWeight.w600),
        decoration: InputDecoration(
          hintText: t.recallTypeHint,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: D.line),
          ),
        ),
      ),
      const SizedBox(height: 12),
      if (answer == null) ...[
        ActionButton(
          t.dictationCheck,
          key: const ValueKey('recall-check'),
          icon: CupertinoIcons.checkmark_seal,
          onTap: _text.text.trim().isEmpty ? null : _check,
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: ActionButton(
                t.recallHint,
                key: const ValueKey('recall-hint'),
                outlined: true,
                icon: CupertinoIcons.lightbulb,
                onTap: _hints >= recallHintsMax(card.word) ? null : _hint,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ActionButton(
                t.recallGiveUp,
                key: const ValueKey('recall-give-up'),
                outlined: true,
                onTap: () => _settle(_Answer.gaveUp),
              ),
            ),
          ],
        ),
      ] else ...[
        _Verdict(
          card: card,
          typed: _text.text.trim(),
          answer: answer,
          onSpeak: () => unawaited(_app.speak(card.word)),
        ),
        const SizedBox(height: 14),
        ActionButton(
          _queue.length == 1 && answer == _Answer.right ||
                  _queue.length == 1 && _missed.contains(card.id)
              ? t.dictationFinish
              : t.dictationNext,
          key: const ValueKey('recall-next'),
          icon: CupertinoIcons.arrow_right,
          onTap: _next,
        ),
      ],
    ];
  }
}

class _Note extends StatelessWidget {
  final String text;
  const _Note(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
    decoration: BoxDecoration(
      color: Palette.listenSoft,
      borderRadius: BorderRadius.circular(16),
    ),
    child: Text(text, style: D.text(13.5, height: 1.45)),
  );
}

/// The word, after the answer: right in green; wrong with what was typed
/// struck through.
class _Verdict extends StatelessWidget {
  final FlashWord card;
  final String typed;
  final _Answer answer;
  final VoidCallback onSpeak;
  const _Verdict({
    required this.card,
    required this.typed,
    required this.answer,
    required this.onSpeak,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final right = answer == _Answer.right;
    return Surface(
      key: ValueKey('recall-verdict-${answer.name}'),
      radius: 20,
      padding: const EdgeInsets.fromLTRB(16, 14, 10, 14),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  right ? t.recallRight : t.recallWrong,
                  style: D.text(
                    14,
                    weight: FontWeight.w800,
                    color: right ? D.green : Palette.wrong,
                  ),
                ),
                if (answer == _Answer.wrong && typed.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    typed,
                    style: D
                        .system(16, color: Palette.wrong)
                        .copyWith(decoration: TextDecoration.lineThrough),
                  ),
                ],
                const SizedBox(height: 4),
                Text(
                  card.word,
                  key: const ValueKey('recall-word'),
                  style: D.system(24, weight: FontWeight.w800),
                ),
                if (card.phonetic.isNotEmpty)
                  Text(card.phonetic, style: D.text(14, color: D.secondary)),
                if (card.example.isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(card.example, style: D.system(14.5, height: 1.4)),
                ],
              ],
            ),
          ),
          IconButton(
            key: const ValueKey('recall-speak'),
            tooltip: t.recallSpeak,
            onPressed: onSpeak,
            icon: const Icon(
              CupertinoIcons.speaker_2_fill,
              color: Palette.listenInk,
            ),
          ),
        ],
      ),
    );
  }
}
