part of 'journal_entry_screen.dart';

/// The entry's text controller: it underlines, with a wavy red line, each
/// mistake the last review found that is still in the text, so the learner
/// sees it where it was written. While the keyboard composes a word (Telex,
/// pinyin) the plain text is drawn, so the composing underline stays right.
class _MarkedController extends TextEditingController {
  _MarkedController({super.text});

  /// The last review's mistakes. Set while the screen builds; the field
  /// draws them in the same frame, so listeners aren't told.
  List<JournalIssue> issues = const [];

  /// Where the mistakes are in the current text.
  List<IssueSpan> get spans => issueSpans(text, issues);

  static final _mark = TextStyle(
    decoration: TextDecoration.underline,
    decorationStyle: TextDecorationStyle.wavy,
    decorationColor: Palette.wrong,
    decorationThickness: 1.6,
    backgroundColor: Palette.wrong.withValues(alpha: .07),
  );

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final composing =
        withComposing &&
        value.isComposingRangeValid &&
        !value.composing.isCollapsed;
    final spans = composing ? const <IssueSpan>[] : this.spans;
    if (spans.isEmpty) {
      return super.buildTextSpan(
        context: context,
        style: style,
        withComposing: withComposing,
      );
    }
    final children = <TextSpan>[];
    var at = 0;
    for (final s in spans) {
      if (s.start > at) {
        children.add(TextSpan(text: text.substring(at, s.start)));
      }
      children.add(
        TextSpan(text: text.substring(s.start, s.end), style: _mark),
      );
      at = s.end;
    }
    if (at < text.length) children.add(TextSpan(text: text.substring(at)));
    return TextSpan(style: style, children: children);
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
