/// A day's journal entry in the studied language (docs/journal-plan.md),
/// stored as a `journal` record with id `<language>@<yyyy-mm-dd>`: one entry
/// a language and local day, rewritten as the learner edits it, so the later
/// stamp wins.
class JournalEntry {
  /// The study language's code, `en`.
  final String language;

  /// The local day it is about, `yyyy-mm-dd`.
  final String day;
  final String text;
  final DateTime updatedAt;

  /// AI's feedback on [reviewedText], the text as it was when reviewed.
  final JournalReview? review;
  final String reviewedText;

  /// The reviews before [review], oldest first, each with the text it was
  /// of: checking again keeps the last one here, so the learner can read
  /// what they wrote and how it was marked. At most [keepEarlier].
  final List<JournalAttempt> earlier;

  static const keepEarlier = 9;

  const JournalEntry({
    required this.language,
    required this.day,
    required this.text,
    required this.updatedAt,
    this.review,
    this.reviewedText = '',
    this.earlier = const [],
  });

  /// Every review of the day, oldest first, the current one last.
  List<JournalAttempt> get attempts => [
    ...earlier,
    if (review case final r?) JournalAttempt(text: reviewedText, review: r),
  ];

  /// The day's first review: how the entry read as the learner wrote it,
  /// before any fix. Progress is measured on it.
  JournalReview? get firstReview =>
      earlier.isEmpty ? review : earlier.first.review;

  /// This entry with [next] as its review of [text]; the review it had
  /// goes to [earlier].
  JournalEntry reviewed(JournalReview next, String text) {
    final kept = [
      ...earlier,
      if (review case final r?) JournalAttempt(text: reviewedText, review: r),
    ];
    // The first review stays: progress is measured on it.
    final trimmed = kept.length <= keepEarlier
        ? kept
        : [kept.first, ...kept.skip(kept.length - keepEarlier + 1)];
    return JournalEntry(
      language: language,
      day: day,
      text: this.text,
      updatedAt: updatedAt,
      review: next,
      reviewedText: text,
      earlier: trimmed,
    );
  }

  String get id => recordId(language, day);
  static String recordId(String language, String day) => '$language@$day';

  /// Words written, for the counter and the length check.
  int get words => wordCount(text);
  static int wordCount(String text) =>
      RegExp(r"[\p{L}\p{N}']+", unicode: true).allMatches(text).length;

  /// Whether the text changed since its review, which then no longer fits.
  bool get edited => review != null && text.trim() != reviewedText.trim();

  JournalEntry copyWith({
    String? text,
    DateTime? updatedAt,
    JournalReview? review,
    String? reviewedText,
  }) => JournalEntry(
    language: language,
    day: day,
    text: text ?? this.text,
    updatedAt: updatedAt ?? this.updatedAt,
    review: review ?? this.review,
    reviewedText: reviewedText ?? this.reviewedText,
    earlier: earlier,
  );

  Map<String, dynamic> toJson() => {
    'language': language,
    'day': day,
    'text': text,
    'updatedAt': updatedAt.toIso8601String(),
    if (review case final r?) 'review': r.toJson(),
    if (review != null) 'reviewedText': reviewedText,
    if (earlier.isNotEmpty) 'earlier': [for (final a in earlier) a.toJson()],
  };

  factory JournalEntry.fromJson(Map<String, dynamic> j) => JournalEntry(
    language: j['language'] as String? ?? 'en',
    day: j['day'] as String,
    text: j['text'] as String? ?? '',
    updatedAt: DateTime.parse(j['updatedAt'] as String),
    review: j['review'] is Map
        ? JournalReview.fromJson(Map<String, dynamic>.from(j['review'] as Map))
        : null,
    reviewedText: j['reviewedText'] as String? ?? '',
    earlier: [
      for (final a in j['earlier'] as List? ?? const [])
        if (a is Map && a['review'] is Map)
          JournalAttempt.fromJson(Map<String, dynamic>.from(a)),
    ],
  );
}

/// One review of an entry and the text it was of.
class JournalAttempt {
  final String text;
  final JournalReview review;
  const JournalAttempt({required this.text, required this.review});

  Map<String, dynamic> toJson() => {'text': text, 'review': review.toJson()};

  factory JournalAttempt.fromJson(Map<String, dynamic> j) => JournalAttempt(
    text: j['text'] as String? ?? '',
    review: JournalReview.fromJson(
      Map<String, dynamic>.from(j['review'] as Map),
    ),
  );
}

