import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/community/community.dart';
import 'package:hifive/features/leaderboard/leaderboard.dart';

import '../../helpers.dart';

const _me = 'token-u-test';

// fresh() runs on Sunday 1 November 2026: the week from Monday 26 October.
const _week = '2026-10-26';
const _month = '2026-11';

MemoryLeaderboardRepository _boards() {
  final r = MemoryLeaderboardRepository()
    ..names.addAll({'a': 'Lan', 'b': 'Minh', 'c': 'Hà', 'd': 'Tú', _me: 'An'})
    ..joined.addAll(['a', 'b', 'c', 'd']);
  void put(String who, int study, int focus, [String period = _week]) {
    (r.totals[who] ??= {})
      ..[(LeaderBoard.study, period)] = study
      ..[(LeaderBoard.focus, period)] = focus;
  }

  put('a', 5400, 50);
  put('b', 7200, 25);
  put('c', 600, 100);
  put('d', 300, 0);
  put(_me, 1800, 75);
  put('a', 9000, 300, _month);
  return r;
}

void main() {
  setUpAll(loadAppFonts);

  test('periods are keyed by their Monday or their month', () {
    final sunday = DateTime(2026, 11, 1, 23);
    expect(leaderPeriodKey(LeaderPeriod.week, sunday), _week);
    expect(leaderPeriodKey(LeaderPeriod.month, sunday), _month);
    expect(leaderPeriodKey(LeaderPeriod.week, DateTime(2026, 10, 26)), _week);
  });

  testWidgets('signed out, it asks to sign in and shows only my time', (
    tester,
  ) async {
    await mount(
      tester,
      fresh(leaderboards: _boards()),
      const LeaderboardScreen(),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('leader-sign-in')), findsOneWidget);
    expect(find.byKey(const ValueKey('leader-me')), findsOneWidget);
  });

  testWidgets('the podium, the rest, and joining puts me on the board', (
    tester,
  ) async {
    final boards = _boards();
    final state = fresh(auth: signedIn(), leaderboards: boards);
    await mount(
      tester,
      state,
      const LeaderboardScreen(),
      size: const Size(393, 1400),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('leader-podium')), findsOneWidget);
    // Minh 2 h, Lan 1 h 30, Hà 10 min on the podium; Tú after it.
    expect(find.byKey(const ValueKey('leader-place-1-1')), findsOneWidget);
    expect(find.text('Minh'), findsOneWidget);
    expect(find.text('2g 0p'), findsOneWidget);
    expect(find.text('1g 30p'), findsOneWidget);
    expect(find.byKey(const ValueKey('leader-row-4-Tú')), findsOneWidget);
    expect(find.text('5 phút'), findsOneWidget);
    // Not joined: my time without a rank, and the card to join.
    expect(find.byKey(const ValueKey('leader-me')), findsOneWidget);
    expect(find.text('Chưa có hạng'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('leader-join')));
    await tester.pumpAndSettle();
    expect(state.leaderboardJoined, isTrue);
    expect(boards.joined, contains(_me));
    expect(find.byKey(const ValueKey('leader-join-card')), findsNothing);
    // 30 minutes puts me third, on the podium; Hà moves down a row.
    expect(find.text('An (Bạn)'), findsOneWidget);
    expect(find.byKey(const ValueKey('leader-place-3-3')), findsOneWidget);
    expect(find.byKey(const ValueKey('leader-row-4-Hà')), findsOneWidget);
    expect(find.byKey(const ValueKey('leader-me')), findsNothing);

    // Focus this week: Hà first.
    await tester.tap(find.byKey(const ValueKey('leader-board-focus')));
    await tester.pumpAndSettle();
    expect(find.text('1g 40p'), findsOneWidget);
    expect(find.byKey(const ValueKey('leader-place-1-1')), findsOneWidget);

    // This month only Lan has time.
    await tester.tap(find.byKey(const ValueKey('leader-period-month')));
    await tester.pumpAndSettle();
    expect(find.text('Lan'), findsOneWidget);
    expect(find.text('5g 0p'), findsOneWidget);
    expect(find.text('Minh'), findsNothing);

    await tester.tap(find.byKey(const ValueKey('leader-leave')));
    await tester.pumpAndSettle();
    expect(state.leaderboardJoined, isFalse);
    expect(boards.joined, isNot(contains(_me)));
  });

  testWidgets("a circle's board ranks its members", (tester) async {
    final boards = _boards()..members['c1'] = ['a', _me];
    await mount(
      tester,
      fresh(auth: signedIn(), leaderboards: boards),
      const LeaderboardScreen(circleId: 'c1', circleName: 'Nhóm IELTS'),
    );
    await tester.pumpAndSettle();
    expect(find.text('Nhóm IELTS'), findsOneWidget);
    expect(find.text('Lan'), findsOneWidget);
    expect(find.text('An (Bạn)'), findsOneWidget);
    expect(find.text('Minh'), findsNothing);
    expect(find.byKey(const ValueKey('leader-join-card')), findsNothing);
  });

  testWidgets('an empty board invites to be first; offline it offers retry', (
    tester,
  ) async {
    final empty = MemoryLeaderboardRepository();
    await mount(
      tester,
      fresh(auth: signedIn(), leaderboards: empty),
      const LeaderboardScreen(board: LeaderBoard.focus),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('leader-empty')), findsOneWidget);

    await mount(tester, fresh(auth: signedIn()), const LeaderboardScreen());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('leader-failed')), findsOneWidget);
  });
}
