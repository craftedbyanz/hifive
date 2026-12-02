/// "Nghe – Chép" (docs/dictation-plan.md): a sentence is heard, typed,
/// checked word by word against what was said, then read aloud. This file
/// holds the checking: words, their comparison and the hint.
library;

import 'dart:math';

/// The `listen` record "video" id dictation time is kept under.
const dictationVideo = 'dictation';

/// One sentence of a lesson: the text said, its Vietnamese meaning, and the
/// dictionary word it is an example of. A recorded lesson's sentence has
/// its [start] and [end] in the lesson's audio, in milliseconds; the
/// device's voice says the others.
class DictationSentence {
  final String text, meaning, word;
  final int? start, end;
  const DictationSentence(
    this.text, {
    this.meaning = '',
    this.word = '',
    this.start,
    this.end,
  });

  bool get recorded => start != null && end != null;
}

/// How a word of the sentence came out in what was typed.
enum DictationMark {
  /// Typed as said.
  right,

  /// Something else typed in its place ([DictationWord.typed]).
  wrong,

  /// Not typed at all.
  missing,
}

/// A word of the sentence (as written there, punctuation kept), how it was
/// typed, and its [mark].
class DictationWord {
  final String said, typed;
  final DictationMark mark;
  const DictationWord(this.said, this.mark, [this.typed = '']);
}

/// The outcome of a check: the sentence word by word, and words typed
/// that the sentence doesn't have.
class DictationCheck {
  final List<DictationWord> words;
  final List<String> extra;
  const DictationCheck(this.words, this.extra);

  int get right => words.where((w) => w.mark == DictationMark.right).length;

  /// Share of the sentence's words typed right, extra words counting
  /// against it, 0–100.
  int get accuracy =>
      words.isEmpty ? 0 : (100 * right / (words.length + extra.length)).round();

  bool get perfect => right == words.length && extra.isEmpty;
}

final _wordPattern = RegExp(
  r"[\p{L}\p{N}]+(?:['’\-][\p{L}\p{N}]+)*",
  unicode: true,
);

/// The words of [text] as written, with where each is.
List<RegExpMatch> dictationWords(String text) =>
    _wordPattern.allMatches(text).toList();

/// [word] as compared: lower case, curly apostrophes plain.
String _norm(String word) => word.toLowerCase().replaceAll('’', "'");

/// [typed] checked against [said]: words compared without case or
/// punctuation, in order, by their longest common run (so one missed word
/// doesn't shift the rest); a word typed where the sentence has another is
/// [DictationMark.wrong]. For Korean, spacing isn't marked: when the two
/// match with their spaces taken out, every word is right.
DictationCheck checkDictation(String said, String typed) {
  final s = [for (final m in dictationWords(said)) m.group(0)!];
  final t = [for (final m in dictationWords(typed)) m.group(0)!];
  String joined(List<String> w) => w.map(_norm).join();
  if (s.isNotEmpty && joined(s) == joined(t)) {
    return DictationCheck([
      for (final w in s) DictationWord(w, DictationMark.right, w),
    ], const []);
  }
  final a = s.map(_norm).toList(), b = t.map(_norm).toList();
  // Longest common subsequence table.
  final lcs = List.generate(a.length + 1, (_) => List.filled(b.length + 1, 0));
  for (var i = a.length - 1; i >= 0; i--) {
    for (var j = b.length - 1; j >= 0; j--) {
      lcs[i][j] = a[i] == b[j]
          ? lcs[i + 1][j + 1] + 1
          : max(lcs[i + 1][j], lcs[i][j + 1]);
    }
  }
  final words = <DictationWord>[];
  final extra = <String>[];
  // Typed words left unmatched between two matches, waiting to stand in
  // for sentence words missed there.
  var pending = <String>[];
  var i = 0, j = 0;
  void flushMissing(int until) {
    while (i < until) {
      words.add(
        pending.isEmpty
            ? DictationWord(s[i], DictationMark.missing)
            : DictationWord(s[i], DictationMark.wrong, pending.removeAt(0)),
      );
      i++;
    }
  }

  while (i < a.length && j < b.length) {
    if (a[i] == b[j]) {
      extra.addAll(pending);
      pending = [];
      words.add(DictationWord(s[i], DictationMark.right, t[j]));
      i++;
      j++;
    } else if (lcs[i + 1][j] > lcs[i][j + 1]) {
      // The sentence word has no match here: missed, or typed as pending.
      // On a tie the typed word waits first, so it can stand for this one
      // (*rom* for *room*).
      words.add(
        pending.isEmpty
            ? DictationWord(s[i], DictationMark.missing)
            : DictationWord(s[i], DictationMark.wrong, pending.removeAt(0)),
      );
      i++;
    } else {
      pending.add(t[j]);
      j++;
    }
  }
  pending.addAll(t.sublist(j));
  flushMissing(a.length);
  extra.addAll(pending);
  return DictationCheck(words, extra);
}

/// The hint for what was [typed] so far: the first word of [said] not yet
/// typed right, as its first letter and a line for each other letter
/// (`b___`), or null when every word is there.
String? dictationHint(String said, String typed) {
  final check = checkDictation(said, typed);
  for (final w in check.words) {
    if (w.mark != DictationMark.right) {
      final letters = w.said.runes.toList();
      return String.fromCharCode(letters.first) + '_' * (letters.length - 1);
    }
  }
  return null;
}

/// Seconds a sentence takes to say at normal speed, about: for the wave
/// while it plays.
double dictationSeconds(String text, {double rate = 1}) =>
    (dictationWords(text).length * .38 + .6) / rate;
