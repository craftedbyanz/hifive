part of 'dictation_screen.dart';

/// Where reading aloud is.
enum _Phase { loading, unsupported, denied, idle, recording, scoring, scored }

/// Dictation's last step, "Đọc to": the learner reads the sentence aloud,
/// the phone recognises it, and each word is marked as dictation marks
/// typing. The learner can hear the original, then their own take. The
/// take's audio stays in a temporary file until the next take or the next
/// sentence; only the score is kept (`AppState.saveSpoken`).
///
/// With [shadow], the same for shadowing: said along with the original
/// (it plays as recording starts, the phone cancelling its own sound) or
/// just after it, and the take's pace and lag are shown too.
class _ReadAloud extends StatefulWidget {
  final DictationSentence sentence;
  final VoidCallback onOriginal;
  final Duration originalLength;
  final bool shadow;

  /// Each scored take.
  final ValueChanged<DictationCheck>? onScored;

  /// Where reading aloud is, each time it changes.
  final ValueChanged<_Phase>? onPhase;
  const _ReadAloud({
    super.key,
    required this.sentence,
    required this.onOriginal,
    required this.originalLength,
    this.shadow = false,
    this.onScored,
    this.onPhase,
  });

  @override
  State<_ReadAloud> createState() => _ReadAloudState();
}

class _ReadAloudState extends State<_ReadAloud> {
  late final AppState _app = AppScope.read(context);
  var _phase = _Phase.loading;
  SpeechTake? _take;
  DictationCheck? _check;
  SpeakingPace? _pace;

  /// Shadowing: speak along with the original rather than after it.
  var _along = true;

  /// The phase last reported to [_ReadAloud.onPhase].
  _Phase? _reported;

  /// A note under the card: nothing heard, a failed start, an interruption.
  String? _note;
  Timer? _after;

  @override
  void initState() {
    super.initState();
    _app.speech.onInterrupted = _interrupted;
    unawaited(_load());
  }

  Future<void> _load() async {
    final access = await _app.speechAccess();
    if (!mounted) return;
    setState(() => _phase = _phaseOf(access));
  }

  static _Phase _phaseOf(SpeechAccess access) => switch (access) {
    SpeechAccess.unsupported => _Phase.unsupported,
    SpeechAccess.denied => _Phase.denied,
    _ => _Phase.idle,
  };

  @override
  void dispose() {
    _after?.cancel();
    _app.speech.onInterrupted = null;
    if (_phase == _Phase.recording) unawaited(_app.speech.cancel());
    _forget();
    super.dispose();
  }

  /// Deletes the last take's audio.
  void _forget() {
    final take = _take;
    _take = null;
    if (take != null) unawaited(_app.speech.discard(take));
  }

