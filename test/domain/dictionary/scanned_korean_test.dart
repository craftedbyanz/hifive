import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';

void main() {
  test('Korean words in scanned text can be looked up', () {
    const line = '저는 학교에서 공부해요.';
    expect(isLookupWord('학교에서'), isTrue);
    expect(
      [for (final (a, b) in wordSpans(line)) line.substring(a, b)],
      ['저는', '학교에서', '공부해요'],
    );
    expect(phraseIn(line, 3, 8), '학교에서');
  });
}
