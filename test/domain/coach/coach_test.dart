import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/coach/coach.dart';

CoachDay day(
  int hour, {
  int due = 0,
  int fresh = 0,
  bool reviewed = false,
  bool listened = false,
  bool written = false,
  bool checked = false,
  int streak = 0,
  bool studied = false,
}) => coachDay(
  CoachInput(
    now: DateTime(2026, 12, 2, hour),
    due: due,
    fresh: fresh,
    reviewed: reviewed,
    listened: listened,
    journalWritten: written,
    journalChecked: checked,
    streak: streak,
    studiedToday: studied,
  ),
);

List<CoachKind> kinds(CoachDay d) => [for (final n in d.nudges) n.kind];

void main() {
  test('in the day, words come first, then listening, then the journal', () {
    final d = day(9, due: 15);
    expect(kinds(d), [CoachKind.review, CoachKind.listen, CoachKind.journal]);
    expect(d.nudges.first.count, 15);
    expect(d.nudges.first.minutes, 3);
    expect(d.done, isEmpty);
  });

  test('with nothing due, new words are offered until some are studied', () {
    expect(kinds(day(10, fresh: 10)).first, CoachKind.newWords);
    final studied = day(10, fresh: 10, reviewed: true);
    expect(kinds(studied).first, CoachKind.listen);
    expect(studied.done, {CoachTask.vocab});
  });

  test('in the evening the journal comes first, then its check', () {
    expect(kinds(day(19, due: 4)).first, CoachKind.journal);
    final written = day(19, due: 4, written: true);
    expect(kinds(written).first, CoachKind.checkJournal);
    expect(written.done, {CoachTask.journal});
    expect(written.nudges.first.mood, CoachMood.nudge);
  });

  test('late with nothing studied, keeping the streak comes before all', () {
    final d = day(21, due: 6, streak: 12);
    expect(kinds(d).first, CoachKind.keepStreak);
    expect(d.nudges.first.count, 12);
    // Without a streak there is nothing to keep.
    expect(kinds(day(21, due: 6)).first, CoachKind.journal);
  });

  test('everything done is a party; late at night the buddy says rest', () {
    final all = day(
      15,
      reviewed: true,
      listened: true,
      written: true,
      checked: true,
    );
    expect(kinds(all), [CoachKind.allDone]);
    expect(all.done, CoachTask.values.toSet());
    expect(all.nudges.single.mood, CoachMood.party);
    final late = day(23, due: 3, studied: true, reviewed: true);
    expect(kinds(late).first, CoachKind.rest);
    expect(late.nudges.first.mood, CoachMood.sleepy);
    expect(kinds(late), contains(CoachKind.journal));
  });
}
