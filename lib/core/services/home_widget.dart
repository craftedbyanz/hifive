import 'package:flutter/services.dart';

/// Feeds the home screen widget ("Ôn hôm nay", in the FocusActivity widget
/// extension) over the `hifive/widget` channel: what it shows as JSON, and
/// the study tree's picture when it changed. The app delegate keeps both in
/// the App Group and reloads the widget's timeline.
///
/// Without the channel (tests, Android) the calls do nothing.
abstract final class HomeWidget {
  static const _channel = MethodChannel('hifive/widget');

  static Future<void> update(String json, {Uint8List? tree}) async {
    try {
      await _channel.invokeMethod<void>('update', {
        'json': json,
        'tree': ?tree,
      });
    } on MissingPluginException {
      // Tests, Android.
    } on PlatformException {
      // The widget keeps what it showed.
    }
  }
}
