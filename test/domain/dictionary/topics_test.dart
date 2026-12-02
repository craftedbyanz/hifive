import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/dictionary/dictionary.dart';

DictEntry e(String word, String? level, {int? rank, bool needs = false}) =>
    DictEntry(
      id: 'pack:$word',
      word: word,
      partOfSpeech: 'NOUN',
      level: level,
      rank: rank,
      senses: needs ? const [] : const [DictSense('nghĩa'), DictSense('khác')],
      needsMeaning: needs,
    );

void main() {
  final found = [
    (e('cat', 'A1', rank: 900), 0),
    (e('kitten', 'B1', rank: 4000), 0),
    (e('feline', 'C1', rank: 20000), 1),
    (e('puppy', 'A2', rank: 6000), 0),
    (e('dog', 'A1', rank: 500), 0),
    (e('dog', 'A1', rank: 500), 1),
    (e('moggy', null, rank: 25000), 0),
    (e('ocelot', null), 0),
    (e('wug', 'A1', needs: true), 0),
    (e('bad', 'A1'), 5),
  ];

  test('takes the learner\'s level first, then one below, one above, '
      'then further, then common ungraded words', () {
    final got = pickTopicWords(
      found,
      level: 'A2',
      count: 10,
      random: Random(1),
    ).map((f) => f.$1.word);
    expect(got.first, 'puppy');
    expect(got.skip(1).take(2).toSet(), {'cat', 'dog'});
    expect(got.skip(3), ['kitten', 'feline', 'moggy']);
  });

  test('leaves out words already in a deck, one word once, and the rest '
      'when enough are picked', () {
    final got = pickTopicWords(
      found,
      level: 'A1',
      count: 2,
      skip: {'cat'},
      random: Random(1),
    );
    expect(got.map((f) => f.$1.word), ['dog', 'puppy']);
  });

  test('a Korean word\'s krdict level counts as two CEFR levels', () {
    final korean = [
      (e('학교', 'beginner', rank: 400), 0),
      (e('교육', 'intermediate', rank: 2000), 0),
      (e('학문', 'advanced', rank: 9000), 0),
      (e('학생증', null, rank: 20000), 0),
    ];
    String order(String level) => pickTopicWords(
      korean,
      level: level,
      count: 4,
      random: Random(1),
    ).map((f) => f.$1.word).join(' ');
    expect(order('A2'), '학교 교육 학문 학생증');
    expect(order('B1'), '교육 학교 학문 학생증');
    expect(order('C2'), '학문 교육 학교 학생증');
  });
}
