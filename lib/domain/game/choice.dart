/// "Chọn từ" (docs/choice-game-plan.md): a Vietnamese meaning and four
/// words of the studied language, one of them right. Building questions,
/// scoring answers and what an answer means for the word's memory.
library;

import 'dart:math';

import '../dictionary/dictionary.dart';
import '../models/models.dart';
import '../sync/reviews.dart' show wordKey;

/// One answer offered: the word, how it is said, and its meaning, shown
/// after a wrong pick so the learner sees what they chose.
class ChoiceOption {
  final String word, pronunciation, meaning;
  const ChoiceOption(this.word, {this.pronunciation = '', this.meaning = ''});
}

class ChoiceQuestion {
  /// The card asked about; its review is written through it.
  final FlashWord card;

  /// The Vietnamese meaning shown.
  final String prompt;
  final List<ChoiceOption> options;

  /// Where the right word is in [options].
  final int answer;

  /// A sentence using the word with it blanked out, or empty: the hint.
  final String hint;
  const ChoiceQuestion({
    required this.card,
    required this.prompt,
    required this.options,
    required this.answer,
    this.hint = '',
  });
}

/// Questions in a round, and seconds to answer each when timed.
const choiceRound = 10;
const choiceSeconds = 10;

/// The Vietnamese meanings in [text] (`ngân hàng; bờ, ven`), normalized.
Set<String> choiceMeanings(String text) => {
  for (final part in text.split(RegExp(r'[;,/]')))
    if (foldVietnamese(part.replaceAll(RegExp(r'\([^)]*\)'), '')).trim()
        case final m when m.isNotEmpty)
      m,
};

/// What a question shows for [card]: its first two meanings.
String choicePrompt(FlashWord card) => card.meaning
    .split(';')
    .map((m) => m.trim())
    .where((m) => m.isNotEmpty)
    .take(2)
    .join('; ');

/// [example] with [word] blanked out, or empty when it doesn't use it.
String choiceHint(String example, String word) {
  if (example.isEmpty || word.isEmpty) return '';
  final at = example.toLowerCase().indexOf(word.toLowerCase());
  if (at < 0) return '';
  return '${example.substring(0, at)}＿＿＿${example.substring(at + word.length)}';
}

/// Three other answers for [card] from [candidates]: never the same word,
/// never one whose meaning overlaps the card's (so only one answer is
/// right), and one word once. The first [pool] candidates (the most alike)
/// are shuffled, so a word gets different company each time.
List<DictEntry> pickDistractors(
  FlashWord card,
  Iterable<DictEntry> candidates, {
  Random? random,
  int pool = 12,
}) {
  final key = wordKey(card.word);
  final meanings = choiceMeanings(card.meaning);
  final seen = <String>{key};
  final fit = <DictEntry>[];
  for (final e in candidates) {
    if (e.senses.isEmpty || !seen.add(wordKey(e.word))) continue;
    final theirs = {for (final s in e.senses) ...choiceMeanings(s.meaning)};
    if (theirs.intersection(meanings).isNotEmpty) continue;
    fit.add(e);
  }
  final near = fit.take(pool).toList()..shuffle(random ?? Random());
  return near.take(3).toList();
}

/// A question for [card] with [others] as the wrong answers, the right one
/// at a random place.
ChoiceQuestion choiceQuestion(
  FlashWord card,
  List<DictEntry> others, {
  Random? random,
}) {
  final rnd = random ?? Random();
  final options = [
    for (final e in others)
      ChoiceOption(
        e.word,
        pronunciation: e.uk.isNotEmpty ? e.uk : e.us,
        meaning: e.senses.first.meaning,
      ),
  ];
  final answer = rnd.nextInt(options.length + 1);
  options.insert(
    answer,
    ChoiceOption(
      card.word,
      pronunciation: card.phonetic,
      meaning: choicePrompt(card),
    ),
  );
  return ChoiceQuestion(
    card: card,
    prompt: choicePrompt(card),
    options: options,
    answer: answer,
    hint: choiceHint(card.example, card.word),
  );
}

/// Points for an answer: 10 when right, up to 5 more when quick (5 within
/// 1.5 s, 3 within 3 s, 1 within 5 s), times 1.5 from the third right in a
/// row and 2 from the fifth ([streak] counts this one), less 5 for a hint.
int choicePoints({
  required bool correct,
  required int ms,
  required int streak,
  bool hinted = false,
}) {
  if (!correct) return 0;
  final speed = ms <= 1500
      ? 5
      : ms <= 3000
      ? 3
      : ms <= 5000
      ? 1
      : 0;
  final times = streak >= 5
      ? 2.0
      : streak >= 3
      ? 1.5
      : 1.0;
  return max(0, ((10 + speed) * times).round() - (hinted ? 5 : 0));
}

/// How an answer rates the word for its memory: Học lại (0) when wrong,
/// Khó (1) when right but slow or with the hint, Tốt (2) otherwise.
int choiceRating({
  required bool correct,
  required int ms,
  bool hinted = false,
}) => !correct
    ? 0
    : hinted || ms > 5000
    ? 1
    : 2;

/// Stars for a round: three from 90% right, two from 70%, one from 40%.
int choiceStars(int right, int asked) {
  if (asked == 0) return 0;
  final share = right / asked;
  return share >= .9
      ? 3
      : share >= .7
      ? 2
      : share >= .4
      ? 1
      : 0;
}
