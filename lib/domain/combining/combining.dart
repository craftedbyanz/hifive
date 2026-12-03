/// Sentence combining (docs/learning-methods-plan.md, step 4): two to four
/// short sentences joined into one, practising a pattern. An answer that
/// matches a model answer is right on the phone; any other goes to the
/// Worker's AI, which knows many answers can be right. Offline, the model
/// answers are shown to compare with.
library;

import '../models/models.dart';

/// What a set practises. Stored with nothing, so it can grow freely.
enum CombinePattern {
  andButSo('and · but · so'),
  because('because'),
  although('although · even though'),
  when('when · before · after'),
  relative('who · which · that'),
  ifClause('if · unless'),
  participle('-ing · -ed'),
  appositive('appositive'),
  purpose('to · so that');

  /// The words the pattern turns on, as shown to the learner.
  final String words;
  const CombinePattern(this.words);
}

/// Short sentences to join, at a CEFR level, with model answers.
class CombineSet {
  final String id, level;
  final CombinePattern pattern;
  final List<String> parts, answers;
  const CombineSet(this.id, this.level, this.pattern, this.parts, this.answers);
}

const _english = <CombineSet>[
  // A1
  CombineSet(
    'a1-and-1',
    'A1',
    CombinePattern.andButSo,
    ['I have a cat.', 'I have a dog.'],
    ['I have a cat and a dog.'],
  ),
  CombineSet(
    'a1-but-1',
    'A1',
    CombinePattern.andButSo,
    ['My brother is tall.', 'I am short.'],
    [
      'My brother is tall, but I am short.',
      'My brother is tall but I am short.',
    ],
  ),
  CombineSet(
    'a1-so-1',
    'A1',
    CombinePattern.andButSo,
    ['I was hungry.', 'I ate a sandwich.'],
    ['I was hungry, so I ate a sandwich.', 'I was hungry so I ate a sandwich.'],
  ),
  CombineSet(
    'a1-because-1',
    'A1',
    CombinePattern.because,
    ['She is happy.', 'It is her birthday.'],
    ['She is happy because it is her birthday.'],
  ),
  CombineSet(
    'a1-and-2',
    'A1',
    CombinePattern.andButSo,
    ['Tom plays football.', 'Tom plays tennis.', 'Tom plays every weekend.'],
    ['Tom plays football and tennis every weekend.'],
  ),
  CombineSet(
    'a1-when-1',
    'A1',
    CombinePattern.when,
    ['I get up.', 'I drink a glass of water.'],
    [
      'When I get up, I drink a glass of water.',
      'I drink a glass of water when I get up.',
    ],
  ),
  // A2
  CombineSet(
    'a2-because-1',
    'A2',
    CombinePattern.because,
    ['I stayed home.', 'It was raining.'],
    [
      'I stayed home because it was raining.',
      'Because it was raining, I stayed home.',
    ],
  ),
  CombineSet(
    'a2-although-1',
    'A2',
    CombinePattern.although,
    ['The film was long.', 'We enjoyed it.'],
    [
      'Although the film was long, we enjoyed it.',
      'We enjoyed the film although it was long.',
      'We enjoyed the film even though it was long.',
    ],
  ),
  CombineSet(
    'a2-who-1',
    'A2',
    CombinePattern.relative,
    ['I have a friend.', 'She lives in Japan.'],
    [
      'I have a friend who lives in Japan.',
      'I have a friend that lives in Japan.',
    ],
  ),
  CombineSet(
    'a2-which-1',
    'A2',
    CombinePattern.relative,
    ['I bought a new phone.', 'It was very expensive.'],
    [
      'I bought a new phone, which was very expensive.',
      'The new phone that I bought was very expensive.',
    ],
  ),
  CombineSet(
    'a2-before-1',
    'A2',
    CombinePattern.when,
    ['I finished my homework.', 'Then I watched TV.'],
    [
      'After I finished my homework, I watched TV.',
      'I finished my homework before I watched TV.',
      'I watched TV after I finished my homework.',
    ],
  ),
  CombineSet(
    'a2-if-1',
    'A2',
    CombinePattern.ifClause,
    ['It might rain tomorrow.', 'Then we will stay inside.'],
    [
      'If it rains tomorrow, we will stay inside.',
      'We will stay inside if it rains tomorrow.',
    ],
  ),
  CombineSet(
    'a2-to-1',
    'A2',
    CombinePattern.purpose,
    ['I went to the shop.', 'I wanted to buy some milk.'],
    ['I went to the shop to buy some milk.'],
  ),
  CombineSet(
    'a2-but-2',
    'A2',
    CombinePattern.andButSo,
    [
      'The hotel was cheap.',
      'The hotel was clean.',
      'The hotel was far from the beach.',
    ],
    [
      'The hotel was cheap and clean, but it was far from the beach.',
      'The hotel was cheap and clean but far from the beach.',
    ],
  ),
  // B1
  CombineSet(
    'b1-which-1',
    'B1',
    CombinePattern.relative,
    [
      'Hanoi is the capital of Vietnam.',
      'Hanoi has many old streets.',
      'Many tourists visit them every year.',
    ],
    [
      'Hanoi, the capital of Vietnam, has many old streets which many tourists visit every year.',
      'Hanoi, which is the capital of Vietnam, has many old streets that many tourists visit every year.',
    ],
  ),
  CombineSet(
    'b1-participle-1',
    'B1',
    CombinePattern.participle,
    ['She opened the door.', 'She saw a big box on the floor.'],
    [
      'Opening the door, she saw a big box on the floor.',
      'When she opened the door, she saw a big box on the floor.',
    ],
  ),
  CombineSet(
    'b1-although-1',
    'B1',
    CombinePattern.although,
    ['He studied hard.', 'He did not pass the exam.'],
    [
      'Although he studied hard, he did not pass the exam.',
      'Even though he studied hard, he didn\'t pass the exam.',
      'He didn\'t pass the exam although he studied hard.',
    ],
  ),
  CombineSet(
    'b1-unless-1',
    'B1',
    CombinePattern.ifClause,
    ['You should not call me.', 'The only exception is an emergency.'],
    [
      'Don\'t call me unless it is an emergency.',
      'You shouldn\'t call me unless it\'s an emergency.',
    ],
  ),
  CombineSet(
    'b1-appositive-1',
    'B1',
    CombinePattern.appositive,
    [
      'Mr Long is my neighbour.',
      'Mr Long is a doctor.',
      'He helped me last night.',
    ],
    [
      'Mr Long, my neighbour, is a doctor who helped me last night.',
      'My neighbour, Mr Long, is a doctor, and he helped me last night.',
    ],
  ),
  CombineSet(
    'b1-sothat-1',
    'B1',
    CombinePattern.purpose,
    ['I wrote the address down.', 'I did not want to forget it.'],
    [
      'I wrote the address down so that I wouldn\'t forget it.',
      'I wrote the address down so I wouldn\'t forget it.',
    ],
  ),
  CombineSet(
    'b1-because-2',
    'B1',
    CombinePattern.because,
    [
      'The flight was cancelled.',
      'There was a storm.',
      'We had to stay at the airport overnight.',
    ],
    [
      'Because there was a storm, the flight was cancelled and we had to stay at the airport overnight.',
      'The flight was cancelled because of a storm, so we had to stay at the airport overnight.',
    ],
  ),
  // B2
  CombineSet(
    'b2-participle-1',
    'B2',
    CombinePattern.participle,
    [
      'The bridge was built in 1902.',
      'The bridge is the oldest in the city.',
      'It is still used every day.',
    ],
    [
      'Built in 1902, the bridge is the oldest in the city and is still used every day.',
      'The bridge, built in 1902, is the oldest in the city and is still used every day.',
    ],
  ),
  CombineSet(
    'b2-appositive-1',
    'B2',
    CombinePattern.appositive,
    [
      'Marie Curie won two Nobel Prizes.',
      'She was a Polish-born scientist.',
      'She studied radioactivity.',
    ],
    [
      'Marie Curie, a Polish-born scientist who studied radioactivity, won two Nobel Prizes.',
    ],
  ),
  CombineSet(
    'b2-although-1',
    'B2',
    CombinePattern.although,
    [
      'The company made a profit this year.',
      'It is closing two of its shops.',
      'Online sales are growing.',
    ],
    [
      'Although the company made a profit this year, it is closing two of its shops as online sales grow.',
      'Even though it made a profit this year, the company is closing two of its shops because online sales are growing.',
    ],
  ),
  CombineSet(
    'b2-whose-1',
    'B2',
    CombinePattern.relative,
    [
      'I met a writer.',
      'Her first novel became a film.',
      'The film won several awards.',
    ],
    [
      'I met a writer whose first novel became an award-winning film.',
      'I met a writer whose first novel became a film that won several awards.',
    ],
  ),
];

