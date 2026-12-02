import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/dictation/dictation.dart';

String marks(DictationCheck c) => [
  for (final w in c.words)
    switch (w.mark) {
      DictationMark.right => w.said,
      DictationMark.wrong => '${w.typed}>${w.said}',
      DictationMark.missing => '_${w.said}',
    },
].join(' ');

void main() {
  const said = "I want to book a room for two nights, please.";

  test('case and punctuation never count', () {
    final c = checkDictation(
      said,
      'i want to book a room for two nights please',
    );
    expect(c.perfect, isTrue);
    expect(c.accuracy, 100);
  });

  test('a misspelt word stands for the right one, a missed one is a gap', () {
    final c = checkDictation(said, 'I want to book a rom for nights please');
    expect(marks(c), 'I want to book a rom>room for _two nights please');
    expect(c.right, 8);
    expect(c.accuracy, 80);
  });

  test('extra words count against the sentence', () {
    final c = checkDictation('I like tea.', 'I really like tea');
    expect(marks(c), 'I like tea');
    expect(c.extra, ['really']);
    expect(c.accuracy, 75);
    expect(c.perfect, isFalse);
  });

  test("contractions and hyphens are one word; nothing typed is all gaps", () {
    expect(
      checkDictation("Don't be late-night.", "don't be late-night").perfect,
      isTrue,
    );
    final none = checkDictation('Good morning.', '');
    expect(marks(none), '_Good _morning');
    expect(none.accuracy, 0);
  });

  test('Korean spacing is not marked', () {
    final c = checkDictation('학교에 가요.', '학교에가요');
    expect(c.perfect, isTrue);
    expect(checkDictation('학교에 가요.', '학교에 가여').accuracy, 50);
  });

  test('the hint shows the first word not yet right', () {
    expect(dictationHint(said, 'I want to'), 'b___');
    expect(dictationHint(said, said), isNull);
    expect(dictationHint('학교에 가요.', ''), '학__');
  });
}
