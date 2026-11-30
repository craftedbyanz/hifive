import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/state/state.dart';

void main() {
  late DateTime now;
  AppState make() => createAppState(
    store: MemoryRecordStore(),
    feedback: SilentFeedback(),
    now: () => now,
  );

  setUp(() => now = DateTime(2026, 11, 20, 9));

  test('a due word spelled right is a spelling review in the core', () {
    final state = make();
    final word = state.decks.first.words.first;
    state.rate(word, 2);
    final due = word.due!;
    final reviews = word.reviews;

    // Before it is due, spelling it is practice only.
    expect(state.spelled(word, hinted: false), isFalse);
    expect(word.reviews, reviews);

    now = due.add(const Duration(minutes: 1));
    expect(state.dueWords(now), contains(word));
    expect(state.spelled(word, hinted: false, ms: 4000), isTrue);
    final event = state.reviewLog.last;
    expect(event.rating, 2);
    expect(event.mode, 'spelling');
    expect(event.skill, 'form');
    expect(event.source, 'flowLetter');
    expect(event.ms, 4000);
    expect(word.reviews, reviews + 1);
    expect(word.due!.isAfter(now), isTrue);
    expect(state.dueWords(now), isNot(contains(word)));
  });

  test('a hint makes it Khó, and a new word is left for its first card', () {
    final state = make();
    final [first, second, ...] = state.decks.first.words;
    state.rate(first, 2);
    now = first.due!.add(const Duration(minutes: 1));
    expect(state.spelled(first, hinted: true), isTrue);
    expect(state.reviewLog.last.rating, 1);
    expect(state.reviewLog.last.hints, 1);

    expect(second.status, 'new');
    final logged = state.reviewLog.length;
    expect(state.spelled(second, hinted: false), isFalse);
    expect(state.reviewLog.length, logged);
  });

  test('a copy of a word from a saved game reviews the live card', () {
    final state = make();
    final word = state.decks.first.words.first;
    state.rate(word, 2);
    now = word.due!.add(const Duration(minutes: 1));
    // A saved game keeps its words as JSON, so it plays copies.
    final copy = FlashWord.fromJson(word.toJson());
    expect(state.spelled(copy, hinted: false), isTrue);
    expect(word.reviews, 2);
  });

  test('due words come most overdue first', () {
    final state = make();
    final [a, b, ...] = state.decks.first.words;
    state.rate(a, 2);
    now = now.add(const Duration(minutes: 30));
    state.rate(b, 2);
    now = DateTime(2026, 12, 30);
    final due = state.dueWords(now);
    expect(due.indexOf(a), lessThan(due.indexOf(b)));
  });
}
