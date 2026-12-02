/// The study buddy on Home (docs/coach-plan.md): what the learner has done
/// today and what to suggest next, from the time of day and the day so
/// far. Decided on the device, the same way every time for the same day.
library;

/// The three things a day of study holds.
enum CoachTask { vocab, listen, journal }

/// What the buddy suggests.
enum CoachKind {
  /// Review the words due ([CoachNudge.count] of them).
  review,

  /// Nothing is due: learn new words.
  newWords,

  /// Listen to something today.
  listen,

  /// Write today's journal.
  journal,

  /// Today's journal is written but not checked.
  checkJournal,

  /// Late, nothing studied today and a streak to lose: review a few words.
  keepStreak,

  /// Everything done today.
  allDone,

  /// Late at night: rest, more tomorrow.
  rest,
}

/// How the buddy looks while saying it.
enum CoachMood { happy, nudge, sleepy, party }

class CoachNudge {
  final CoachKind kind;

  /// Words to review or learn, or the streak's days, as the kind needs.
  final int count;

  /// Minutes the words take, for [CoachKind.review].
  final int minutes;
  final CoachMood mood;
  const CoachNudge(
    this.kind, {
    this.count = 0,
    this.minutes = 0,
    this.mood = CoachMood.happy,
  });
}

/// Today as the buddy sees it: what is done, and the suggestions, best
/// first. There is always at least one.
class CoachDay {
  final Set<CoachTask> done;
  final List<CoachNudge> nudges;
  const CoachDay({required this.done, required this.nudges});
}

/// What the learner did today and has waiting.
class CoachInput {
  final DateTime now;

  /// Words due for review, and new words still offered today.
  final int due, fresh;

  /// Whether a word was rated, a minute listened, the journal written (and
  /// checked) today.
  final bool reviewed, listened, journalWritten, journalChecked;

  /// Days in a row studied (`AppState.streak`), and whether today counts.
  final int streak;
  final bool studiedToday;

  /// Seconds a card takes, for the estimate.
  static const secondsPerCard = 12;

  const CoachInput({
    required this.now,
    required this.due,
    required this.fresh,
    required this.reviewed,
    required this.listened,
    required this.journalWritten,
    required this.journalChecked,
    required this.streak,
    required this.studiedToday,
  });
}

/// The buddy's view of today from [i].
CoachDay coachDay(CoachInput i) {
  final hour = i.now.hour;
  final night = hour >= 22 || hour < 5;
  final evening = hour >= 18 && !night;
  final vocabDone = i.reviewed || (i.due == 0 && i.fresh == 0);
  final done = {
    if (vocabDone) CoachTask.vocab,
    if (i.listened) CoachTask.listen,
    if (i.journalWritten) CoachTask.journal,
  };
  final words = (i.due > 0 ? i.due : i.fresh).clamp(0, 20);
  final minutes = (words * CoachInput.secondsPerCard / 60).ceil().clamp(1, 99);
  final mood = evening ? CoachMood.nudge : CoachMood.happy;
  final vocab = i.due > 0
      ? CoachNudge(CoachKind.review, count: i.due, minutes: minutes, mood: mood)
      : i.fresh > 0 && !i.reviewed
      ? CoachNudge(CoachKind.newWords, count: i.fresh, mood: mood)
      : null;
  final listen = i.listened ? null : CoachNudge(CoachKind.listen, mood: mood);
  final journal = i.journalWritten
      ? (i.journalChecked
            ? null
            : CoachNudge(CoachKind.checkJournal, mood: mood))
      : CoachNudge(CoachKind.journal, mood: mood);
  final streakAtRisk = (hour >= 20 || night) && !i.studiedToday && i.streak > 0;

  final nudges = <CoachNudge>[
    if (streakAtRisk)
      CoachNudge(
        CoachKind.keepStreak,
        count: i.streak,
        minutes: minutes,
        mood: CoachMood.nudge,
      ),
    if (evening || night) ...[
      ?journal,
      ?vocab,
      ?listen,
    ] else ...[
      ?vocab,
      ?listen,
      ?journal,
    ],
  ];
  if (nudges.isEmpty) {
    nudges.add(const CoachNudge(CoachKind.allDone, mood: CoachMood.party));
  } else if (night && !streakAtRisk) {
    // Late with work left: the buddy says to rest, then offers the rest.
    nudges.insert(0, const CoachNudge(CoachKind.rest, mood: CoachMood.sleepy));
  }
  return CoachDay(done: done, nudges: nudges);
}
