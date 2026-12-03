import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/vocab/vocab.dart';

void main() {
  test('a typed answer matches whatever its case, quotes, spaces or "to"', () {
    expect(recallMatches(' Book ', 'book'), isTrue);
    expect(recallMatches('look  after.', 'look after'), isTrue);
    expect(recallMatches('don’t', "don't"), isTrue);
    expect(recallMatches('to borrow', 'borrow'), isTrue);
    expect(recallMatches('borrow', 'to borrow'), isTrue);
    expect(recallMatches('books', 'book'), isFalse);
    expect(recallMatches('', 'book'), isFalse);
  });

  test('hints show the letters one by one, never the last', () {
    expect(recallHint('look after', 0), '____ _____');
    expect(recallHint('look after', 5), 'look a____');
    expect(recallHintsMax('look after'), 8);
    expect(recallHintsMax('a'), 0);
  });

  test('ratings: right Tốt, after a hint Khó, wrong Học lại', () {
    expect(recallRating(correct: true), 2);
    expect(recallRating(correct: true, hints: 2), 1);
    expect(recallRating(correct: false), 0);
  });

  test('the prompt is two meanings, the clue the example without the word', () {
    final card = FlashWord(
      id: 'w',
      word: 'Book',
      meaning: 'đặt chỗ; quyển sách; ghi',
      example: 'I want to book a table.',
    );
    expect(recallPrompt(card), 'đặt chỗ; quyển sách');
    expect(recallClue(card), 'I want to ＿＿＿ a table.');
  });
}