/// The sets for [language]; none yet but English's.
List<CombineSet> combineSets(Language language) =>
    language == Language.english ? _english : const [];

String _norm(String s) => s
    .toLowerCase()
    .replaceAll('’', "'")
    .replaceAll(RegExp(r"[^\p{L}\p{N}' ]", unicode: true), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

/// Whether [typed] is one of [set]'s model answers, ignoring case,
/// punctuation and spacing.
bool matchesModel(CombineSet set, String typed) {
  final t = _norm(typed);
  return t.isNotEmpty && set.answers.any((a) => _norm(a) == t);
}

/// The verdict on a combined sentence: a [score] 0–100, whether it is
/// [correct], a note in Vietnamese, the sentence corrected ([better]) and
/// other good ways. [offline]: no AI was reached; only the model answers
/// can be shown, and [score] is null.
class CombineCheck {
  final int? score;
  final bool correct, offline;
  final String note, better;
  final List<String> alternatives;
  const CombineCheck({
    required this.score,
    required this.correct,
    this.note = '',
    this.better = '',
    this.alternatives = const [],
    this.offline = false,
  });

  /// Right as a model answer has it.
  const CombineCheck.model(String answer)
    : score = 100,
      correct = true,
      note = '',
      better = answer,
      alternatives = const [],
      offline = false;

  const CombineCheck.offline()
    : score = null,
      correct = false,
      note = '',
      better = '',
      alternatives = const [],
      offline = true;

  factory CombineCheck.fromJson(Map<String, dynamic> d) {
    final score = ((d['score'] as num?) ?? 0).round().clamp(0, 100);
    return CombineCheck(
      score: score,
      correct: d['correct'] as bool? ?? score >= 80,
      note: d['note'] as String? ?? '',
      better: d['better'] as String? ?? '',
      alternatives: [
        for (final a in (d['alternatives'] as List?) ?? const []) '$a',
      ],
    );
  }
}

/// A set's best score and when it was last done, kept as a `combine`
/// record under the set's id.
class CombineResult {
  final int best;
  final DateTime at;
  const CombineResult(this.best, this.at);

  Map<String, dynamic> toJson() => {'best': best, 'at': at.toIso8601String()};

  factory CombineResult.fromJson(Map<String, dynamic> d) => CombineResult(
    ((d['best'] as num?) ?? 0).toInt(),
    DateTime.parse(d['at'] as String),
  );
}