  void _interrupted() {
    if (!mounted || _phase != _Phase.recording) return;
    setState(() {
      _phase = _Phase.idle;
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
      setState(() => _phase = _phaseOf(access));
      return;
    }
    _after?.cancel();
    unawaited(_app.stopSentence());
    _forget();
    final along = widget.shadow && _along;
    try {
      await _app.startSpeaking(echoCancel: along);
    } on SpeechException catch (e) {
      if (!mounted) return;
      setState(() {
        if (e.failure == SpeechFailure.denied) {
          _phase = _Phase.denied;
        } else {
          _phase = _Phase.idle;
          _note = context.t.readAloudFailed;
        }
      });
      return;
    }
    if (!mounted) return;
    if (along) {
      widget.onOriginal();
    } else {
      _app.feedback.tap();
    }
    setState(() {
      _phase = _Phase.recording;
      _check = null;
      _note = null;
    });
  }

  Future<void> _stop() async {
    setState(() => _phase = _Phase.scoring);
    final take = await _app.speech.stop();
    if (!mounted) {
      if (take != null) unawaited(_app.speech.discard(take));
      return;
    }
    if (take == null || take.transcript.trim().isEmpty) {
      if (take != null) unawaited(_app.speech.discard(take));
      setState(() {
        _phase = _Phase.idle;
        _note = context.t.readAloudNothing;
      });
      return;
    }
    final check = checkSpoken(widget.sentence.text, take.transcript);
    final words = take.words;
    final pace = widget.shadow && words.isNotEmpty
        ? paceOf(
            start: words.first.start,
            end: words.last.end,
            original: widget.originalLength,
            along: _along,
          )
        : null;
    _app.saveSpoken(
      source: widget.shadow ? SpeechSource.shadowing : SpeechSource.dictation,
      text: widget.sentence.text,
      check: check,
      length: take.length,
      pace: pace,
    );
    widget.onScored?.call(check);
    check.perfect ? _app.feedback.success() : _app.feedback.tap();
    setState(() {
      _take = take;
      _check = check;
      _pace = pace;
      _phase = _Phase.scored;
    });
  }

  /// The original, then the learner's take once it has been said.
  void _compare() {
    final take = _take;
    if (take == null) return;
    _after?.cancel();
    widget.onOriginal();
    _after = Timer(
      widget.originalLength + const Duration(milliseconds: 400),
      () => unawaited(_app.playTake(take)),
    );
  }

  void _report() {
    final phase = _phase;
    if (phase == _reported || widget.onPhase == null) return;
    _reported = phase;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.onPhase?.call(phase);
    });
  }

  @override
  Widget build(BuildContext context) {
    _report();
    final t = context.t;
    if (_phase == _Phase.loading) return const SizedBox(height: 64);
    if (_phase == _Phase.unsupported) {
      return Opacity(
        opacity: .55,
        child: Surface(
          key: const ValueKey('dictation-speak-soon'),
          radius: 18,
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Row(
            children: [
              const Icon(CupertinoIcons.mic_fill, color: Palette.listenInk),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.shadow ? t.shadowUnsupported : t.dictationSpeak,
                  style: D.text(13.5, weight: FontWeight.w600),
                ),
              ),
              const SoonBadge(),
            ],
          ),
        ),
      );
    }
    return Surface(
      key: const ValueKey('read-aloud'),
      radius: 18,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: AnimatedSize(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        alignment: Alignment.topCenter,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: switch (_phase) {
            _Phase.denied => _denied(t),
            _Phase.recording || _Phase.scoring => _recording(t),
            _Phase.scored => _scored(t),
            _ => _idle(t),
          },
        ),
      ),
    );
  }

  List<Widget> _idle(AppLocalizations t) => [
    if (widget.shadow) ...[
      _AlongSwitch(along: _along, onChanged: (v) => setState(() => _along = v)),
      const SizedBox(height: 10),
    ],
    Row(
      children: [
        Expanded(
          child: Text(
            widget.shadow
                ? (_along ? t.shadowAlongHint : t.shadowAfterHint)
                : t.dictationSpeak,
            style: D.text(13.5, weight: FontWeight.w600),
          ),
        ),
        const SizedBox(width: 10),
        _MicButton(
          key: const ValueKey('read-aloud-start'),
          tooltip: t.readAloudStart,
          recording: false,
          onTap: _start,
        ),
      ],
    ),
    if (_note case final note?) ...[
      const SizedBox(height: 8),
      Text(
        note,
        key: const ValueKey('read-aloud-note'),
        style: D.text(13, color: D.orange, height: 1.35),
      ),
    ],
  ];

  List<Widget> _denied(AppLocalizations t) => [
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(CupertinoIcons.mic_slash_fill, color: Palette.listenInk),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            t.readAloudDenied,
            key: const ValueKey('read-aloud-denied'),
            style: D.text(13.5, height: 1.4),
          ),
        ),
      ],
    ),
    const SizedBox(height: 10),
    Align(
      alignment: Alignment.centerLeft,
      child: PressFade(
        key: const ValueKey('read-aloud-settings'),
        onTap: () async {
          await _app.system.openAppSettings();
          // Back from Settings, the learner may have allowed it.
          if (mounted) unawaited(_load());
        },
        child: Text(
          t.readAloudSettings,
          style: D.text(14, weight: FontWeight.w700, color: Palette.listenInk),
        ),
      ),
    ),
  ];

  List<Widget> _recording(AppLocalizations t) => [
    Row(
      children: [
        Expanded(
          child: ValueListenableBuilder<SpeechProgress>(
            valueListenable: _app.speech.progress,
            builder: (_, p, _) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.partial.isEmpty ? t.readAloudListening : p.partial,
                  key: const ValueKey('read-aloud-partial'),
                  style: p.partial.isEmpty
                      ? D.text(13.5, color: D.secondary)
                      : D.system(16, height: 1.4),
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
        const SizedBox(width: 12),
        _phase == _Phase.scoring
            ? const SizedBox(
                width: 52,
                height: 52,
                child: Center(child: CupertinoActivityIndicator()),
              )
            : _MicButton(
                key: const ValueKey('read-aloud-stop'),
                tooltip: t.readAloudStop,
                recording: true,
                onTap: _stop,
              ),
      ],
    ),
  ];

  List<Widget> _scored(AppLocalizations t) {
    final check = _check!;
    return [
      Row(
        children: [
          Expanded(
            child: Text(
              check.perfect
                  ? t.readAloudPerfect
                  : t.readAloudScore(check.accuracy),
              key: const ValueKey('read-aloud-score'),
              style: D.text(
                15,
                weight: FontWeight.w800,
                color: check.perfect ? D.green : D.orange,
              ),
            ),
          ),
          _MicButton(
            key: const ValueKey('read-aloud-again'),
            tooltip: t.readAloudAgain,
            recording: false,
            small: true,
            onTap: _start,
          ),
        ],
      ),
      const SizedBox(height: 4),
      Text.rich(
        TextSpan(children: _marked(check)),
        key: const ValueKey('read-aloud-marked'),
        style: D.system(16, height: 1.5),
      ),
      if (_pace case final pace?) ...[
        const SizedBox(height: 6),
        Text(
          [
            t.shadowPace(pace.speed),
            if (pace.lag case final lag?)
              t.shadowLag((lag.inMilliseconds / 1000).toStringAsFixed(1)),
          ].join(' · '),
          key: const ValueKey('shadow-pace'),
          style: D.text(13, color: D.secondary),
        ),
      ],
      if (_take?.file != null) ...[
        const SizedBox(height: 10),
        Align(
          alignment: Alignment.centerLeft,
          child: PressFade(
            key: const ValueKey('read-aloud-compare'),
            onTap: _compare,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  CupertinoIcons.play_circle_fill,
                  color: Palette.listenInk,
                  size: 22,
                ),
                const SizedBox(width: 6),
                Text(
                  t.readAloudCompare,
                  style: D.text(
                    14,
                    weight: FontWeight.w700,
                    color: Palette.listenInk,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    ];
  }
}

/// The round microphone button; a square stop while recording.
class _MicButton extends StatelessWidget {
  final String tooltip;
  final bool recording, small;
  final VoidCallback onTap;
  const _MicButton({
    super.key,
    required this.tooltip,
    required this.recording,
    required this.onTap,
    this.small = false,
  });

  @override
  Widget build(BuildContext context) {
    final size = small ? 40.0 : 52.0;
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: tooltip,
        child: PressFade(
          onTap: onTap,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: recording ? Palette.wrong : Palette.listenInk,
              shape: BoxShape.circle,
            ),
            child: Icon(
              recording ? CupertinoIcons.stop_fill : CupertinoIcons.mic_fill,
              color: Colors.white,
              size: small ? 18 : 22,
            ),
          ),
        ),
      ),
    );
  }
}

/// Shadowing's two ways: along with the voice, or just after it.
class _AlongSwitch extends StatelessWidget {
  final bool along;
  final ValueChanged<bool> onChanged;
  const _AlongSwitch({required this.along, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return CupertinoSlidingSegmentedControl<bool>(
      key: const ValueKey('shadow-mode'),
      groupValue: along,
      onValueChanged: (v) => onChanged(v ?? true),
      children: {
        true: Padding(
          key: const ValueKey('shadow-along'),
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Text(
            t.shadowAlong,
            style: D.text(13, weight: FontWeight.w700),
          ),
        ),
        false: Padding(
          key: const ValueKey('shadow-after'),
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Text(
            t.shadowAfter,
            style: D.text(13, weight: FontWeight.w700),
          ),
        ),
      },
    );
  }
}

/// A shadowed sentence: its text and meaning, shadowing, and the next one,
/// which waits until a take is stopped and scored (or the phone can't
/// record).
class _Shadow extends StatefulWidget {
  final DictationSentence sentence;
  final bool last;
  final Duration originalLength;
  final VoidCallback onOriginal, onNext;
  final ValueChanged<DictationCheck> onScored;
  const _Shadow({
    super.key,
    required this.sentence,
    required this.last,
    required this.originalLength,
    required this.onOriginal,
    required this.onScored,
    required this.onNext,
  });

  @override
  State<_Shadow> createState() => _ShadowState();
}

class _ShadowState extends State<_Shadow> {
  var _phase = _Phase.loading;

  /// A take of this sentence was scored.
  var _scored = false;

  /// Never while recording or scoring; otherwise once a take was scored,
  /// or when the phone can't record.
  bool get _canGoOn => switch (_phase) {
    _Phase.recording || _Phase.scoring || _Phase.loading => false,
    _Phase.unsupported || _Phase.denied => true,
    _ => _scored,
  };

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final sentence = widget.sentence;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Surface(
          radius: 22,
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                sentence.text,
                key: const ValueKey('shadow-text'),
                style: D.system(18, weight: FontWeight.w600, height: 1.45),
              ),
              if (sentence.meaning.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  sentence.meaning,
                  style: D.text(14, color: D.secondary, height: 1.4),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        _ReadAloud(
          key: ValueKey('shadow-take-${sentence.text}'),
          sentence: sentence,
          onOriginal: widget.onOriginal,
          originalLength: widget.originalLength,
          shadow: true,
          onScored: widget.onScored,
          onPhase: (phase) => setState(() {
            _phase = phase;
            if (phase == _Phase.scored) _scored = true;
          }),
        ),
        const SizedBox(height: 14),
        ActionButton(
          widget.last ? t.dictationFinish : t.dictationNext,
          key: const ValueKey('dictation-next'),
          icon: CupertinoIcons.arrow_right,
          onTap: _canGoOn ? widget.onNext : null,
        ),
      ],
    );
  }
}
