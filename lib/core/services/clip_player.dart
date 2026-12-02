import 'dart:async';

import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';

/// Plays a stretch of an audio file on the device: a recorded dictation
/// sentence (docs/dictation-plan.md).
abstract interface class ClipPlayer {
  /// Plays [file] from [start] to [end] at [speed] (1 normal); a clip
  /// already playing stops first.
  Future<void> play(
    String file, {
    required Duration start,
    required Duration end,
    double speed = 1,
  });

  Future<void> stop();
}

/// [ClipPlayer] with just_audio. Like the device's voice, it plays with the
/// Silent switch on and ducks other audio (`PlatformFeedback`).
class PlatformClipPlayer implements ClipPlayer {
  AudioPlayer? _player;
  String? _file;
  Future<void>? _session;

  Future<void> _configure() async {
    final session = await AudioSession.instance;
    await session.configure(
      const AudioSessionConfiguration(
        avAudioSessionCategory: AVAudioSessionCategory.playback,
        avAudioSessionCategoryOptions: AVAudioSessionCategoryOptions.duckOthers,
        avAudioSessionMode: AVAudioSessionMode.spokenAudio,
        androidAudioAttributes: AndroidAudioAttributes(
          contentType: AndroidAudioContentType.speech,
          usage: AndroidAudioUsage.media,
        ),
        androidAudioFocusGainType:
            AndroidAudioFocusGainType.gainTransientMayDuck,
      ),
    );
  }

  /// Counts play and stop calls: a call overtaken by a newer one while it
  /// waits on the player gives way, so a quick second tap plays its own
  /// sentence, never the first one's.
  var _call = 0;

  @override
  Future<void> play(
    String file, {
    required Duration start,
    required Duration end,
    double speed = 1,
  }) async {
    final call = ++_call;
    bool overtaken() => call != _call;
    try {
      await (_session ??= _configure());
      final player = _player ??= AudioPlayer();
      await player.stop();
      if (overtaken()) return;
      if (_file != file) {
        // Unknown until the file loads: a failed load is tried again.
        _file = null;
        await player.setFilePath(file);
        _file = file;
      }
      if (overtaken()) return;
      await player.setClip(start: start, end: end);
      await player.setSpeed(speed);
      await player.seek(Duration.zero);
      if (overtaken()) return;
      unawaited(player.play());
    } on Object {
      // A clip that can't play leaves the lesson as it is; the learner
      // taps play again.
    }
  }

  @override
  Future<void> stop() async {
    _call++;
    try {
      await _player?.stop();
    } on Object {
      // Nothing playing.
    }
  }
}

/// Plays nothing and remembers what it was asked: for tests.
class SilentClipPlayer implements ClipPlayer {
  final played = <(String, Duration, Duration, double)>[];
  var stops = 0;

  @override
  Future<void> play(
    String file, {
    required Duration start,
    required Duration end,
    double speed = 1,
  }) async => played.add((file, start, end, speed));

  @override
  Future<void> stop() async => stops++;
}
