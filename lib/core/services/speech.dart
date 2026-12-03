import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Whether the phone may record and recognise speech in a language.
enum SpeechAccess {
  /// Microphone and speech recognition allowed.
  granted,

  /// Either was refused; only Settings can allow it now.
  denied,

  /// Either was never asked.
  unasked,

  /// The phone can't recognise this language, or has no native side
  /// (Android for now).
  unsupported,
}

/// A word recognised in a take, with when it was said.
class SpokenWord {
  final String text;
  final Duration start, end;

  /// 0–1, as sure as the recogniser was (0 while unknown).
  final double confidence;
  const SpokenWord(
    this.text, {
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.confidence = 0,
  });
}

/// One recording of the learner: what was recognised, the words with their
/// times, and the audio, a temporary file on the phone to delete when done
/// (`SpeechService.discard`). It is never uploaded or synced.
class SpeechTake {
  final String transcript;
  final List<SpokenWord> words;
  final String? file;
  final Duration length;
  const SpeechTake(
    this.transcript, {
    this.words = const [],
    this.file,
    this.length = Duration.zero,
  });
}

/// What is heard while a take runs: the words so far and the loudness.
class SpeechProgress {
  final String partial;

  /// 0–1.
  final double level;
  const SpeechProgress(this.partial, this.level);
}

/// Why a take didn't start.
enum SpeechFailure { denied, unavailable, failed }

class SpeechException implements Exception {
  final SpeechFailure failure;
  const SpeechException(this.failure);
  @override
  String toString() => 'SpeechException($failure)';
}

/// Records the learner and recognises what they say, on the phone
/// (docs/learning-methods-plan.md). One take at a time.
abstract interface class SpeechService {
  Future<SpeechAccess> access(String locale);

  /// Asks for what was never asked; answers like [access].
  Future<SpeechAccess> ask(String locale);

  /// Starts a take in [locale] (`en-US`). With [echoCancel] the phone
  /// removes its own speaker's sound from the microphone, for speaking
  /// along with a recording. Throws [SpeechException].
  Future<void> start({required String locale, bool echoCancel = false});

  /// The words heard so far and the loudness, while a take runs.
  ValueListenable<SpeechProgress> get progress;

  /// Called when a call or another app cut the take short; it is gone.
  set onInterrupted(VoidCallback? callback);

  /// Ends the take and gives it, or null when none was running.
  Future<SpeechTake?> stop();

  /// Ends the take and throws it away.
  Future<void> cancel();

  /// Deletes [take]'s audio.
  Future<void> discard(SpeechTake take);
}

/// [SpeechService] over the iOS app delegate's `hifive/speech` channel
/// (`ios/Runner/Speech.swift`). Android has no native side yet: it answers
/// [SpeechAccess.unsupported].
class PlatformSpeech implements SpeechService {
  static const _channel = MethodChannel('hifive/speech');
  final _progress = ValueNotifier(const SpeechProgress('', 0));
  VoidCallback? _interrupted;
  var _listening = false;

  /// The longest words heard during this take: iOS sometimes ends with an
  /// empty final result, or drops what came before a pause.
  var _heard = '';

  /// Listens to the channel from the first take on, so building the
  /// service needs no Flutter binding.
  void _listen() {
    if (_listening) return;
    _listening = true;
    _channel.setMethodCallHandler((call) async {
      switch (call.method) {
        case 'partial':
          final partial = call.arguments as String? ?? '';
          if (partial.trim().length >= _heard.trim().length) _heard = partial;
          _progress.value = SpeechProgress(partial, _progress.value.level);
        case 'level':
          _progress.value = SpeechProgress(
            _progress.value.partial,
            (call.arguments as num?)?.toDouble() ?? 0,
          );
        case 'interrupted':
          _progress.value = const SpeechProgress('', 0);
          _interrupted?.call();
      }
    });
  }

  bool get _native => !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  static SpeechAccess _accessOf(Object? value) => switch (value) {
    'granted' => SpeechAccess.granted,
    'denied' => SpeechAccess.denied,
    'unasked' => SpeechAccess.unasked,
    _ => SpeechAccess.unsupported,
  };

  @override
  Future<SpeechAccess> access(String locale) async {
    if (!_native) return SpeechAccess.unsupported;
    try {
      return _accessOf(
        await _channel.invokeMethod<String>('access', {'locale': locale}),
      );
    } on Object {
      return SpeechAccess.unsupported;
    }
  }

  @override
  Future<SpeechAccess> ask(String locale) async {
    if (!_native) return SpeechAccess.unsupported;
    try {
      return _accessOf(
        await _channel.invokeMethod<String>('ask', {'locale': locale}),
      );
    } on Object {
      return SpeechAccess.unsupported;
    }
  }

