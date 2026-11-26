import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';

void main() {
  test('words keep inner apostrophes and hyphens and skip numbers', () {
    const text = "Don't miss the well-known 24/7 café!";
    expect(
      [for (final (a, b) in wordSpans(text)) text.substring(a, b)],
      ["Don't", 'miss', 'the', 'well-known', 'café'],
    );
    expect(isLookupWord('2024'), isFalse);
    expect(isLookupWord('—'), isFalse);
    expect(isLookupWord('a'), isTrue);
  });

  test('a phrase drops edge punctuation and tidies its spaces', () {
    const line = '"Never   give up," she said.';
    expect(phraseIn(line, 0, 19), 'Never give up');
    expect(phraseIn('It’s', 0, 4), "It's");
  });

  test('the sentence around a word runs between full stops', () {
    const text = 'We went out. I met her at the bank yesterday! Then we left.';
    final at = text.indexOf('bank');
    expect(
      sentenceAround(text, at, at + 4),
      'I met her at the bank yesterday!',
    );
    expect(sentenceAround('No stop here', 3, 7), 'No stop here');
  });

  test('a long sentence is cut at words around the match', () {
    final before = List.filled(40, 'word').join(' ');
    final after = List.filled(40, 'more').join(' ');
    final text = '$before target $after.';
    final at = text.indexOf('target');
    final out = sentenceAround(text, at, at + 6, limit: 60);
    expect(out, startsWith('…word'));
    expect(out, endsWith('more…'));
    expect(out, contains('target'));
    expect(out.length, lessThanOrEqualTo(62));
    // Cut between words, never inside one.
    expect(out.replaceAll('…', '').split(' '), everyElement(isNot('')));
    for (final w in out.replaceAll('…', '').split(' ')) {
      expect(['word', 'target', 'more'], contains(w));
    }
  });
}
