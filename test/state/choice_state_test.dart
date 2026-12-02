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

  test('a "Chọn từ" answer on a due word is a recall review', () {
    final state = make();
    final [word, other, ...] = state.decks.first.words;
    state.rate(word, 2);
    // Not due yet, or never learned: practice only.
    expect(state.choseWord(word, correct: true, ms: 1200), isFalse);
    expect(state.choseWord(other, correct: true, ms: 1200), isFalse);

    now = word.due!.add(const Duration(minutes: 1));
    expect(state.choseWord(word, correct: true, ms: 1200), isTrue);
    final event = state.reviewLog.last;
    expect(event.rating, 2);
    expect(event.mode, 'choice');
    expect(event.skill, 'recall');
    expect(event.source, 'choiceGame');

    // Wrong: Học lại.
    now = word.due!.add(const Duration(minutes: 1));
    expect(state.choseWord(word, correct: false, ms: 3000), isTrue);
    expect(state.reviewLog.last.rating, 0);
  });

  test('its scores are kept apart from FlowLetter\'s best, and survive a '
      'reload', () async {
    final store = MemoryRecordStore();
    final state = createAppState(
      store: store,
      feedback: SilentFeedback(),
      now: () => now,
    );
    await state.load();
    state.finishGame(120, clearResume: false, game: 'choice');
    state.finishGame(40, clearResume: false);
    await state.flush();
    expect(state.choiceBest, 120);
    expect(state.bestScore, 40);
    expect(state.totalXp, 160);
    final again = createAppState(
      store: store,
      feedback: SilentFeedback(),
      now: () => now,
    );
    await again.load();
    expect(again.choiceBest, 120);
    expect(again.bestScore, 40);
    expect(again.gamesPlayed, 2);
  });
}
