/// Speaking practice (docs/learning-methods-plan.md): what is kept of a
/// take. The audio never is; only the score and the words that came out
/// wrong, as `speech` records.
library;

import '../dictation/dictation.dart';

/// Where a take was made. Stored, so only add values.
abstract final class SpeechSource {
  /// Dictation's "Đọc to": the sentence just written, read aloud.
  static const dictation = 'dictation';
}

/// One take scored: the sentence, how much of it was heard right (0–100),
/// the words missed or misheard, and how long it took.
class SpokenAttempt {
  final String id, source, language, text;
  final DateTime at;
  final int score;
  final List<String> missed;
  final int seconds;
  const SpokenAttempt({
    required this.id,
    required this.at,
    required this.source,
    required this.language,
    required this.text,
    required this.score,
    this.missed = const [],
    this.seconds = 0,
  });

  Map<String, dynamic> toJson() => {
    'at': at.toIso8601String(),
    'source': source,
    'language': language,
    'text': text,
    'score': score,
    'missed': missed,
    'seconds': seconds,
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
