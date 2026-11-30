import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/features/journal/journal.dart';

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
    await tester.tap(find.text('Nhật ký'));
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

  testWidgets('while AI reads, the entry is swept and the steps go by', (
    tester,
  ) async {
    final state = fresh(
      journalReviewer: MockJournalReviewer(latency: const Duration(seconds: 3)),
    );
    await mount(tester, state, const JournalEntryScreen(day: '2026-11-01'));
    await tester.enterText(
      find.byKey(const ValueKey('journal-text')),
      'today i went to the park with my dog.',
    );
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('journal-review')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const ValueKey('journal-reviewing')), findsOneWidget);
    expect(find.text('Đang soát chính tả…'), findsWidgets);
    await tester.pump(const Duration(milliseconds: 1200));
    expect(find.text('Đang kiểm tra ngữ pháp…'), findsWidgets);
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
}
