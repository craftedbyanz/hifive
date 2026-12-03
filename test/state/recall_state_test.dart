import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/state/state.dart';

void main() {
  late DateTime now;
  AppState make() => createAppState(
    store: MemoryRecordStore(),
    feedback: SilentFeedback(),
    now: () => now,
  );

  setUp(() => now = DateTime(2026, 11, 20, 9));

  test('a recall answer on a due word is its review; otherwise practice', () {
    final state = make();
    final [word, other, ...] = state.decks.first.words;
    expect(state.recallWords(), isEmpty);
    state.rate(word, 2);
    // Learned but not due: offered as practice, no review written.
    expect(state.recallWords().map((w) => w.word), [word.word]);
    expect(state.recalled(word, correct: true), isFalse);
    expect(state.recalled(other, correct: true), isFalse);

    now = word.due!.add(const Duration(minutes: 1));
    expect(state.dueWords(now).map((w) => w.word), [word.word]);
    expect(state.recalled(word, correct: true, hints: 1, ms: 4000), isTrue);
    final event = state.reviewLog.last;
    expect(event.rating, 1);
    expect(event.mode, 'typing');
    expect(event.skill, 'recall');
    expect(event.source, 'recall');
    expect(event.hints, 1);

    now = word.due!.add(const Duration(minutes: 1));
    expect(state.recalled(word, correct: false), isTrue);
    expect(state.reviewLog.last.rating, 0);
  });
}