  @override
  Future<void> start({required String locale, bool echoCancel = false}) async {
    if (!_native) throw const SpeechException(SpeechFailure.unavailable);
    _listen();
    _progress.value = const SpeechProgress('', 0);
    _heard = '';
    try {
      await _channel.invokeMethod<void>('start', {
        'locale': locale,
        'echoCancel': echoCancel,
      });
    } on PlatformException catch (e) {
      throw SpeechException(switch (e.code) {
        'denied' => SpeechFailure.denied,
        'unavailable' => SpeechFailure.unavailable,
        _ => SpeechFailure.failed,
      });
    }
  }

  @override
  ValueListenable<SpeechProgress> get progress => _progress;

  @override
  set onInterrupted(VoidCallback? callback) => _interrupted = callback;

  @override
  Future<SpeechTake?> stop() async {
    if (!_native) return null;
    final Map<Object?, Object?>? out;
    try {
      out = await _channel.invokeMethod<Map<Object?, Object?>>('stop');
    } on Object {
      return null;
    } finally {
      _progress.value = const SpeechProgress('', 0);
    }
    if (out == null) return null;
    Duration at(Object? seconds) =>
        Duration(microseconds: (((seconds as num?) ?? 0) * 1e6).round());
    final words = [
      for (final w in (out['words'] as List?) ?? const [])
        if (w is Map)
          SpokenWord(
            w['text'] as String? ?? '',
            start: at(w['start']),
            end: at(
              ((w['start'] as num?) ?? 0) + ((w['duration'] as num?) ?? 0),
            ),
            confidence: (w['confidence'] as num?)?.toDouble() ?? 0,
          ),
    ];
    final transcript = out['transcript'] as String? ?? '';
    final heard = _heard;
    _heard = '';
    return SpeechTake(
      // Empty at the end though words were heard: keep those, without
      // their timings.
      transcript.trim().isEmpty ? heard : transcript,
      words: words,
      file: out['file'] as String?,
      length: at(out['seconds']),
    );
  }

  @override
  Future<void> cancel() async {
    _progress.value = const SpeechProgress('', 0);
    if (!_native) return;
    try {
      await _channel.invokeMethod<void>('cancel');
    } on Object {
      // Nothing was running.
    }
  }

  @override
  Future<void> discard(SpeechTake take) async {
    final path = take.file;
    if (path == null) return;
    try {
      await File(path).delete();
    } on Object {
      // Already gone; the system clears temporary files too.
    }
  }
}

/// Hears nothing: answers with [access] and gives the [takes] in turn, for
/// tests. Records how it was used.
class SilentSpeech implements SpeechService {
  SpeechAccess accessIs;

  /// What [ask] turns [accessIs] into.
  SpeechAccess afterAsk;
  final List<SpeechTake> takes;
  var started = 0, stopped = 0, cancelled = 0, asked = 0;
  final discarded = <SpeechTake>[];
  final locales = <String>[];
  final echoCancelled = <bool>[];
  bool running = false;
  final _progress = ValueNotifier(const SpeechProgress('', 0));
  VoidCallback? _interrupted;

  SilentSpeech({
    this.accessIs = SpeechAccess.granted,
    SpeechAccess? afterAsk,
    List<SpeechTake>? takes,
  }) : afterAsk = afterAsk ?? SpeechAccess.granted,
       takes = takes ?? [];

  @override
  Future<SpeechAccess> access(String locale) async => accessIs;

  @override
  Future<SpeechAccess> ask(String locale) async {
    asked++;
    if (accessIs == SpeechAccess.unasked) accessIs = afterAsk;
    return accessIs;
  }

  @override
  Future<void> start({required String locale, bool echoCancel = false}) async {
    if (accessIs != SpeechAccess.granted) {
      throw const SpeechException(SpeechFailure.denied);
    }
    started++;
    locales.add(locale);
    echoCancelled.add(echoCancel);
    running = true;
  }

  /// Shows [partial] as if heard.
  void hear(String partial, {double level = .6}) =>
      _progress.value = SpeechProgress(partial, level);

  /// Cuts the running take short, as a phone call would.
  void interrupt() {
    running = false;
    _interrupted?.call();
  }

  @override
  ValueListenable<SpeechProgress> get progress => _progress;

  @override
  set onInterrupted(VoidCallback? callback) => _interrupted = callback;

  @override
  Future<SpeechTake?> stop() async {
    if (!running) return null;
    running = false;
    stopped++;
    _progress.value = const SpeechProgress('', 0);
    return takes.isEmpty ? const SpeechTake('') : takes.removeAt(0);
  }

  @override
  Future<void> cancel() async {
    if (running) cancelled++;
    running = false;
    _progress.value = const SpeechProgress('', 0);
  }

  @override
  Future<void> discard(SpeechTake take) async => discarded.add(take);
}
