import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';
import 'package:hifive/domain/game/game.dart';
import 'package:hifive/domain/models/models.dart';

DictEntry e(String word, String meaning, {String pos = 'NOUN'}) => DictEntry(
  id: 'pack:$word',
  word: word,
  partOfSpeech: pos,
  uk: '/$word/',
  senses: [DictSense(meaning)],
);

void main() {
  final bank = FlashWord(
    id: 'w1',
    word: 'bank',
    meaning: 'ngân hàng; bờ sông',
    partOfSpeech: 'NOUN',
    phonetic: '/bæŋk/',
    example: 'I went to the bank to get money.',
  );

  test('the other answers never mean the same, nor repeat the word', () {
    final picked = pickDistractors(bank, [
      e('bank', 'ngân hàng'),
      e('shore', 'bờ sông'),
      e('Ngan', 'Ngân Hàng (tên)'),
      e('bench', 'ghế dài'),
      e('band', 'ban nhạc'),
      e('bench', 'ghế băng'),
      e('shop', 'cửa hàng'),
    ], random: Random(1));
    expect(picked.map((x) => x.word).toSet(), {'bench', 'band', 'shop'});
  });

  test('a question has four answers, one right, and a blanked hint', () {
    final q = choiceQuestion(bank, [
      e('bench', 'ghế dài'),
      e('band', 'ban nhạc'),
      e('shop', 'cửa hàng'),
    ], random: Random(3));
    expect(q.options, hasLength(4));
    expect(q.options[q.answer].word, 'bank');
    expect(q.prompt, 'ngân hàng; bờ sông');
    expect(q.hint, 'I went to the ＿＿＿ to get money.');
    expect(q.options.where((o) => o.word == 'bench').single.meaning, 'ghế dài');
  });

  test('points: speed, streak and hint', () {
    expect(choicePoints(correct: false, ms: 500, streak: 0), 0);
    expect(choicePoints(correct: true, ms: 1000, streak: 1), 15);
    expect(choicePoints(correct: true, ms: 2500, streak: 3), 20);
    expect(choicePoints(correct: true, ms: 9000, streak: 5), 20);
    expect(choicePoints(correct: true, ms: 4000, streak: 1, hinted: true), 6);
  });

  test('an answer rates the word, and a round earns stars', () {
    expect(choiceRating(correct: false, ms: 900), 0);
    expect(choiceRating(correct: true, ms: 900, hinted: true), 1);
    expect(choiceRating(correct: true, ms: 7000), 1);
    expect(choiceRating(correct: true, ms: 2000), 2);
    expect(choiceStars(9, 10), 3);
    expect(choiceStars(7, 10), 2);
    expect(choiceStars(4, 10), 1);
    expect(choiceStars(3, 10), 0);
  });
}
