import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// The phone's own translation into Vietnamese, tried before the Worker's
/// AI: Apple's Translation framework over the iOS app delegate's
/// `hifive/translate` channel (iOS 18+, on the phone, free and offline once
/// the languages are downloaded; iOS may ask the learner to download
/// them). Android has no native side yet.
abstract interface class DeviceTranslation {
  /// [text] from [from] (a language code such as `en`) into Vietnamese, or
  /// null when the phone can't: an older iOS, a language pair it lacks, a
  /// download refused, or any other failure.
  Future<String?> translate(String text, {required String from});
}

/// [DeviceTranslation] over `hifive/translate`. After the phone says it
/// can't translate a language (or the learner declines its download), it
/// isn't asked again for that language until the app restarts, so the
/// download isn't offered each time.
class PlatformTranslation implements DeviceTranslation {
  static const _channel = MethodChannel('hifive/translate');
  final _refused = <String>{};

  @override
  Future<String?> translate(String text, {required String from}) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.iOS) return null;
    if (_refused.contains(from)) return null;
    try {
      // Long enough for the learner to accept a language download.
      final out = await _channel
          .invokeMethod<String>('translate', {
            'text': text,
            'from': from,
            'to': 'vi',
          })
          .timeout(const Duration(seconds: 90));
      final got = out?.trim() ?? '';
      if (got.isEmpty) {
        _refused.add(from);
        return null;
      }
      return got;
    } on MissingPluginException {
      _refused.add(from);
      return null;
    } on PlatformException {
      _refused.add(from);
      return null;
    } on TimeoutException {
      _refused.add(from);
      return null;
    }
  }
}

/// No translation on the phone: tests, and platforms without one.
class NoDeviceTranslation implements DeviceTranslation {
  const NoDeviceTranslation();
  @override
  Future<String?> translate(String text, {required String from}) async => null;
}
