import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/repositories/speaking_coach.dart';
import '../../domain/speaking/speaking.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

part 'talk_parts.dart';

enum _Stage { prep, recording, between, done }

/// A 4-3-2 talk on [topic]: ideas to prepare from, then three recorded
/// rounds of 4, 3 and 2 minutes with a countdown, each measured on the
/// phone (words a minute, pauses, fillers) and kept as a `speech` record;
/// at the end the rounds side by side, each to hear again, and the AI's
/// feedback on request. The recordings are deleted when the page closes.
class TalkScreen extends StatefulWidget {
  final SpeakingTopic topic;
  const TalkScreen({super.key, required this.topic});

  @override
  State<TalkScreen> createState() => _TalkScreenState();
}

class _TalkScreenState extends State<TalkScreen> {
  late final AppState _app = AppScope.read(context);
  var _stage = _Stage.prep;
  final _stats = <RoundStats>[];
  final _takes = <SpeechTake>[];
  Timer? _tick;
  Duration _left = Duration.zero;
  var _stopping = false;

  /// Microphone or speech recognition refused, or none on this phone.
  SpeechAccess? _blocked;
  String? _note;

  SpeakingFeedback? _feedback;
  var _asking = false;
  String? _feedbackError;

  int get _round => _stats.length;

  @override
  void initState() {
    super.initState();
    _app.speech.onInterrupted = _interrupted;
    unawaited(_checkAccess());
  }

  Future<void> _checkAccess() async {
    final access = await _app.speechAccess();
    if (!mounted) return;
    setState(
      () => _blocked =
          access == SpeechAccess.denied || access == SpeechAccess.unsupported
          ? access
          : null,
    );
  }

  @override
  void dispose() {
    _tick?.cancel();
    _app.speech.onInterrupted = null;
    if (_stage == _Stage.recording) unawaited(_app.speech.cancel());
    unawaited(_app.stopSentence());
    for (final take in _takes) {
      unawaited(_app.speech.discard(take));
    }
    super.dispose();
  }

  void _interrupted() {
    if (!mounted || _stage != _Stage.recording) return;
    _tick?.cancel();
    setState(() {
      _stage = _round == 0 ? _Stage.prep : _Stage.between;
      _note = context.t.readAloudInterrupted;
    });
  }

