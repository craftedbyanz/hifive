import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/speaking/speaking.dart';

TimedWord _w(String text, int startMs, int endMs) => TimedWord(
  text,
  Duration(milliseconds: startMs),
  Duration(milliseconds: endMs),
);

void main() {
  test('a round counts real words a minute, pauses and fillers', () {
    final stats = roundStats(
      round: 2,
      transcript: 'Um my hometown is uh small',
      words: [
        _w('Um', 0, 400),
        _w('my', 500, 700),
        _w('hometown', 700, 1200),
        // A pause of 1.3 seconds.
        _w('is', 2500, 2700),
        _w('uh', 2700, 3000),
        _w('small', 3000, 6000),
      ],
      length: const Duration(minutes: 3),
    );
    expect(stats.round, 2);
    expect(stats.words, 4);
    expect(stats.fillers, 2);
    expect(stats.pauses, 1);
    // Four words over six seconds.
    expect(stats.wordsPerMinute, 40);
  });

  test('without word times the whole round is the time', () {
    final stats = roundStats(
      round: 1,
      transcript: List.filled(120, 'word').join(' '),
      words: const [],
      length: const Duration(minutes: 2),
    );
    expect(stats.wordsPerMinute, 60);
    expect(stats.pauses, 0);
  });

  test('topics come in English only for now, three rounds of 4, 3 and 2', () {
    expect(speakingTopics(Language.english), isNotEmpty);
    expect(speakingTopics(Language.korean), isEmpty);
    expect([for (final r in talkRounds) r.inMinutes], [4, 3, 2]);
  });

  test('feedback clamps scores and reads its tips', () {
    final f = SpeakingFeedback.fromJson({
      'fluency': 120,
      'vocabulary': 70.4,
      'grammar': -3,
      'tips': [
        {'original': 'it have', 'better': 'it has', 'note': 'Số ít.'},
      ],
    });
    expect([f.fluency, f.vocabulary, f.grammar], [100, 70, 0]);
    expect(f.tips.single.better, 'it has');
  });
}
