import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/game/game.dart';
import '../../domain/models/models.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

part 'choice_parts.dart';
part 'choice_result.dart';

/// "Chọn từ" (docs/choice-game-plan.md): a round of up to ten questions
/// from [words], each a Vietnamese meaning and four words of the studied
/// language. A right answer scores, more when quick and in a row; a wrong
/// one shows what the chosen word means. A learned word that is due gets
/// its review from the answer. With [timed] each question has
/// [choiceSeconds] seconds.
class ChoiceScreen extends StatefulWidget {
  final List<FlashWord> words;
  final String title;
  final bool timed;
  const ChoiceScreen({
    super.key,
    required this.words,
    required this.title,
    this.timed = true,
  });

  @override
  State<ChoiceScreen> createState() => _ChoiceScreenState();
}

class _ChoiceScreenState extends State<ChoiceScreen>
    with TickerProviderStateMixin {
  late final AppState _app = AppScope.read(context);
  late Future<List<ChoiceQuestion>> _questions = _app.choiceQuestions(
    widget.words,
  );

  /// The time left on the question, counting down from 1.
  late final _clock = AnimationController(
    vsync: this,
    duration: const Duration(seconds: choiceSeconds),
  )..addStatusListener(_timeUp);

  final _watch = Stopwatch();
  Timer? _next;
  var _index = 0, _score = 0, _streak = 0, _right = 0, _reviewed = 0;

  /// The answer picked on this question: an option, -1 when time ran out,
  /// null while it is open.
  int? _picked;
  var _hinted = false;

  /// The points of the last right answer, floating up; keyed by [_answers].
  var _gained = 0, _answers = 0;
  final _missed = <FlashWord>[];
  var _done = false;

  @override
  void dispose() {
    _next?.cancel();
    _clock.dispose();
    super.dispose();
  }

  void _start() {
    _picked = null;
    _hinted = false;
    _watch
      ..reset()
      ..start();
    if (widget.timed) _clock.forward(from: 0);
  }

  void _timeUp(AnimationStatus s) {
    if (s == AnimationStatus.completed && _picked == null && mounted) {
      _answer(-1);
    }
  }

  void _answer(int option) {
    final questions = _loaded;
    if (_picked != null || questions == null) return;
    final q = questions[_index];
    _watch.stop();
    _clock.stop();
    final ms = _watch.elapsedMilliseconds;
    final correct = option == q.answer;
    _streak = correct ? _streak + 1 : 0;
    final points = choicePoints(
      correct: correct,
      ms: ms,
      streak: _streak,
      hinted: _hinted,
    );
    if (_app.choseWord(q.card, correct: correct, ms: ms, hinted: _hinted)) {
      _reviewed++;
    }
    if (correct) {
      _right++;
      _app.feedback.success();
      unawaited(_app.speak(q.card.word));
    } else {
      _missed.add(q.card);
      _app.feedback.tap();
    }
    setState(() {
      _picked = option;
      _score += points;
      _gained = points;
      _answers++;
    });
    // Long enough to see the right word, longer after a wrong one.
    _next = Timer(Duration(milliseconds: correct ? 900 : 1800), () {
      if (!mounted) return;
      if (_index + 1 >= questions.length) {
        _app.finishGame(_score, clearResume: false, game: 'choice');
        setState(() => _done = true);
      } else {
        setState(() => _index++);
        _start();
      }
    });
  }

  void _hint() {
    if (_picked != null || _hinted) return;
    _app.feedback.tap();
    setState(() => _hinted = true);
  }

  /// Plays again with [words], the missed ones or all of them anew.
  void _again(List<FlashWord> words) {
    _next?.cancel();
    setState(() {
      _questions = _app.choiceQuestions(words);
      _loaded = null;
      _index = _score = _streak = _right = _reviewed = _answers = 0;
      _missed.clear();
      _done = false;
    });
  }

  List<ChoiceQuestion>? _loaded;

  /// Set once leaving a round in play is confirmed.
  var _leaving = false;

  /// Whether the screen may close without asking: nothing to lose.
  bool get _free => _done || _loaded == null || _answers == 0 || _leaving;

  /// Closes, asking first in a round in play, from the close button or a
  /// swipe back alike.
  Future<void> _quit() async {
    if (!_free) {
      final t = context.t;
      final leave = await confirm(context, t.choiceQuit, t.choiceQuitBody);
      if (!leave || !mounted) return;
      _next?.cancel();
      _clock.stop();
      setState(() => _leaving = true);
      await Future<void>.delayed(Duration.zero);
    }
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return PopScope(
      canPop: _free,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _quit();
      },
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Palette.gameTop, Palette.gameMiddle, Palette.gameBottom],
              stops: [0, .45, 1],
            ),
          ),
          child: SafeArea(
            child: FutureBuilder<List<ChoiceQuestion>>(
              future: _questions,
              builder: (context, snap) {
                if (snap.connectionState != ConnectionState.done) {
                  return const Center(
                    child: CupertinoActivityIndicator(color: Colors.white),
                  );
                }
                final questions = snap.data ?? const <ChoiceQuestion>[];
                if (_loaded == null && questions.isNotEmpty) {
                  _loaded = questions;
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (mounted) _start();
                  });
                }
                if (questions.isEmpty) {
                  return _Empty(onClose: () => Navigator.maybePop(context));
                }
                if (_done) {
                  return _Result(
                    score: _score,
                    right: _right,
                    asked: questions.length,
                    reviewed: _reviewed,
                    best: _app.choiceBest,
                    missed: _missed,
                    onReplayMissed: () => _again(List.of(_missed)),
                    onAgain: () => _again(widget.words),
                    onClose: () => Navigator.maybePop(context),
                  );
                }
                final q = questions[_index];
                return Column(
                  children: [
                    _TopBar(
                      index: _index,
                      total: questions.length,
                      score: _score,
                      streak: _streak,
                      gained: _gained,
                      answers: _answers,
                      onClose: _quit,
                    ),
                    const SizedBox(height: 18),
                    if (widget.timed)
                      _TimerRing(clock: _clock, stopped: _picked != null)
                    else
                      const SizedBox(height: 58),
                    const SizedBox(height: 14),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 320),
                        switchInCurve: Curves.easeOutCubic,
                        switchOutCurve: Curves.easeIn,
                        transitionBuilder: (child, a) => FadeTransition(
                          opacity: a,
                          child: SlideTransition(
                            position: Tween(
                              begin: const Offset(.12, 0),
                              end: Offset.zero,
                            ).animate(a),
                            child: child,
                          ),
                        ),
                        child: _QuestionView(
                          key: ValueKey('choice-q-$_index'),
                          question: q,
                          picked: _picked,
                          hinted: _hinted,
                          onPick: _answer,
                          onHint: q.hint.isEmpty ? null : _hint,
                          timeUp: _picked == -1 ? t.choiceTimeUp : null,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
