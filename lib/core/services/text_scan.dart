import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Whether the live camera can run, from [TextScan.liveState].
enum LiveScan {
  /// iOS 16 on an A12 or later, camera allowed.
  ready,

  /// The learner refused the camera; Settings can allow it.
  denied,

  /// Before iOS 16, an older phone, or no camera.
  unsupported,
}

/// A photo to scan: an upright JPEG and its size in pixels.
class ScanPhoto {
  final String path;
  final Size size;
  const ScanPhoto(this.path, this.size);
}

/// One word Vision found: its text, where it starts in its line (UTF-16),
/// and its box in 0–1 of the photo from the top left.
class ScanWord {
  final String text;
  final int start;
  final Rect box;
  const ScanWord(this.text, this.start, this.box);
}

/// One line of text Vision found, with its words.
class ScanLine {
  final String text;
  final Rect box;
  final List<ScanWord> words;
  const ScanLine(this.text, this.box, this.words);
}

/// Why a photo couldn't be taken.
enum ScanFailure {
  /// The learner refused the camera.
  denied,

  /// No camera, or anything else the phone answered.
  failed,
}

class ScanException implements Exception {
  final ScanFailure failure;
  const ScanException(this.failure);
}

/// Reads English text in photos for the dictionary's scan, over the iOS app
/// delegate's `hifive/scan` channel (Apple Vision, on the phone): the live
/// camera ([viewType], VisionKit, iOS 16+), photos taken or picked, and the
/// words in a photo with their boxes. Android has no native side yet, so
/// the scan is offered only on iOS ([enabled]).
abstract final class TextScan {
  static const _channel = MethodChannel('hifive/scan');

  /// The live camera's platform view.
  static const viewType = 'hifive/scan-camera';

  /// Lets tests offer the scan on another platform.
  @visibleForTesting
  static bool? debugEnabled;

  static bool get enabled =>
      debugEnabled ?? (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS);

  /// Whether the live camera's platform view can be shown: on iOS, and not
  /// while tests fake the scan.
  static bool get showsCamera =>
      debugEnabled == null &&
      !kIsWeb &&
      defaultTargetPlatform == TargetPlatform.iOS;

  static ValueChanged<String>? _onLiveTap;

  /// Calls [onTap] with the text the learner taps in the live camera, until
  /// it is set again or cleared with null.
  static set onLiveTap(ValueChanged<String>? onTap) {
    _onLiveTap = onTap;
    _channel.setMethodCallHandler(
      onTap == null
          ? null
          : (call) async {
              if (call.method == 'liveTapped' && call.arguments is String) {
                _onLiveTap?.call(call.arguments as String);
              }
            },
    );
  }

  /// Whether the live camera can run; asks for the camera the first time.
  static Future<LiveScan> liveState() async {
    try {
      final raw = await _channel.invokeMethod<String>('liveState');
      return LiveScan.values.firstWhere(
        (s) => s.name == raw,
        orElse: () => LiveScan.unsupported,
      );
    } on MissingPluginException {
      return LiveScan.unsupported;
    } on PlatformException {
      return LiveScan.unsupported;
    }
  }

  /// Takes a photo with the camera, or picks one from the library; null
  /// when the learner cancels. Throws [ScanException].
  static Future<ScanPhoto?> pick({required bool camera}) =>
      _photo('pick', {'source': camera ? 'camera' : 'library'});

  /// The live camera's current frame. Throws [ScanException].
  static Future<ScanPhoto?> capture() => _photo('capture', null);

  static Future<ScanPhoto?> _photo(String method, Object? args) async {
    try {
      final raw = await _channel.invokeMapMethod<String, Object?>(method, args);
      if (raw == null) return null;
      return ScanPhoto(
        raw['path']! as String,
        Size(
          (raw['width']! as num).toDouble(),
          (raw['height']! as num).toDouble(),
        ),
      );
    } on PlatformException catch (e) {
      throw ScanException(
        e.code == 'denied' ? ScanFailure.denied : ScanFailure.failed,
      );
    } on MissingPluginException {
      throw const ScanException(ScanFailure.failed);
    }
  }

  /// The lines of text in [photo] read as [locale] (a BCP 47 tag, the
  /// study language's `speechLocale`), in Vision's reading order. Throws
  /// [ScanException].
  static Future<List<ScanLine>> recognize(
    ScanPhoto photo, {
    String locale = 'en-US',
  }) async {
    try {
      final raw = await _channel.invokeListMethod<Object?>('recognize', {
        'path': photo.path,
        'language': locale,
      });
      return [
        for (final l in raw ?? const []) _line(l! as Map<Object?, Object?>),
      ];
    } on PlatformException {
      throw const ScanException(ScanFailure.failed);
    } on MissingPluginException {
      throw const ScanException(ScanFailure.failed);
    }
  }

  static ScanLine _line(Map<Object?, Object?> raw) =>
      ScanLine(raw['text']! as String, _rect(raw['box']! as List<Object?>), [
        for (final w
            in (raw['words']! as List<Object?>).cast<Map<Object?, Object?>>())
          ScanWord(
            w['text']! as String,
            (w['start']! as num).toInt(),
            _rect(w['box']! as List<Object?>),
          ),
      ]);

  static Rect _rect(List<Object?> raw) => Rect.fromLTWH(
    (raw[0] as num).toDouble(),
    (raw[1] as num).toDouble(),
    (raw[2] as num).toDouble(),
    (raw[3] as num).toDouble(),
  );

  /// Stops the live camera while another page covers it.
  static Future<void> livePause() => _quiet('livePause');

  static Future<void> liveResume() => _quiet('liveResume');

  static Future<void> _quiet(String method) async {
    try {
      await _channel.invokeMethod<void>(method);
    } on MissingPluginException {
      // No live camera here.
    } on PlatformException {
      // The camera stays as it was.
    }
  }
}
