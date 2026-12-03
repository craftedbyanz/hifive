import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/state/state.dart';

import '../helpers.dart';

class _Phone implements DeviceTranslation {
  String? answer;
  final asked = <(String, String)>[];
  _Phone(this.answer);
  @override
  Future<String?> translate(String text, {required String from}) async {
    asked.add((text, from));
    return answer;
  }
}

class _Worker implements SentenceTranslator {
  final asked = <(String?, Language, String)>[];
  TranslateError? fails;
  @override
  Future<String> translate({
    required String? idToken,
    required Language language,
    required String text,
  }) async {
    asked.add((idToken, language, text));
    if (fails case final e?) throw TranslateException(e);
    return 'AI: $text';
  }
}

void main() {
  test('the phone translates first; the Worker only when it can\'t', () async {
    final phone = _Phone('Tuyết rất đẹp.'), worker = _Worker();
    final state = fresh(deviceTranslation: phone, sentenceTranslator: worker);
    expect(
      await state.translateSentence('  The snow\n is beautiful. '),
      'Tuyết rất đẹp.',
    );
    expect(phone.asked.single, ('The snow is beautiful.', 'en'));
    expect(worker.asked, isEmpty);

    phone.answer = null;
    expect(
      await state.translateSentence('My mom shovels.'),
      'AI: My mom shovels.',
    );
    expect(worker.asked.single.$2, Language.english);
    expect(worker.asked.single.$3, 'My mom shovels.');
  });

  test('a sentence translated once is not asked for again', () async {
    final phone = _Phone(null), worker = _Worker();
    final state = fresh(deviceTranslation: phone, sentenceTranslator: worker);
    await state.translateSentence('I like it.');
    await state.translateSentence('I  like it.');
    expect(worker.asked, hasLength(1));
  });

  test('the Worker\'s refusal reaches the caller, and isn\'t kept', () async {
    final worker = _Worker()..fails = TranslateError.dailyLimit;
    final state = fresh(
      deviceTranslation: _Phone(null),
      sentenceTranslator: worker,
    );
    await expectLater(
      state.translateSentence('Hello there.'),
      throwsA(
        isA<TranslateException>().having(
          (e) => e.error,
          'error',
          TranslateError.dailyLimit,
        ),
      ),
    );
    worker.fails = null;
    expect(await state.translateSentence('Hello there.'), 'AI: Hello there.');
    await expectLater(
      state.translateSentence('   '),
      throwsA(isA<TranslateException>()),
    );
  });
}
