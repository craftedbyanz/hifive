/// SQ3R reading (docs/learning-methods-plan.md, step 5): Survey the text,
/// ask Questions of it, Read it, Recite it from memory, Review it later.
/// The texts are the transcripts of hifive's recorded lessons in the
/// courses that are prose ([readingCourses]); this file splits them,
/// schedules reviews and holds the AI's verdict on a recital.
library;

/// The recorded courses read as texts: stories, news and talks, not
/// dialogues or test items.
const readingCourses = {'short-stories', 'stories-for-kids', 'news', 'ted-ed'};

/// [sentences] in paragraphs of about [per] sentences.
List<String> readingParagraphs(List<String> sentences, {int per = 5}) => [
  for (var i = 0; i < sentences.length; i += per)
    sentences.sublist(i, (i + per).clamp(0, sentences.length)).join(' '),
];

/// Minutes to read [words] at an unhurried 150 words a minute, at least 1
/// (a recorded text has about as many words as 150 a minute of its audio).
int readingMinutes(int words) => (words / 150).ceil().clamp(1, 999);

/// Days after each recital before the next review: the first is a day
/// later, then 3, 7, 14 and 30 days.
const reviewDays = [1, 3, 7, 14, 30];

/// One time the learner recited the text: when, and how much the AI found
/// recalled ([coverage], null without the AI).
class ReadingVisit {
  final DateTime at;
  final int? coverage;
  const ReadingVisit(this.at, [this.coverage]);

  Map<String, dynamic> toJson() => {
    'at': at.toIso8601String(),
    'coverage': ?coverage,
  };

  factory ReadingVisit.fromJson(Map<String, dynamic> d) => ReadingVisit(
    DateTime.parse(d['at'] as String),
    (d['coverage'] as num?)?.toInt(),
  );
}

/// A text the learner has read, kept as a `reading` record under
/// `<language>:<lesson id>`: what it is and each recital. When it is due
/// again is worked out from the recitals ([dueOn]), never stored.
class ReadingRecord {
  final String language, title;
  final String? level;
  final int lesson;
  final List<ReadingVisit> visits;
  const ReadingRecord({
    required this.language,
    required this.lesson,
    required this.title,
    this.level,
    this.visits = const [],
  });

  String get id => idFor(language, lesson);
  static String idFor(String language, int lesson) => '$language:$lesson';

  ReadingRecord visited(ReadingVisit visit) => ReadingRecord(
    language: language,
    lesson: lesson,
    title: title,
    level: level,
    visits: [...visits, visit],
  );

  /// The day the next review is due (midnight), or null before any
  /// recital.
  DateTime? get dueOn {
    if (visits.isEmpty) return null;
    final last = visits.last.at;
    final gap = reviewDays[(visits.length - 1).clamp(0, reviewDays.length - 1)];
    return DateTime(last.year, last.month, last.day + gap);
  }

  bool dueBy(DateTime now) {
    final due = dueOn;
    return due != null && !due.isAfter(now);
  }

  int? get best {
    int? b;
    for (final v in visits) {
      final c = v.coverage;
      if (c != null && (b == null || c > b)) b = c;
    }
    return b;
  }

  Map<String, dynamic> toJson() => {
    'language': language,
    'lesson': lesson,
    'title': title,
    'level': ?level,
    'visits': [for (final v in visits) v.toJson()],
  };

  factory ReadingRecord.fromJson(Map<String, dynamic> d) => ReadingRecord(
    language: d['language'] as String? ?? 'en',
    lesson: (d['lesson'] as num).toInt(),
    title: d['title'] as String? ?? '',
    level: d['level'] as String?,
    visits: [
      for (final v in (d['visits'] as List?) ?? const [])
        if (v is Map) ReadingVisit.fromJson(Map<String, dynamic>.from(v)),
    ],
  );
}

/// A wrong memory: the learner's words and what the text says.
class RecallMistake {
  final String said, fix;
  const RecallMistake(this.said, this.fix);
}

/// The AI's verdict on a recital (the Worker's `/v1/reading/recall`).
class ReadingRecall {
  final int coverage, accuracy;
  final List<String> missed, answers;
  final List<RecallMistake> mistakes;
  final String note;
  const ReadingRecall({
    required this.coverage,
    required this.accuracy,
    this.missed = const [],
    this.answers = const [],
    this.mistakes = const [],
    this.note = '',
  });

  factory ReadingRecall.fromJson(Map<String, dynamic> d) {
    int score(Object? v) => ((v as num?) ?? 0).round().clamp(0, 100);
    List<String> texts(Object? v) => [
      for (final s in (v as List?) ?? const []) '$s',
    ];
    return ReadingRecall(
      coverage: score(d['coverage']),
      accuracy: score(d['accuracy']),
      missed: texts(d['missed']),
      answers: texts(d['answers']),
      mistakes: [
        for (final m in (d['mistakes'] as List?) ?? const [])
          if (m is Map)
            RecallMistake(
              m['said'] as String? ?? '',
              m['fix'] as String? ?? '',
            ),
      ],
      note: d['note'] as String? ?? '',
    );
  }
}
