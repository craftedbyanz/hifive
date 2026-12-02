import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/journal/journal.dart';
import 'package:hifive/features/journal/journal.dart';
import 'package:hifive/state/state.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('the Home menu opens the journal', (tester) async {
    final s = fresh(auth: signedIn());
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(HifiveApp(state: s, animateAmbient: false));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    // The menu's item, over the study buddy's journal chip.
    await tester.tap(find.text('Nhật ký').last);
    await tester.pumpAndSettle();
    expect(find.byType(JournalScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('writing today, checking it and reading the feedback', (
    tester,
  ) async {
    final state = fresh();
    await mount(tester, state, const JournalScreen());
    expect(
      find.text('Chưa có bài nào. Viết vài câu về hôm nay nhé!'),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('journal-today')));
    await tester.pumpAndSettle();
    expect(find.byType(JournalEntryScreen), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('journal-text')),
      'today i went to the  park with my dog.',
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.text('9 từ'), findsOneWidget);
    expect(state.journalFor()!.text, 'today i went to the  park with my dog.');

    await tester.tap(find.byKey(const ValueKey('journal-review')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('journal-result')), findsOneWidget);
    // The feedback scrolled into view; the button above it says check again.
    await tester.scrollUntilVisible(
      find.text('Chấm lại'),
      -200,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('journal-entry')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Chấm lại'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('journal-issue-0')),
      200,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('journal-entry')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Đại từ "I" luôn viết hoa.'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('journal-rewrite')),
      200,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('journal-entry')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('today I went to the park with my dog.'), findsOneWidget);

    // Edited after the check: the feedback says it is of the old text.
    await tester.enterText(
      find.byKey(const ValueKey('journal-text')),
      'Today I went to the park with my dog.',
    );
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byKey(const ValueKey('journal-edited')), findsOneWidget);

    // Back on the list, today's card shows the score.
    await tester.tap(find.byTooltip('Quay lại'));
    await tester.pumpAndSettle();
    expect(find.text('1 ngày liên tiếp'), findsOneWidget);
    expect(find.text('${state.journalFor()!.review!.overall}'), findsOneWidget);
  });

  testWidgets('while AI reads, the entry is read sentence by sentence', (
    tester,
  ) async {
    final state = fresh(
      journalReviewer: MockJournalReviewer(latency: const Duration(seconds: 4)),
    );
    await mount(tester, state, const JournalEntryScreen(day: '2026-11-01'));
    await tester.enterText(
      find.byKey(const ValueKey('journal-text')),
      'today i went to the park with my dog. We played a lot.',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('journal-review')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('journal-reviewing')), findsOneWidget);
    expect(find.text('Đang đọc bài của bạn…'), findsWidgets);
    List<TextSpan> spans() =>
        (tester
                    .state<EditableTextState>(find.byType(EditableText))
                    .buildTextSpan()
                    .children ??
                const [])
            .cast<TextSpan>();
    // The first sentence is being read, on a tint.
    expect(spans().first.style?.backgroundColor, isNotNull);
    await tester.pump(const Duration(milliseconds: 900));
    // Then the second; the first is read and lighter.
    expect(spans().first.style?.backgroundColor, isNull);
    expect(spans().first.style?.color, isNotNull);
    expect(spans().last.style?.backgroundColor, isNotNull);
    await tester.pump(const Duration(milliseconds: 1300));
    expect(find.text('Đang soát chính tả…'), findsWidgets);
    // Nothing can be typed while it is checked.
    expect(
      tester
          .widget<TextField>(find.byKey(const ValueKey('journal-text')))
          .readOnly,
      isTrue,
    );
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('journal-reviewing')), findsNothing);
    expect(find.byKey(const ValueKey('journal-result')), findsOneWidget);
    // The score has counted up to the review's.
    final score = tester.widget<Text>(
      find.byKey(const ValueKey('journal-score')),
    );
    expect(score.data, '${state.journalFor('2026-11-01')!.review!.overall}');
  });

  testWidgets('tic-tac-toe fills a long check and stays until Tiếp tục', (
    tester,
  ) async {
    final state = fresh(
      journalReviewer: MockJournalReviewer(latency: const Duration(seconds: 6)),
    );
    await mount(tester, state, const JournalEntryScreen(day: '2026-11-01'));
    await tester.enterText(
      find.byKey(const ValueKey('journal-text')),
      'today i went to the park with my dog. We played a lot.',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('journal-review')));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(find.byKey(const ValueKey('play-while-waiting')));
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(find.byKey(const ValueKey('waiting-game')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tic-cell-4')));
    await tester.pump(const Duration(milliseconds: 700));

    // The check ends mid-game: the game says so and stays open.
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('waiting-game')), findsOneWidget);
    expect(find.text('Đã chấm xong bài viết!'), findsOneWidget);
    expect(find.byKey(const ValueKey('tic-mark-4')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('tic-continue')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('waiting-game')), findsNothing);
    expect(find.byKey(const ValueKey('journal-result')), findsOneWidget);
  });

  testWidgets('too short to check says so, and nothing is asked', (
    tester,
  ) async {
    final state = fresh();
    await mount(tester, state, const JournalEntryScreen(day: '2026-11-01'));
    await tester.enterText(find.byKey(const ValueKey('journal-text')), 'Hi.');
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('journal-review')));
    await tester.pump();
    expect(find.text('Viết ít nhất 20 ký tự để được chấm.'), findsOneWidget);
    expect(state.journalFor()?.review, isNull);
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  testWidgets(
    'mistakes are underlined in the entry and fixed in place from their card',
    (tester) async {
      final state = fresh();
      await mount(tester, state, const JournalEntryScreen(day: '2026-11-01'));
      await tester.enterText(
        find.byKey(const ValueKey('journal-text')),
        'today i went to the  park with my dog.',
      );
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('journal-review')));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('journal-marked')),
        -200,
        scrollable: find
            .descendant(
              of: find.byKey(const ValueKey('journal-entry')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.text('Đã gạch chân 2 chỗ cần sửa'), findsOneWidget);

      // The field draws the two mistakes with a wavy underline.
      final field = tester.widget<EditableText>(find.byType(EditableText));
      final drawn = field.controller.buildTextSpan(
        context: tester.element(find.byType(EditableText)),
        withComposing: false,
      );
      final marked = <String>[];
      drawn.visitChildren((span) {
        if (span is TextSpan &&
            span.style?.decorationStyle == TextDecorationStyle.wavy) {
          marked.add(span.text!);
        }
        return true;
      });
      expect(marked, ['i', '  ']);

      final apply = find.byKey(const ValueKey('journal-apply-0'));
      await tester.scrollUntilVisible(
        apply,
        200,
        scrollable: find
            .descendant(
              of: find.byKey(const ValueKey('journal-entry')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.tap(apply);
      await tester.pump(const Duration(milliseconds: 600));
      expect(
        state.journalFor('2026-11-01')!.text,
        'today I went to the  park with my dog.',
      );
      expect(find.byKey(const ValueKey('journal-apply-0')), findsNothing);
      expect(find.byKey(const ValueKey('journal-fixed-0')), findsOneWidget);
      await tester.scrollUntilVisible(
        find.byKey(const ValueKey('journal-marked')),
        -200,
        scrollable: find
            .descendant(
              of: find.byKey(const ValueKey('journal-entry')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      expect(find.text('Đã gạch chân 1 chỗ cần sửa'), findsOneWidget);
    },
  );

  testWidgets('a word of the rewrite opens its lookup with its sentence', (
    tester,
  ) async {
    final state = fresh();
    await mount(tester, state, const JournalEntryScreen(day: '2026-11-01'));
    await tester.enterText(
      find.byKey(const ValueKey('journal-text')),
      'today i went to the park. My dog was happy.',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('journal-review')));
    await tester.pumpAndSettle();
    final rewrite = find.byKey(const ValueKey('journal-rewrite-text'));
    await tester.scrollUntilVisible(
      rewrite,
      200,
      scrollable: find
          .descendant(
            of: find.byKey(const ValueKey('journal-entry')),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(
      find.text('Chạm vào một từ để tra nghĩa và lưu vào bộ thẻ.'),
      findsOneWidget,
    );
    // Tap "happy" in the rewrite.
    final rich = tester.widget<Text>(rewrite).textSpan!;
    TapGestureRecognizer? tap;
    rich.visitChildren((span) {
      if (span is TextSpan && span.text == 'happy') {
        tap = span.recognizer as TapGestureRecognizer?;
      }
      return true;
    });
    tap!.onTap!();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('scan-panel')), findsOneWidget);
    expect(find.text('happy'), findsWidgets);
    expect(find.text('“My dog was happy.”'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('scan-panel-close')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('scan-panel')), findsNothing);
  });

  JournalReview check(int score, {String original = 'go'}) => JournalReview(
    grammar: score,
    spelling: score,
    naturalness: score,
    at: DateTime(2026, 10, 20, 21, 5),
    issues: [
      JournalIssue(
        kind: JournalIssueKind.grammar,
        original: original,
        fix: 'went',
        note: 'Quá khứ.',
      ),
    ],
    summary: 'Cố lên!',
  );

  JournalEntry day(String d, String text, {List<int> scores = const []}) {
    var e = JournalEntry(
      language: 'en',
      day: d,
      text: text,
      updatedAt: DateTime(2026, 10, 20),
    );
    for (final s in scores) {
      e = e.reviewed(check(s), text);
    }
    return e;
  }

  /// A learner who wrote three days in October, checking one twice.
  AppState journaled() => fresh()
    ..journal = {
      for (final e in [
        day('2026-10-20', 'Yesterday I go to school.', scores: [60, 90]),
        day('2026-10-25', 'I go to the zoo with my sister.', scores: [80]),
        day('2026-10-28', 'A quiet day at home.'),
      ])
        e.id: e,
    };

  Finder scrollable() => find
      .descendant(
        of: find.byKey(const ValueKey('journal-list')),
        matching: find.byType(Scrollable),
      )
      .first;

  testWidgets('the calendar dots the days written and opens one to read', (
    tester,
  ) async {
    final state = journaled();
    await mount(
      tester,
      state,
      const JournalScreen(),
      size: const Size(393, 1400),
    );
    // November has nothing yet; October has the three days.
    expect(find.byKey(const ValueKey('journal-month-empty')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('journal-cal-2026-11-01')),
      findsOneWidget,
    );
    await tester.tap(find.byKey(const ValueKey('journal-month-back')));
    await tester.pumpAndSettle();
    for (final d in ['2026-10-20', '2026-10-25', '2026-10-28']) {
      expect(find.byKey(ValueKey('journal-dot-$d')), findsOneWidget);
      expect(find.byKey(ValueKey('journal-day-$d')), findsOneWidget);
    }
    // The first month written has nothing before it.
    await tester.tap(find.byKey(const ValueKey('journal-month-back')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('journal-cal-2026-10-20')),
      findsOneWidget,
    );
    // A day not written doesn't open.
    await tester.tap(find.byKey(const ValueKey('journal-cal-2026-10-21')));
    await tester.pumpAndSettle();
    expect(find.byType(JournalEntryScreen), findsNothing);

    await tester.tap(find.byKey(const ValueKey('journal-cal-2026-10-20')));
    await tester.pumpAndSettle();
    expect(find.byType(JournalEntryScreen), findsOneWidget);
    // An earlier day opens to read: nothing to type, no check button.
    final field = tester.widget<TextField>(
      find.byKey(const ValueKey('journal-text')),
    );
    expect(field.readOnly, isTrue);
    expect(find.byKey(const ValueKey('journal-review')), findsNothing);
    expect(find.byKey(const ValueKey('journal-edit')), findsOneWidget);
    expect(find.text('90'), findsWidgets);
  });

  testWidgets('every check of a day can be read again', (tester) async {
    final state = journaled();
    await mount(
      tester,
      state,
      const JournalEntryScreen(day: '2026-10-20'),
      size: const Size(393, 2400),
    );
    expect(find.byKey(const ValueKey('journal-attempts')), findsOneWidget);
    expect(find.text('Lần 2 · Mới nhất'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('journal-attempt-0')));
    await tester.pumpAndSettle();
    final sheet = find.byKey(const ValueKey('journal-attempt-sheet'));
    expect(sheet, findsOneWidget);
    expect(find.descendant(of: sheet, matching: find.text('60')), findsWidgets);
    // Reading an old check offers no fix to put in the text.
    expect(find.byKey(const ValueKey('journal-apply-0')), findsNothing);
    // The latest check is the one on the page; it doesn't open.
    await tester.tapAt(const Offset(200, 20));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('journal-attempt-1')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('journal-attempt-sheet')), findsNothing);
  });

  testWidgets('the pencil turns an earlier day back to writing', (
    tester,
  ) async {
    final state = journaled();
    await mount(tester, state, const JournalEntryScreen(day: '2026-10-25'));
    await tester.tap(find.byKey(const ValueKey('journal-edit')));
    await tester.pumpAndSettle();
    final field = tester.widget<TextField>(
      find.byKey(const ValueKey('journal-text')),
    );
    expect(field.readOnly, isFalse);
    expect(find.text('Chấm lại'), findsOneWidget);
    expect(find.byKey(const ValueKey('journal-edit')), findsNothing);
  });

  testWidgets('progress shows the average of each day\'s first check', (
    tester,
  ) async {
    final empty = fresh();
    await mount(
      tester,
      empty,
      const JournalScreen(),
      size: const Size(393, 1600),
    );
    expect(
      find.byKey(const ValueKey('journal-progress-empty')),
      findsOneWidget,
    );

    final state = journaled();
    await mount(
      tester,
      state,
      const JournalScreen(),
      size: const Size(393, 1600),
    );
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('journal-average')),
      200,
      scrollable: scrollable(),
    );
    // 60 (the first of two checks on the 20th) and 80.
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('journal-average'))).data,
      '70',
    );
    expect(find.byKey(const ValueKey('journal-chart')), findsOneWidget);
    expect(find.text('3 ngày đã viết'), findsOneWidget);
  });

  testWidgets('a check\'s marks come into the text one by one', (tester) async {
    final state = fresh(
      journalReviewer: MockJournalReviewer(latency: Duration.zero),
    );
    await mount(
      tester,
      state,
      const JournalEntryScreen(day: '2026-11-01'),
      size: const Size(393, 2400),
    );
    await tester.enterText(
      find.byKey(const ValueKey('journal-text')),
      'today i went to the  park with my dog.',
    );
    await tester.pump();
    int marks() =>
        (tester
                    .state<EditableTextState>(find.byType(EditableText))
                    .buildTextSpan()
                    .children ??
                const [])
            .where(
              (c) =>
                  (c as TextSpan).style?.decorationStyle ==
                  TextDecorationStyle.wavy,
            )
            .length;
    await tester.tap(find.byKey(const ValueKey('journal-review')));
    await tester.pump();
    await tester.pump();
    expect(marks(), 0);
    await tester.pump(const Duration(milliseconds: 170));
    expect(marks(), 1);
    await tester.pump(const Duration(milliseconds: 170));
    expect(marks(), 2);
    await tester.pumpAndSettle();
    expect(marks(), 2);
  });
}
