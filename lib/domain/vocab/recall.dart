/// The recall review (docs/learning-methods-plan.md): the meaning is shown
/// and the learner types the word, the other way round from the flip card.
/// It feeds the same memory as every other review (`skill: recall`).
library;

import '../models/deck.dart';

/// [text] folded for comparing a typed answer: lower case, curly quotes
/// straightened, spaces collapsed, edge punctuation dropped.
String recallFold(String text) => text
    .toLowerCase()
    .replaceAll(RegExp('[’‘`]'), "'")
    .replaceAll(RegExp(r'\s+'), ' ')
    .replaceAll(RegExp(r'''^[\s.,!?;:"']+|[\s.,!?;:"']+$'''), '');

/// Whether [typed] is [word]. A verb may be typed with or without "to".
bool recallMatches(String typed, String word) {
  final a = recallFold(typed), b = recallFold(word);
  if (a.isEmpty) return false;
  String bare(String s) => s.startsWith('to ') ? s.substring(3) : s;
  return a == b || bare(a) == bare(b);
}

/// The meanings shown for [card]: its first two.
String recallPrompt(FlashWord card) => card.meaning
    .split(';')
    .map((m) => m.trim())
    .where((m) => m.isNotEmpty)
    .take(2)
    .join('; ');

/// [card]'s example with its word blanked out, or empty when the example
/// doesn't use the word as written.
String recallClue(FlashWord card) {
  final example = card.example, word = card.word.trim();
  if (example.isEmpty || word.isEmpty) return '';
  final at = example.toLowerCase().indexOf(word.toLowerCase());
  if (at < 0) return '';
  return '${example.substring(0, at)}＿＿＿${example.substring(at + word.length)}';
}

/// [word] with its first [shown] letters and the rest as underscores,
/// spaces and hyphens kept: "bo__ a ____".
String recallHint(String word, int shown) {
  var letters = 0;
  final out = StringBuffer();
  for (final ch in word.split('')) {
    if (ch == ' ' || ch == '-' || ch == "'") {
      out.write(ch);
    } else {
      out.write(letters < shown ? ch : '_');
      letters++;
    }
  }
  return out.toString();
}

/// Letters in [word] a hint can show: all but the last.
int recallHintsMax(String word) =>
    (word.replaceAll(RegExp(r"[\s'\-]"), '').length - 1).clamp(0, 99);

/// The rating a recall answer gives: Học lại when wrong or given up, Khó
/// with a hint, Tốt otherwise. Typing takes time, so time doesn't lower it.
int recallRating({required bool correct, int hints = 0}) =>
    !correct ? 0 : (hints > 0 ? 1 : 2);
