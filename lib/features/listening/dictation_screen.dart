import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictation/dictation.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

part 'dictation_parts.dart';

/// A "Nghe – Chép" lesson (docs/dictation-plan.md): each sentence is heard
/// (played on arrival, again or slower on a tap), typed, checked word by
/// word against what was said, fixed and checked again at will; reading it
/// aloud comes later. The time spent counts as listening. At the end, the
/// lesson's accuracy and the words misheard.
class DictationScreen extends StatefulWidget {
  final String title;

  /// The lesson's level or topic; with neither, the learner's own words.
  final String? level, topic;
  const DictationScreen({
    super.key,
    required this.title,
    this.level,
    this.topic,
  });

  @override
  State<DictationScreen> createState() => _DictationScreenState();
}

class _DictationScreenState extends State<DictationScreen>
    with SingleTickerProviderStateMixin {
  late final AppState _app = AppScope.read(context);
  late Future<List<DictationSentence>> _lesson = _load();
  List<DictationSentence>? _sentences;

  final _text = TextEditingController();
  final _focus = FocusNode();
  final _watch = Stopwatch();

  /// The wave while the sentence plays.
  late final _wave = AnimationController(vsync: this);
  var _slow = false;
  var _index = 0;
  String? _hint;

  /// The last check of this sentence, and the first one's accuracy, which
  /// is what the lesson counts.
  DictationCheck? _check;
  final _scores = <int>[];
  final _misheard = <String>[];
  var _seconds = 0;
  var _done = false;

  Future<List<DictationSentence>> _load() =>
      _app.dictationLesson(level: widget.level, topic: widget.topic);

  @override
  void dispose() {
    _record();
    _wave.dispose();
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// Counts the time on the sentence as listening.
  void _record() {
    final s = _watch.elapsed.inSeconds;
    _watch
      ..stop()
      ..reset();
    if (s > 0) {
      _seconds += s;
      _app.dictated(s);
    }
  }

  void _arrive() {
    _text.clear();
    _hint = null;
    _check = null;
    _watch
      ..reset()
      ..start();
    _play();
  }

  /// Says the sentence; the wave moves for about as long as it takes.
  void _play() {
    final sentence = _sentences?[_index];
    if (sentence == null) return;
    final rate = _slow
        ? FeedbackService.normalRate * .65
        : FeedbackService.normalRate;
    unawaited(_app.speak(sentence.text, rate: rate));
    if (MediaQuery.disableAnimationsOf(context)) return;
    _wave.duration = Duration(
      milliseconds:
          (dictationSeconds(sentence.text, rate: _slow ? .65 : 1) * 1000)
              .round(),
    );
    _wave.forward(from: 0);
  }

  void _showHint() {
    final s = _sentences?[_index];
    if (s == null) return;
    _app.feedback.tap();
    setState(() => _hint = dictationHint(s.text, _text.text));
  }

  void _checkIt() {
    final s = _sentences?[_index];
    if (s == null || _text.text.trim().isEmpty) return;
    _focus.unfocus();
    final check = checkDictation(s.text, _text.text);
    // The lesson counts each sentence's first check; fixing it after is
    // practice.
    if (_scores.length == _index) {
      _scores.add(check.accuracy);
      _misheard.addAll([
        for (final w in check.words)
          if (w.mark != DictationMark.right) w.said,
      ]);
    }
    check.perfect ? _app.feedback.success() : _app.feedback.tap();
    setState(() {
      _check = check;
      _hint = null;
    });
  }

  void _retry() {
    setState(() => _check = null);
    _focus.requestFocus();
  }

  void _next() {
    _record();
    final count = _sentences?.length ?? 0;
    if (_index + 1 >= count) {
      setState(() => _done = true);
      return;
    }
    setState(() => _index++);
    _arrive();
  }

  void _again() {
    setState(() {
      _lesson = _load();
      _sentences = null;
      _index = _seconds = 0;
      _scores.clear();
      _misheard.clear();
      _done = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return AppPage(
      title: widget.title,
      background: Palette.settingsPage,
      child: FutureBuilder<List<DictationSentence>>(
        future: _lesson,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CupertinoActivityIndicator());
          }
          final sentences = snap.data ?? const <DictationSentence>[];
          if (sentences.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                t.dictationEmpty,
                key: const ValueKey('dictation-empty'),
                textAlign: TextAlign.center,
                style: D.text(15, color: D.secondary, height: 1.4),
              ),
            );
          }
          if (_sentences == null) {
            _sentences = sentences;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) _arrive();
            });
          }
          if (_done) {
            return _Result(
              scores: _scores,
              seconds: _seconds,
              misheard: _misheard,
              onAgain: _again,
              onSpeak: (w) => _app.speak(w),
            );
          }
          final s = sentences[_index];
          final check = _check;
          return ListView(
            key: const ValueKey('dictation-lesson'),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              20,
              4,
              20,
              MediaQuery.paddingOf(context).bottom + 24,
            ),
            children: [
              _Progress(index: _index, total: sentences.length),
              const SizedBox(height: 16),
              _Player(
                wave: _wave,
                slow: _slow,
                onPlay: _play,
                onSlow: () => setState(() => _slow = !_slow),
              ),
              const SizedBox(height: 16),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                switchInCurve: Curves.easeOutCubic,
                transitionBuilder: (child, a) => FadeTransition(
                  opacity: a,
                  child: SizeTransition(sizeFactor: a, child: child),
                ),
                child: check == null
                    ? _Typing(
                        key: const ValueKey('dictation-typing'),
                        controller: _text,
                        focus: _focus,
                        hint: _hint,
                        onHint: _showHint,
                        onCheck: _checkIt,
                      )
                    : _Checked(
                        key: ValueKey('dictation-checked-$_index'),
                        check: check,
                        sentence: s,
                        last: _index + 1 >= sentences.length,
                        onRetry: _retry,
                        onNext: _next,
                        onSpeak: () => _app.speak(s.text),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
