part of 'journal_entry_screen.dart';

/// Where each sentence of [text] is: up to and including its end mark
/// (. ! ? … and their full-width forms) or a line break, spaces left out.
List<TextRange> sentenceRanges(String text) {
  final out = <TextRange>[];
  final ends = RegExp(r'[.!?…。！？]+["”’)\]]*|\n');
  var at = 0;
  void add(int end) {
    var a = at, b = end;
    while (a < b && text[a].trim().isEmpty) {
      a++;
    }
    while (b > a && text[b - 1].trim().isEmpty) {
      b--;
    }
    if (b > a) out.add(TextRange(start: a, end: b));
  }

  for (final m in ends.allMatches(text)) {
    add(m.end);
    at = m.end;
  }
  add(text.length);
  return out;
}

/// How a mistake is drawn in the text: a wavy red underline on a faint red
/// tint.
final _mark = TextStyle(
  decoration: TextDecoration.underline,
  decorationStyle: TextDecorationStyle.wavy,
  decorationColor: Palette.wrong,
  decorationThickness: 1.6,
  backgroundColor: Palette.wrong.withValues(alpha: .07),
);

/// [text] with [spans] marked as mistakes.
List<TextSpan> _markedSpans(String text, List<IssueSpan> spans) {
  final children = <TextSpan>[];
  var at = 0;
  for (final s in spans) {
    if (s.start > at) children.add(TextSpan(text: text.substring(at, s.start)));
    children.add(TextSpan(text: text.substring(s.start, s.end), style: _mark));
    at = s.end;
  }
  if (at < text.length) children.add(TextSpan(text: text.substring(at)));
  return children;
}

/// The entry's text controller: it underlines, with a wavy red line, each
/// mistake the last review found that is still in the text, so the learner
/// sees it where it was written. While the keyboard composes a word (Telex,
/// pinyin) the plain text is drawn, so the composing underline stays right.
///
/// While AI checks the entry it draws [reading] instead: the sentences
/// already read a shade lighter, the one being read on a soft violet tint.
/// When the check comes, the marks come in one by one ([shown]).
class _MarkedController extends TextEditingController {
  _MarkedController({super.text});

  /// The last review's mistakes. Set while the screen builds; the field
  /// draws them in the same frame, so listeners aren't told.
  List<JournalIssue> issues = const [];

  /// The sentence being read (an index in [sentenceRanges]) and how far its
  /// tint has come in (0–1), while AI checks the entry; null otherwise.
  ({int sentence, double fade})? reading;

  /// How many marks show while they come in after a check; null for all.
  int? shown;

  /// Draws [reading] or [shown] again.
  void redraw() => notifyListeners();

  /// Where the mistakes are in the current text.
  List<IssueSpan> get spans => issueSpans(text, issues);

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    if (reading case final r?) {
      final children = <TextSpan>[];
      var at = 0;
      for (final (i, range) in sentenceRanges(text).indexed) {
        if (range.start > at) {
          children.add(TextSpan(text: text.substring(at, range.start)));
        }
        children.add(
          TextSpan(
            text: range.textInside(text),
            style: i < r.sentence
                ? const TextStyle(color: D.secondary)
                : i == r.sentence
                ? TextStyle(
                    backgroundColor: D.violet.withValues(alpha: .15 * r.fade),
                  )
                : null,
          ),
        );
        at = range.end;
      }
      if (at < text.length) children.add(TextSpan(text: text.substring(at)));
      return TextSpan(style: style, children: children);
    }
    final composing =
        withComposing &&
        value.isComposingRangeValid &&
        !value.composing.isCollapsed;
    var spans = composing ? const <IssueSpan>[] : this.spans;
    if (shown case final n?) {
      spans = [
        for (final s in spans)
          if (s.issue < n) s,
      ];
    }
    if (spans.isEmpty) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
    return TextSpan(style: style, children: _markedSpans(text, spans));
  }
}

/// The rewrite with every word tappable: a tap looks the word up and offers
/// to save it, with its sentence as the card's example.
class _TappableRewrite extends StatefulWidget {
  final String text;
  const _TappableRewrite({required this.text});

  @override
  State<_TappableRewrite> createState() => _TappableRewriteState();
}

class _TappableRewriteState extends State<_TappableRewrite> {
  final _taps = <TapGestureRecognizer>[];

  /// The word being looked up, shaded while its sheet is open.
  (int, int)? _open;

  @override
  void dispose() {
    for (final r in _taps) {
      r.dispose();
    }
    super.dispose();
  }

  Future<void> _lookUp(int start, int end) async {
    final text = widget.text;
    final word = phraseIn(text, start, end);
    if (word.isEmpty) return;
    setState(() => _open = (start, end));
    final added = <String, (Deck, FlashWord)>{};
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => ScanLookupPanel(
        query: word,
        sentence: sentenceAround(text, start, end),
        deck: null,
        added: added,
        onClose: () => Navigator.of(ctx).pop(),
        // The learner's own writing needs no translating.
        translatable: false,
      ),
    );
    if (mounted) setState(() => _open = null);
  }

  @override
  Widget build(BuildContext context) {
    for (final r in _taps) {
      r.dispose();
    }
    _taps.clear();
    final text = widget.text;
    final children = <InlineSpan>[];
    var at = 0;
    for (final (start, end) in wordSpans(text)) {
      if (start > at) children.add(TextSpan(text: text.substring(at, start)));
      final tap = TapGestureRecognizer()..onTap = () => _lookUp(start, end);
      _taps.add(tap);
      children.add(
        TextSpan(
          text: text.substring(start, end),
          recognizer: tap,
          style: _open == (start, end)
              ? TextStyle(backgroundColor: D.blue.withValues(alpha: .16))
              : null,
        ),
      );
      at = end;
    }
    if (at < text.length) children.add(TextSpan(text: text.substring(at)));
    return Text.rich(
      TextSpan(children: children),
      key: const ValueKey('journal-rewrite-text'),
      style: D.system(15.5, height: 1.45),
    );
  }
}
