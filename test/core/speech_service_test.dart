import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/core/services/speech.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('hifive/speech');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  /// What the phone sends while the learner speaks.
  Future<void> phoneSays(String method, Object? arguments) =>
      messenger.handlePlatformMessage(
        'hifive/speech',
        const StandardMethodCodec().encodeMethodCall(
          MethodCall(method, arguments),
        ),
        (_) {},
      );

  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.iOS);
  tearDown(() {
    debugDefaultTargetPlatformOverride = null;
    messenger.setMockMethodCallHandler(channel, null);
  });

  Future<SpeechTake?> take(Map<String, Object?> stopped) async {
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method == 'stop') return stopped;
      return null;
    });
    final speech = PlatformSpeech();
    await speech.start(locale: 'en-US');
    await phoneSays('partial', 'the snow is');
    await phoneSays('partial', 'the snow is beautiful');
    // A result cleared at the end, as iOS sometimes gives.
    await phoneSays('partial', '');
    return speech.stop();
  }

  test('words heard while speaking are kept when the final result comes '
      'back empty', () async {
    final out = await take({
      'transcript': '',
      'words': <Object?>[],
      'file': '/tmp/a.m4a',
      'seconds': 2.0,
    });
    expect(out!.transcript, 'the snow is beautiful');
    expect(out.file, '/tmp/a.m4a');
  });

  test('a final result with words wins over what was heard', () async {
    final out = await take({
      'transcript': 'The snow is beautiful.',
      'words': [
        {'text': 'The', 'start': 0.1, 'duration': 0.2, 'confidence': .9},
      ],
      'file': '/tmp/b.m4a',
      'seconds': 2.0,
    });
    expect(out!.transcript, 'The snow is beautiful.');
    expect(out.words.single.text, 'The');
  });
}
