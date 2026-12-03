/// Speaking practice (docs/learning-methods-plan.md): what is kept of a
/// take. The audio never is; only the score and the words that came out
/// wrong, as `speech` records.
library;

import '../dictation/dictation.dart';

/// Where a take was made. Stored, so only add values.
abstract final class SpeechSource {
  /// Dictation's "Đọc to": the sentence just written, read aloud.
  static const dictation = 'dictation';

  /// Shadowing a recorded lesson: said along with the voice, or just after.
  static const shadowing = 'shadowing';

  /// A round of a 4-3-2 talk; its text is the topic.
  static const talk = 'talk';
}

/// How a shadowed take kept time with the original: [speed] is the
/// original's length over the learner's, in percent (100 the same pace,
/// above it faster), and [lag] how long after the original started the
/// learner's first word came, when said along with it.
class SpeakingPace {
  final int speed;
  final Duration? lag;
  const SpeakingPace(this.speed, {this.lag});
}

/// The pace of a take whose first recognised word started at [start] and
/// whose last ended at [end], against an [original] that lasts this long;
/// null when the times are unknown. [along]: the take started with the
/// original, so [start] is the lag.
SpeakingPace? paceOf({
  required Duration start,
  required Duration end,
  required Duration original,
  bool along = false,
}) {
  final spoken = end - start;
  if (spoken <= Duration.zero || original <= Duration.zero) return null;
  return SpeakingPace(
    (100 * original.inMilliseconds / spoken.inMilliseconds).round(),
    lag: along ? start : null,
  );
}

/// One take scored: the sentence, how much of it was heard right (0–100),
/// the words missed or misheard, and how long it took.
class SpokenAttempt {
  final String id, source, language, text;
  final DateTime at;
  final int score;
  final List<String> missed;
  final int seconds;

  /// A shadowed take's pace ([SpeakingPace.speed]) and lag in
  /// milliseconds, when known.
  final int? pace, lagMs;

  /// A talk round's number (1–3), words a minute, pauses and filler words;
  /// a talk has no [score].
  final int? round, wpm, pauses, fillers;
  const SpokenAttempt({
    required this.id,
    required this.at,
    required this.source,
    required this.language,
    required this.text,
    required this.score,
    this.missed = const [],
    this.seconds = 0,
    this.pace,
    this.lagMs,
    this.round,
    this.wpm,
    this.pauses,
    this.fillers,
  });

  Map<String, dynamic> toJson() => {
    'at': at.toIso8601String(),
    'source': source,
    'language': language,
    'text': text,
    'score': score,
    'missed': missed,
    'seconds': seconds,
    'pace': ?pace,
    'lagMs': ?lagMs,
    'round': ?round,
    'wpm': ?wpm,
    'pauses': ?pauses,
    'fillers': ?fillers,
  };

  factory SpokenAttempt.fromJson(String id, Map<String, dynamic> d) =>
      SpokenAttempt(
        id: id,
        at: DateTime.parse(d['at'] as String),
        source: d['source'] as String? ?? SpeechSource.dictation,
        language: d['language'] as String? ?? 'en',
        text: d['text'] as String? ?? '',
        score: (d['score'] as num?)?.toInt() ?? 0,
        missed: [for (final w in (d['missed'] as List?) ?? const []) '$w'],
        seconds: (d['seconds'] as num?)?.toInt() ?? 0,
        pace: (d['pace'] as num?)?.toInt(),
        lagMs: (d['lagMs'] as num?)?.toInt(),
        round: (d['round'] as num?)?.toInt(),
        wpm: (d['wpm'] as num?)?.toInt(),
        pauses: (d['pauses'] as num?)?.toInt(),
        fillers: (d['fillers'] as num?)?.toInt(),
      );
}

const _numbers = {
  '0': 'zero',
  '1': 'one',
  '2': 'two',
  '3': 'three',
  '4': 'four',
  '5': 'five',
  '6': 'six',
  '7': 'seven',
  '8': 'eight',
  '9': 'nine',
  '10': 'ten',
  '11': 'eleven',
  '12': 'twelve',
  '13': 'thirteen',
  '14': 'fourteen',
  '15': 'fifteen',
  '16': 'sixteen',
  '17': 'seventeen',
  '18': 'eighteen',
  '19': 'nineteen',
  '20': 'twenty',
};

/// [heard] as the recogniser wrote it, with small English numbers spelled
/// out as a sentence writes them ("2" → "two"), and "%" as "percent".
String _spelled(String heard, String said) {
  final digits = RegExp(r'\d').hasMatch(said);
  return heard
      .replaceAll('%', ' percent')
      .replaceAllMapped(
        RegExp(r'\b\d{1,2}\b'),
        (m) => digits ? m[0]! : _numbers[m[0]!] ?? m[0]!,
      );
}

/// [heard] (the recogniser's transcript) checked against [said], word by
/// word as dictation checks typing: a word heard as another is
/// [DictationMark.wrong], one not heard [DictationMark.missing].
DictationCheck checkSpoken(String said, String heard) =>
    checkDictation(said, _spelled(heard, said));
