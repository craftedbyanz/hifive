import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/features/home/home.dart';
import 'package:hifive/features/journal/journal.dart';
import 'package:hifive/features/listening/listening.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  Future<void> show(WidgetTester tester, DateTime at) async {
    final state = fresh(includeExamples: true, now: () => at);
    await mount(
      tester,
      state,
      const HomeScreen(animateAmbient: false),
      size: const Size(393, 1400),
    );
    await tester.pumpAndSettle();
    // Home asks; the AI looks at the day, then the buddy speaks.
    await tester.tap(find.byKey(const ValueKey('home-ask-ai')));
    await tester.pump();
    await tester.pump(CoachSheet.scanTime);
    await tester.pumpAndSettle();
  }

  String said(WidgetTester tester) =>
      tester.widget<Text>(find.byKey(const ValueKey('home-buddy-text'))).data!;

  testWidgets('in the morning the buddy suggests words, then the rest of '
      'the day one by one', (tester) async {
    await show(tester, DateTime(2026, 11, 1, 9));
    expect(find.byKey(const ValueKey('coach-sheet')), findsOneWidget);
    expect(find.byKey(const ValueKey('home-buddy')), findsOneWidget);
    // What the AI found: nothing studied yet today.
    expect(find.text('Hôm nay bạn chưa luyện nghe'), findsOneWidget);
    expect(find.text('Nhật ký hôm nay chưa viết'), findsOneWidget);
    // Its words have typed out in full.
    // Nothing is due yet, so new words.
    expect(said(tester), startsWith('Hôm nay mình học từ mới'));
    expect(find.text('Học từ mới'), findsOneWidget);
    // Nothing done yet today.
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('home-buddy')),
        matching: find.byIcon(CupertinoIcons.checkmark_circle_fill),
      ),
      findsNothing,
    );

    await tester.tap(find.byKey(const ValueKey('home-buddy-later')));
    await tester.pumpAndSettle();
    expect(said(tester), contains('luyện nghe'));
    await tester.tap(find.byKey(const ValueKey('home-buddy-action')));
    await tester.pumpAndSettle();
    expect(find.byType(ListeningScreen), findsOneWidget);
  });

  testWidgets('in the evening it asks for today\'s journal first', (
    tester,
  ) async {
    await show(tester, DateTime(2026, 11, 1, 19, 30));
    expect(said(tester), startsWith('Một ngày sắp qua rồi'));
    await tester.tap(find.byKey(const ValueKey('home-buddy-action')));
    await tester.pumpAndSettle();
    expect(find.byType(JournalEntryScreen), findsOneWidget);
  });

  testWidgets('a task opens from its chip', (tester) async {
    await show(tester, DateTime(2026, 11, 1, 9));
    await tester.tap(find.byKey(const ValueKey('home-buddy-task-journal')));
    await tester.pumpAndSettle();
    expect(find.byType(JournalEntryScreen), findsOneWidget);
  });

  testWidgets('Home keeps its question and opens the AI from its link', (
    tester,
  ) async {
    final state = fresh(now: () => DateTime(2026, 11, 1, 9));
    await mount(tester, state, const HomeScreen(animateAmbient: false));
    await tester.pumpAndSettle();
    expect(find.text('Bạn chưa biết học gì hôm nay?'), findsOneWidget);
    expect(find.byKey(const ValueKey('home-buddy')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('home-ask-ai')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    // Still looking: the buddy hasn't spoken yet.
    expect(find.byKey(const ValueKey('coach-finding-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('home-buddy')), findsNothing);
    await tester.pump(CoachSheet.scanTime);
    await tester.pumpAndSettle();
    expect(find.text('Đây là gợi ý cho bạn'), findsOneWidget);
    expect(find.byKey(const ValueKey('home-buddy')), findsOneWidget);
  });
}
