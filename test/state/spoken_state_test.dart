import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/speech/spoken.dart';
import 'package:hifive/state/state.dart';

import '../helpers.dart';

void main() {
  test('speaking scores are kept in the study language and come back after '
      'a reload', () async {
    final store = MemoryRecordStore();
    final s = fresh(store: store);
    await s.load();
    s.setLanguage(Language.korean);
    s.saveSpoken(
      source: SpeechSource.dictation,
      text: 'Hello there.',
      check: checkSpoken('Hello there.', 'hello'),
      length: const Duration(seconds: 2),
    );
    expect(s.spoken.single.language, 'ko');
    expect(s.spoken.single.score, 50);

    final again = fresh(store: store);
    await again.load();
    expect(again.spoken.single.text, 'Hello there.');
    expect(again.spoken.single.missed, ['there']);
    expect(again.spoken.single.seconds, 2);
  });

  test('access and takes use the study language\'s speech locale', () async {
    final speech = SilentSpeech();
    final s = fresh(speech: speech);
    await s.load();
    s.setLanguage(Language.korean);
    expect(await s.speechAccess(), SpeechAccess.granted);
    await s.startSpeaking();
    expect(speech.locales.single, 'ko-KR');
  });
}
