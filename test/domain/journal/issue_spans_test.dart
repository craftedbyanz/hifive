import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/journal/journal.dart';

JournalIssue _issue(String original, [String fix = 'x']) =>
    JournalIssue(kind: JournalIssueKind.grammar, original: original, fix: fix);

void main() {
  const text = 'I go to school yesterday. I go to school by bus.';

  test('a repeated mistake is found after the one before it', () {
    final spans = issueSpans(text, [_issue('I go'), _issue('I go')]);
    expect(spans.map((s) => (s.start, s.end, s.issue)), [
      (0, 4, 0),
      (26, 30, 1),
    ]);
  });

  test('mistakes listed out of order still land, sorted by place', () {
    final spans = issueSpans(text, [_issue('by bus'), _issue('yesterday')]);
    expect(spans.map((s) => s.issue), [1, 0]);
    expect(text.substring(spans.first.start, spans.first.end), 'yesterday');
  });

  test('case is ignored when the exact words are not there', () {
    final spans = issueSpans('Yesterday i go home.', [_issue('I go')]);
    expect(spans.single.start, 10);
  });

  test('a mistake no longer in the text has no span, and none overlap', () {
    final spans = issueSpans(text, [
      _issue('went'),
      _issue('school yesterday'),
      _issue('yesterday'),
      _issue(''),
    ]);
    expect(spans.map((s) => s.issue), [1]);
  });

  test('words match only whole, and a doubled space is a mistake too', () {
    const s = 'today i went with  my dog';
    final spans = issueSpans(s, [_issue('i'), _issue('  ')]);
    expect(spans.map((x) => (x.start, x.end)), [(6, 7), (17, 19)]);
  });

  test('once fixed, the fix is not taken for the mistake', () {
    expect(issueSpans('Today I went home.', [_issue('i', 'I')]), isEmpty);
  });

  test('applying a fix replaces only that place', () {
    final issue = _issue(
      'I go to school yesterday',
      'I went to school yesterday',
    );
    final span = issueSpans(text, [issue]).single;
    expect(
      applyFix(text, span, issue),
      'I went to school yesterday. I go to school by bus.',
    );
  });
}
