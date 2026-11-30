import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/garden/garden.dart';
import 'package:hifive/features/garden/garden.dart';
import 'package:hifive/state/state.dart';

import '../../helpers.dart';

FocusSession _focus(
  AppState s,
  DateTime start,
  int minutes,
  FocusOutcome o, {
  int? planned,
  String title = '',
  String tag = 'english',
  bool bloomed = false,
}) => FocusSession(
  id: s.newId(),
  start: start,
  end: start.add(Duration(minutes: minutes)),
  plannedMinutes: planned ?? minutes,
  species: 'pine',
  outcome: o,
  title: title,
  tag: tag,
  bloomed: bloomed,
);

void main() {
  setUpAll(loadAppFonts);

  test('sessions in a period come newest first, by their start', () {
    final state = fresh();
    final day = DateTime(2026, 11, 1);
    final a = _focus(state, day.add(const Duration(hours: 9)), 25, .done);
    final b = _focus(state, day.add(const Duration(hours: 14)), 25, .done);
    final before = _focus(
      state,
      day.subtract(const Duration(hours: 1)),
      25,
      .done,
    );
    final list = sessionsIn(
      [a, before, b],
      day,
      day.add(const Duration(days: 1)),
    );
    expect(list, [b, a]);
  });

  testWidgets(
    'the garden opens the period sessions by day, each with how it ended',
    (tester) async {
      final state = fresh();
      final today = DateTime(2026, 11, 1);
      final done = _focus(
        state,
        today.add(const Duration(minutes: 5)),
        25,
        FocusOutcome.done,
        title: 'Đọc truyện',
        bloomed: true,
      );
      final withered = _focus(
        state,
        today.subtract(const Duration(hours: 10)),
        6,
        FocusOutcome.withered,
        planned: 30,
        tag: 'work',
      );
      state
        ..recordFocus(done)
        ..recordFocus(withered);
      await mount(tester, state, const GardenScreen());
      expect(find.text('2 phiên'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('garden-sessions')));
      await tester.pumpAndSettle();
      expect(find.byType(FocusTimelineScreen), findsOneWidget);

      final first = find.byKey(ValueKey('timeline-session-${done.id}'));
      expect(
        find.descendant(of: first, matching: find.text('Đọc truyện')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: first, matching: find.text('Đã trồng')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: first, matching: find.text('Nở hoa')),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: first,
          matching: find.text('0:05 – 0:30 · 25 phút'),
        ),
        findsOneWidget,
      );

      final second = find.byKey(ValueKey('timeline-session-${withered.id}'));
      expect(
        find.descendant(of: second, matching: find.text('Đã héo')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: second, matching: find.textContaining('6/30 phút')),
        findsOneWidget,
      );
      expect(find.text('CHỦ NHẬT, 1 THÁNG 11'), findsOneWidget);
      // Newest first, on two days.
      expect(
        tester.getTopLeft(first).dy,
        lessThan(tester.getTopLeft(second).dy),
      );
    },
  );

  testWidgets('a period without sessions says how to start one', (
    tester,
  ) async {
    final state = fresh();
    await mount(
      tester,
      state,
      FocusTimelineScreen(
        from: DateTime(2026, 11),
        to: DateTime(2026, 11, 2),
        period: '1 thg 11',
      ),
    );
    expect(find.byKey(const ValueKey('timeline-empty')), findsOneWidget);
    expect(find.text('Chưa có phiên nào'), findsOneWidget);
  });
}
