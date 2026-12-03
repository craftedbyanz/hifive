/// 4-3-2 speaking (docs/learning-methods-plan.md, step 3): the learner
/// talks about one topic three times, in 4, 3 and then 2 minutes, so the
/// same ideas come out more fluently each time. The phone recognises each
/// round; this file measures it and holds the AI's feedback.
library;

import '../models/models.dart';

/// The three rounds' lengths.
const talkRounds = [
  Duration(minutes: 4),
  Duration(minutes: 3),
  Duration(minutes: 2),
];

/// A topic to talk about, in the study language, with a few ideas to
/// prepare from.
class SpeakingTopic {
  final String id, title;
  final List<String> ideas;
  const SpeakingTopic(this.id, this.title, this.ideas);
}

const _english = [
  SpeakingTopic('hometown', 'Your hometown', [
    'Where it is and how big it is',
    'What people do there',
    'A place you love there, and why',
    'How it has changed',
  ]),
  SpeakingTopic('day', 'A normal day in your life', [
    'Your morning routine',
    'Work or study',
    'Meals and free time',
    'What you would change about it',
  ]),
  SpeakingTopic('friend', 'Your best friend', [
    'How you met',
    'What they are like',
    'Something you did together',
    'Why the friendship matters',
  ]),
  SpeakingTopic('trip', 'A trip you remember', [
    'Where and when you went',
    'Who you went with',
    'The best and worst moments',
    'What you learned',
  ]),
  SpeakingTopic('food', 'Your favourite food', [
    'What it is and how it tastes',
    'Who makes it, or where you eat it',
    'A memory connected to it',
    'Would you recommend it, and to whom',
  ]),
  SpeakingTopic('learning', 'Why you are learning English', [
    'When you started',
    'What is hard and what is easy',
    'How you practise',
    'What you want to do with it',
  ]),
  SpeakingTopic('work', 'Your job or your dream job', [
    'What you do or want to do',
    'The skills it needs',
    'What you like and dislike about it',
    'Where you see yourself in five years',
  ]),
  SpeakingTopic('phone', 'Phones and social media', [
    'How much you use your phone',
    'The apps you use most',
    'Good and bad effects',
    'Rules you would make for yourself',
  ]),
  SpeakingTopic('weekend', 'Your perfect weekend', [
    'Where you would be',
    'Who would be with you',
    'What you would do each day',
    'Why it would be perfect',
  ]),
  SpeakingTopic('book', 'A book, film or show you like', [
    'What it is about',
    'Your favourite character or moment',
    'Why it stayed with you',
    'Who should watch or read it',
  ]),
  SpeakingTopic('city', 'Living in a city or the countryside', [
    'Where you live now',
    'Good things about each',
    'Problems of each',
    'Where you would like to live, and why',
  ]),
  SpeakingTopic('habit', 'A habit you want to build', [
    'What the habit is',
    'Why it matters to you',
    'What has stopped you so far',
    'Your plan to keep it',
  ]),
];

/// The topics for [language]; none yet but English's.
List<SpeakingTopic> speakingTopics(Language language) =>
    language == Language.english ? _english : const [];

/// A recognised word with when it was said.
class TimedWord {
  final String text;
  final Duration start, end;
  const TimedWord(this.text, this.start, this.end);
}

/// One round measured: words, words a minute, pauses of a second or more
/// between words, and filler words (um, uh, …).
class RoundStats {
  final int round;
  final Duration length;
  final String transcript;
  final int words, wordsPerMinute, pauses, fillers;
  const RoundStats({
    required this.round,
    required this.length,
    required this.transcript,
    required this.words,
    required this.wordsPerMinute,
    required this.pauses,
    required this.fillers,
  });
}

const _fillers = {'um', 'umm', 'uh', 'uhh', 'er', 'erm', 'ah', 'hmm', 'mm'};

final _word = RegExp(r"[\p{L}\p{N}]+(?:['’][\p{L}]+)*", unicode: true);

/// A pause: this long or more between two words.
const pauseLength = Duration(seconds: 1);

/// [round] (1–3) measured from its [transcript], the recognised [words]
/// with their times, and how long it was recorded ([length]). Words a
/// minute count real words (fillers left out) over the time from the first
/// word to the last, or over [length] without times.
RoundStats roundStats({
  required int round,
  required String transcript,
  required List<TimedWord> words,
  required Duration length,
}) {
  final all = [
    for (final m in _word.allMatches(transcript)) m[0]!.toLowerCase(),
  ];
  final fillers = all.where(_fillers.contains).length;
  final real = all.length - fillers;
  var pauses = 0;
  for (var i = 1; i < words.length; i++) {
    if (words[i].start - words[i - 1].end >= pauseLength) pauses++;
  }
  final spoken = words.length > 1 ? words.last.end - words.first.start : length;
  final minutes = spoken.inMilliseconds / 60000;
  return RoundStats(
    round: round,
    length: length,
    transcript: transcript,
    words: real,
    wordsPerMinute: minutes <= 0 ? 0 : (real / minutes).round(),
    pauses: pauses,
    fillers: fillers,
  );
}

/// A better way to say something the learner said.
class SpeakingTip {
  final String original, better, note;
  const SpeakingTip(this.original, this.better, this.note);
}

/// The AI's feedback on a talk (the Worker's `/v1/speaking/feedback`):
/// scores 0–100, how the rounds improved, tips and a summary, in
/// Vietnamese.
class SpeakingFeedback {
  final int fluency, vocabulary, grammar;
  final String progress, summary;
  final List<SpeakingTip> tips;
  const SpeakingFeedback({
    required this.fluency,
    required this.vocabulary,
    required this.grammar,
    this.progress = '',
    this.summary = '',
    this.tips = const [],
  });

  factory SpeakingFeedback.fromJson(Map<String, dynamic> d) {
    int score(Object? v) => ((v as num?) ?? 0).round().clamp(0, 100);
    return SpeakingFeedback(
      fluency: score(d['fluency']),
      vocabulary: score(d['vocabulary']),
      grammar: score(d['grammar']),
      progress: d['progress'] as String? ?? '',
      summary: d['summary'] as String? ?? '',
      tips: [
        for (final t in (d['tips'] as List?) ?? const [])
          if (t is Map)
            SpeakingTip(
              t['original'] as String? ?? '',
              t['better'] as String? ?? '',
              t['note'] as String? ?? '',
            ),
      ],
    );
  }
}
