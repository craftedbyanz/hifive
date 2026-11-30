import 'entry.dart';

/// Where one mistake sits in the text: [start] to [end], and the index of
/// its [JournalIssue] in the review.
typedef IssueSpan = ({int start, int end, int issue});

final _letter = RegExp(r"[\p{L}\p{N}']", unicode: true);

/// Where each of [issues] is in [text], in order and never overlapping, for
/// underlining. The model lists mistakes in reading order, so each is looked
/// for after the one before, then anywhere, then ignoring case; words match
/// only whole (*i* is not the *i* in *with*). A mistake no longer in the
/// text (fixed, or edited away) has no span.
List<IssueSpan> issueSpans(String text, List<JournalIssue> issues) {
  final spans = <IssueSpan>[];
  bool letter(int i) => i >= 0 && i < text.length && _letter.hasMatch(text[i]);
  bool fits(int start, int end) =>
      spans.every((s) => end <= s.start || start >= s.end) &&
      !(letter(start) && letter(start - 1)) &&
      !(letter(end - 1) && letter(end));
  final lower = text.toLowerCase();
  var cursor = 0;
  for (final (i, issue) in issues.indexed) {
    // Spaces count when they are the mistake (a doubled space); otherwise
    // the words are what is looked for.
    final original = issue.original.trim().isEmpty
        ? issue.original
        : issue.original.trim();
    if (original.isEmpty) continue;
    // Ignoring case, the fix itself (*I* for *i*) must not read as the
    // mistake.
    final fix = issue.fix.trim();
    bool isFix(int at) =>
        fix.isNotEmpty && text.substring(at, at + original.length) == fix;
    int? found;
    for (final (haystack, needle, from) in [
      (text, original, cursor),
      (text, original, 0),
      (lower, original.toLowerCase(), 0),
    ]) {
      var at = haystack.indexOf(needle, from);
      while (at != -1 && (!fits(at, at + needle.length) || isFix(at))) {
        at = haystack.indexOf(needle, at + 1);
      }
      if (at != -1) {
        found = at;
        break;
      }
    }
    if (found == null) continue;
    final end = found + original.length;
    spans.add((start: found, end: end, issue: i));
    cursor = end;
  }
  return spans..sort((a, b) => a.start.compareTo(b.start));
}

/// [text] with the mistake at [span] replaced by its fix.
String applyFix(String text, IssueSpan span, JournalIssue issue) =>
    text.replaceRange(span.start, span.end, issue.fix);
