import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictation/dictation.dart';
import '../../domain/dictation/recorded.dart';
import '../../domain/speech/spoken.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

part 'dictation_parts.dart';
part 'dictation_read_aloud.dart';

/// A "Nghe – Chép" lesson (docs/dictation-plan.md): each sentence is heard
/// (played on arrival, again or slower on a tap), typed, checked word by
/// word against what was said, fixed and checked again at will, then read
/// aloud, recognised on the phone and scored word by word. The time spent counts as listening. At the end, the
/// lesson's accuracy and the words misheard.
///
/// A [recorded] lesson plays each sentence from its audio, downloaded on
/// arrival when the device doesn't have it, and starts where the learner
/// left it.
///
/// With [shadowing], a recorded lesson is shadowed instead
/// (docs/learning-methods-plan.md, step 2): each sentence is shown, heard,
/// then said along with the voice or just after it, and scored on the
/// phone; the lesson's place in dictation is left as it was.
class DictationScreen extends StatefulWidget {
  final String title;

  /// The lesson's level or topic; with neither, the learner's own words.
  final String? level, topic;
  final RecordedLesson? recorded;
  final bool shadowing;
  const DictationScreen({
    super.key,
    required this.title,
    this.level,
    this.topic,
    this.recorded,
    this.shadowing = false,
  }) : assert(!shadowing || recorded != null);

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

  /// Sentences whose first check is counted.
  final _counted = <int>{};

  /// A recorded lesson's audio file, and the share of it downloaded.
  String? _audio;
  final _received = ValueNotifier<double>(0);

  /// Lessons this large take a while to download: tic-tac-toe is offered
  /// meanwhile, and the lesson starts only once the game is left.
  static const _longDownload = 5 * 1000 * 1000;
  var _playing = false;

  Future<List<DictationSentence>> _load() async {
    final lesson = widget.recorded;
    if (lesson == null) {
      return _app.dictationLesson(level: widget.level, topic: widget.topic);
    }
    final sentences = await _app.recordedSentences(lesson.id);
    _audio = await _app.recordedAudio(
      lesson,
      progress: (v) => _received.value = v,
    );
    final next = widget.shadowing
        ? 0
        : (await _app.recordedProgress())[lesson.id]?.next ?? 0;
    if (next > 0 && next < sentences.length) _index = next;
    return sentences;
  }

  @override
  void dispose() {
    _record(leaving: true);
    if (widget.recorded != null) unawaited(_app.stopSentence());
    _received.dispose();
    _wave.dispose();
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  /// Counts the time on the sentence as listening. [leaving], while the
  /// tree is locked, it is counted just after, so the state's listeners
  /// aren't told mid-unmount.
  void _record({bool leaving = false}) {
    final s = _watch.elapsed.inSeconds;
    _watch
      ..stop()
      ..reset();
    if (s > 0) {
      _seconds += s;
      final app = _app;
      leaving ? scheduleMicrotask(() => app.dictated(s)) : app.dictated(s);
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
    final audio = _audio;
    final int ms;
    if (sentence.recorded && audio != null) {
      unawaited(_app.playSentence(audio, sentence, slow: _slow));
      ms = ((sentence.end! - sentence.start!) / (_slow ? .75 : 1)).round();
    } else {
      final rate = _slow
          ? FeedbackService.normalRate * .65
          : FeedbackService.normalRate;
      unawaited(_app.speak(sentence.text, rate: rate));
      ms = (dictationSeconds(sentence.text, rate: _slow ? .65 : 1) * 1000)
          .round();
    }
    if (MediaQuery.disableAnimationsOf(context)) return;
    _wave.duration = Duration(milliseconds: math.max(ms, 300));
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
    if (_counted.add(_index)) {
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

  /// Shadowing: a take of this sentence scored; the first counts.
  void _shadowed(DictationCheck check) {
    if (!_counted.add(_index)) return;
    _scores.add(check.accuracy);
    _misheard.addAll([
      for (final w in check.words)
        if (w.mark != DictationMark.right) w.said,
    ]);
  }

  /// How long the sentence takes to say at the speed chosen.
  Duration _length(DictationSentence s) {
    final ms = s.recorded
        ? s.end! - s.start!
        : (dictationSeconds(s.text) * 1000).round();
    return Duration(milliseconds: (ms / (_slow ? .75 : 1)).round());
  }

  void _retry() {
    setState(() => _check = null);
    _focus.requestFocus();
  }

  void _next() {
    _record();
    final count = _sentences?.length ?? 0;
    final lesson = widget.shadowing ? null : widget.recorded;
    if (_index + 1 >= count) {
      if (lesson != null) {
        unawaited(
          _app.saveRecordedProgress(
            lesson.id,
            RecordedProgress(
              best: _scores.isEmpty
                  ? 0
                  : (_scores.reduce((a, b) => a + b) / _scores.length).round(),
            ),
          ),
        );
      }
      setState(() => _done = true);
      return;
    }
    if (lesson != null) {
      unawaited(
        _app.saveRecordedProgress(
          lesson.id,
          RecordedProgress(next: _index + 1),
        ),
      );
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
      _counted.clear();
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
          if (_playing) {
            final done = snap.connectionState == ConnectionState.done;
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              child: WaitingGame(
                ready: done && !snap.hasError ? t.dictationAudioReady : null,
                failure: done && snap.hasError ? t.dictationAudioFailed : null,
                onContinue: () => setState(() => _playing = false),
              ),
            );
          }
          if (snap.connectionState != ConnectionState.done) {
            final lesson = widget.recorded;
            if (lesson == null) {
              return const Center(child: CupertinoActivityIndicator());
            }
            return _Downloading(
              received: _received,
              onPlay: lesson.bytes >= _longDownload
                  ? () => setState(() => _playing = true)
                  : null,
            );
          }
          if (snap.hasError) {
            return _AudioFailed(
              onRetry: () => setState(() {
                _received.value = 0;
                _lesson = _load();
              }),
            );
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
              if (widget.shadowing)
                _Shadow(
                  key: ValueKey('shadow-$_index'),
                  sentence: s,
                  last: _index + 1 >= sentences.length,
                  originalLength: _length(s),
                  onOriginal: _play,
                  onScored: _shadowed,
                  onNext: _next,
                )
              else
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
                          onSpeak: s.recorded
                              ? _play
                              : () => _app.speak(s.text),
                          originalLength: _length(s),
                        ),
                ),
            ],
          );
        },
      ),
    );
  }
}