enum JournalIssueKind { grammar, spelling, naturalness }

/// One mistake: the words as written, the fix, and why in Vietnamese.
class JournalIssue {
  final JournalIssueKind kind;
  final String original, fix, note;
  const JournalIssue({
    required this.kind,
    required this.original,
    required this.fix,
    this.note = '',
  });

  Map<String, dynamic> toJson() => {
    'kind': kind.name,
    'original': original,
    'fix': fix,
    'note': note,
  };

  factory JournalIssue.fromJson(Map<String, dynamic> j) => JournalIssue(
    kind: JournalIssueKind.values.firstWhere(
      (k) => k.name == j['kind'],
      orElse: () => JournalIssueKind.grammar,
    ),
    original: j['original'] as String? ?? '',
    fix: j['fix'] as String? ?? '',
    note: j['note'] as String? ?? '',
  );
}

/// AI's feedback on an entry (`worker/src/journal.ts`): scores out of 100,
/// the mistakes, a more natural rewrite and a word of advice.
class JournalReview {
  final int grammar, spelling, naturalness;
  final List<JournalIssue> issues;
  final String rewrite, summary;
  final DateTime at;
  const JournalReview({
    required this.grammar,
    required this.spelling,
    required this.naturalness,
    required this.at,
    this.issues = const [],
    this.rewrite = '',
    this.summary = '',
  });

  /// The three scores together, for the headline.
  int get overall => ((grammar + spelling + naturalness) / 3).round();

  Map<String, dynamic> toJson() => {
    'grammar': grammar,
    'spelling': spelling,
    'naturalness': naturalness,
    'issues': [for (final i in issues) i.toJson()],
    'rewrite': rewrite,
    'summary': summary,
    'at': at.toIso8601String(),
  };

  /// [j] as stored, or as the Worker sends it with [at] the time it came.
  factory JournalReview.fromJson(Map<String, dynamic> j, {DateTime? at}) =>
      JournalReview(
        grammar: (j['grammar'] as num).round(),
        spelling: (j['spelling'] as num).round(),
        naturalness: (j['naturalness'] as num).round(),
        issues: [
          for (final i in j['issues'] as List? ?? const [])
            if (i is Map) JournalIssue.fromJson(Map<String, dynamic>.from(i)),
        ],
        rewrite: j['rewrite'] as String? ?? '',
        summary: j['summary'] as String? ?? '',
        at: at ?? DateTime.parse(j['at'] as String),
      );
}

/// Ideas for what to write, in the studied language: one a day, the same
/// all day (`promptFor`).
const journalPrompts = {
  'en': [
    'What did you do today?',
    'What made you smile today?',
    'Describe something you ate today.',
    'Who did you talk to today, and what about?',
    'What was the hardest part of your day?',
    'What are you looking forward to tomorrow?',
    'Describe the place where you are right now.',
    'What did you learn today?',
    'Write about a small problem you solved today.',
    'How do you feel right now, and why?',
    'What would you change about today?',
    'Describe the weather and how it made you feel.',
    'Write about someone who helped you recently.',
    'What is one thing you want to remember from today?',
  ],
  'ko': [
    '오늘 무엇을 했어요?',
    '오늘 무엇 때문에 웃었어요?',
    '오늘 먹은 음식을 소개해 보세요.',
    '오늘 누구와 이야기했어요? 무슨 이야기를 했어요?',
    '오늘 가장 힘들었던 일은 무엇이었어요?',
    '내일 무엇이 기대돼요?',
    '지금 있는 곳을 묘사해 보세요.',
    '오늘 무엇을 배웠어요?',
    '오늘 해결한 작은 문제에 대해 써 보세요.',
    '지금 기분이 어때요? 왜 그래요?',
    '오늘 하루에서 바꾸고 싶은 것이 있어요?',
    '오늘 날씨는 어땠고, 기분은 어땠어요?',
    '최근에 도와준 사람에 대해 써 보세요.',
    '오늘 기억하고 싶은 것 한 가지는 무엇이에요?',
  ],
};

/// The idea for [day] (`yyyy-mm-dd`) in [language].
String promptFor(String language, String day) {
  final list = journalPrompts[language] ?? journalPrompts['en']!;
  final d = DateTime.tryParse(day) ?? DateTime(2026);
  final n = d.difference(DateTime(2026)).inDays;
  return list[n % list.length];
}