  Future<void> _start() async {
    var access = await _app.speechAccess();
    if (access == SpeechAccess.unasked) {
      access = await _app.speechAccess(ask: true);
    }
    if (!mounted) return;
    if (access != SpeechAccess.granted) {
      setState(() => _blocked = access);
      return;
    }
    unawaited(_app.stopSentence());
    try {
      await _app.startSpeaking();
    } on SpeechException catch (e) {
      if (!mounted) return;
      setState(() {
        if (e.failure == SpeechFailure.denied) {
          _blocked = SpeechAccess.denied;
        } else {
          _note = context.t.readAloudFailed;
        }
      });
      return;
    }
    if (!mounted) return;
    _app.feedback.tap();
    setState(() {
      _stage = _Stage.recording;
      _left = talkRounds[_round];
      _note = null;
    });
    _tick = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;
      setState(() => _left -= const Duration(seconds: 1));
      if (_left <= Duration.zero) unawaited(_stop());
    });
  }

  Future<void> _stop() async {
    if (_stopping || _stage != _Stage.recording) return;
    _stopping = true;
    _tick?.cancel();
    final elapsed = talkRounds[_round] - _left;
    final take = await _app.speech.stop();
    _stopping = false;
    if (!mounted) {
      if (take != null) unawaited(_app.speech.discard(take));
      return;
    }
    if (take != null) _takes.add(take);
    final stats = roundStats(
      round: _round + 1,
      transcript: take?.transcript ?? '',
      words: [
        for (final w in take?.words ?? const <SpokenWord>[])
          TimedWord(w.text, w.start, w.end),
      ],
      length: take == null || take.length == Duration.zero
          ? elapsed
          : take.length,
    );
    _app.saveTalkRound(widget.topic.title, stats);
    _app.feedback.success();
    setState(() {
      _stats.add(stats);
      _stage = _stats.length >= talkRounds.length
          ? _Stage.done
          : _Stage.between;
    });
  }

  Future<void> _askAi() async {
    setState(() {
      _asking = true;
      _feedbackError = null;
    });
    final t = context.t;
    try {
      final f = await _app.talkFeedback(widget.topic.title, _stats);
      if (mounted) setState(() => _feedback = f);
    } on SpeakingFeedbackException catch (e) {
      if (!mounted) return;
      setState(
        () => _feedbackError = switch (e.error) {
          SpeakingFeedbackError.dailyLimit => t.speakErrLimit,
          SpeakingFeedbackError.length => t.speakErrLength,
          SpeakingFeedbackError.unauthorized => t.speakErrUnauthorized,
          SpeakingFeedbackError.unavailable => t.speakErrUnavailable,
        },
      );
    } finally {
      if (mounted) setState(() => _asking = false);
    }
  }

  void _again() {
    for (final take in _takes) {
      unawaited(_app.speech.discard(take));
    }
    setState(() {
      _takes.clear();
      _stats.clear();
      _feedback = null;
      _feedbackError = null;
      _stage = _Stage.prep;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return AppPage(
      title: t.speakTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('talk'),
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          Text(
            widget.topic.title,
            key: const ValueKey('talk-topic'),
            style: D.system(22, weight: FontWeight.w700, height: 1.25),
          ),
          const SizedBox(height: 12),
          _Rounds(done: _round, current: _stage == _Stage.recording),
          const SizedBox(height: 16),
          ...switch (_stage) {
            _Stage.prep => _prep(t),
            _Stage.recording => _recording(t),
            _Stage.between => _between(t),
            _Stage.done => _done(t),
          },
        ],
      ),
    );
  }

  List<Widget> _blockedCard(AppLocalizations t) => [
    Surface(
      key: const ValueKey('talk-blocked'),
      radius: 18,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _blocked == SpeechAccess.denied
                ? t.readAloudDenied
                : t.speakUnsupported,
            style: D.text(13.5, height: 1.4),
          ),
          if (_blocked == SpeechAccess.denied) ...[
            const SizedBox(height: 10),
            PressFade(
              key: const ValueKey('talk-settings'),
              onTap: () async {
                await _app.system.openAppSettings();
                if (mounted) unawaited(_checkAccess());
              },
              child: Text(
                t.readAloudSettings,
                style: D.text(
                  14,
                  weight: FontWeight.w700,
                  color: Palette.listenInk,
                ),
              ),
            ),
          ],
        ],
      ),
    ),
  ];

  Widget _startButton(AppLocalizations t) => ActionButton(
    t.speakStartRound(_round + 1, talkRounds[_round].inMinutes),
    key: const ValueKey('talk-start'),
    icon: CupertinoIcons.mic_fill,
    onTap: _blocked == null ? _start : null,
  );

  List<Widget> _noteText() => [
    if (_note case final note?) ...[
      Text(
        note,
        key: const ValueKey('talk-note'),
        style: D.text(13, color: D.orange, height: 1.35),
      ),
      const SizedBox(height: 10),
    ],
  ];

  List<Widget> _prep(AppLocalizations t) => [
    _Ideas(topic: widget.topic),
    const SizedBox(height: 12),
    Text(t.speakPrep, style: D.text(13.5, color: D.secondary, height: 1.4)),
    const SizedBox(height: 16),
    if (_blocked != null) ...[..._blockedCard(t), const SizedBox(height: 12)],
    ..._noteText(),
    _startButton(t),
  ];

  List<Widget> _recording(AppLocalizations t) => [
    _Countdown(left: _left, total: talkRounds[_round]),
    const SizedBox(height: 14),
    ValueListenableBuilder<SpeechProgress>(
      valueListenable: _app.speech.progress,
      builder: (_, p, _) => Surface(
        radius: 18,
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              p.partial.isEmpty ? t.speakListening : _tail(p.partial),
              key: const ValueKey('talk-partial'),
              style: p.partial.isEmpty
                  ? D.text(13.5, color: D.secondary)
                  : D.system(15, height: 1.45),
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                value: p.level,
                minHeight: 4,
                color: Palette.listenInk,
                backgroundColor: Palette.listenSoft,
              ),
            ),
          ],
        ),
      ),
    ),
    const SizedBox(height: 12),
    _Ideas(topic: widget.topic, compact: true),
    const SizedBox(height: 16),
    ActionButton(
      t.speakFinishEarly,
      key: const ValueKey('talk-stop'),
      icon: CupertinoIcons.stop_fill,
      color: Palette.wrong,
      onTap: _stop,
    ),
  ];

  /// The last words heard, so a long round's text stays short.
  static String _tail(String text) {
    const max = 220;
    return text.length <= max ? text : '…${text.substring(text.length - max)}';
  }

  List<Widget> _between(AppLocalizations t) => [
    _RoundCard(
      stats: _stats.last,
      before: _stats.length > 1 ? _stats.first : null,
    ),
    const SizedBox(height: 12),
    Text(t.speakNextHint, style: D.text(13.5, color: D.secondary, height: 1.4)),
    const SizedBox(height: 16),
    if (_blocked != null) ...[..._blockedCard(t), const SizedBox(height: 12)],
    ..._noteText(),
    _startButton(t),
  ];

  List<Widget> _done(AppLocalizations t) => [
    Text(
      t.speakDone,
      key: const ValueKey('talk-done'),
      style: D.text(17, weight: FontWeight.w800, color: D.green),
    ),
    const SizedBox(height: 12),
    _Compare(
      stats: _stats,
      onPlay: _takes.length == _stats.length
          ? (i) => unawaited(_app.playTake(_takes[i]))
          : null,
    ),
    const SizedBox(height: 16),
    if (_feedback case final f?)
      _FeedbackCard(feedback: f)
    else ...[
      if (_feedbackError case final e?) ...[
        Text(
          e,
          key: const ValueKey('talk-ai-error'),
          style: D.text(13.5, color: Palette.wrong, height: 1.4),
        ),
        const SizedBox(height: 10),
      ],
      ActionButton(
        t.speakAskAi,
        key: const ValueKey('talk-ai'),
        icon: CupertinoIcons.sparkles,
        onTap: _asking ? null : _askAi,
      ),
      if (_asking) ...[
        const SizedBox(height: 12),
        const Center(child: CupertinoActivityIndicator()),
      ],
    ],
    const SizedBox(height: 12),
    ActionButton(
      t.speakAgain,
      key: const ValueKey('talk-again'),
      outlined: true,
      color: D.ink,
      onTap: _again,
    ),
  ];
}
