import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/dictation/dictation.dart';
import 'package:hifive/domain/speech/spoken.dart';

void main() {
  test('a take is scored word by word like typing', () {
    final check = checkSpoken(
      'I want to book a room for two nights.',
      'I want to look a room for nights',
    );
    expect(check.words[3].mark, DictationMark.wrong);
    expect(check.words[3].typed, 'look');
    expect(check.words[7].mark, DictationMark.missing);
    expect(check.accuracy, 78);
  });

  test('small numbers the recogniser writes as digits count as words', () {
    expect(checkSpoken('I have two cats.', 'I have 2 cats').perfect, isTrue);
    expect(
      checkSpoken('Prices rose ten percent.', 'prices rose 10%').perfect,
      isTrue,
    );
    // A sentence written with digits keeps them.
    expect(checkSpoken('Room 12 is free.', 'room 12 is free').perfect, isTrue);
  });

  test('an attempt round-trips through its record', () {
    final a = SpokenAttempt(
      id: 'x',
      at: DateTime.utc(2026, 12, 3, 9),
      source: SpeechSource.dictation,
      language: 'en',
      text: 'Hello there.',
      score: 50,
      missed: const ['there'],
      seconds: 3,
    );
    final b = SpokenAttempt.fromJson('x', a.toJson());
    expect(b.at, a.at);
    expect(b.score, 50);
    expect(b.missed, ['there']);
    expect(b.seconds, 3);
    expect(b.source, 'dictation');
  });

  test('pace compares the time said with the original\'s', () {
    final slow = paceOf(
      start: const Duration(milliseconds: 500),
      end: const Duration(milliseconds: 2500),
      original: const Duration(seconds: 1),
      along: true,
    )!;
    expect(slow.speed, 50);
    expect(slow.lag, const Duration(milliseconds: 500));
    final after = paceOf(
      start: const Duration(milliseconds: 400),
      end: const Duration(milliseconds: 1400),
      original: const Duration(milliseconds: 1250),
    )!;
    expect(after.speed, 125);
    expect(after.lag, isNull);
    expect(
      paceOf(start: Duration.zero, end: Duration.zero, original: Duration.zero),
      isNull,
    );
  });
}
