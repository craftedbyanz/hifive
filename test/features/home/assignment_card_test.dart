import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/community/community.dart';
import 'package:hifive/features/community/community.dart';
import 'package:hifive/features/home/home.dart';
import 'package:hifive/state/state.dart';

import '../../helpers.dart';

const _me = 'token-u-test';
const _teacher = 'token-teacher';

void main() {
  setUpAll(loadAppFonts);

  late MemoryShareRepository shares;
  late MemoryCircleRepository circles;
  late MemoryRecordStore store;
  AppState make() =>
      fresh(auth: signedIn(), shares: shares, circles: circles, store: store);

  /// A class the learner is a student of, with one deck set.
  Future<Circle> classWithDeck(
    AppState state, {
    String due = '2026-11-08',
  }) async {
    final code = await shares.publish(
      _teacher,
      'd1',
      SharedDeck.of(state.decks.first, 'en'),
    );
    final made = await circles.create(
      _teacher,
      kind: CircleKind.classroom,
      name: 'Lớp 7B',
    );
    await circles.join(_me, made.code);
    await circles.assign(_teacher, made.id, code, due);
    return made;
  }

  setUp(() {
    shares = MemoryShareRepository();
    circles = MemoryCircleRepository(shares: shares);
    store = MemoryRecordStore();
  });

  test('a deck set in a class is new until the class is opened', () async {
    final state = make();
    final made = await classWithDeck(state);
    // The teacher's own classes never announce anything.
    await circles.create(_me, kind: CircleKind.classroom, name: 'Của tôi');

    await state.checkAssignments();
    expect(state.newAssignments.single.circle.id, made.id);
    final set = state.newAssignments.single.assignment;
    expect(set.title, state.decks.first.title);

    await state.sawAssignments([set]);
    expect(state.newAssignments, isEmpty);
    // Seen is kept on the device.
    final again = make();
    await again.checkAssignments(force: true);
    expect(again.newAssignments, isEmpty);
  });

  test('a finished deck is not announced, and checks are spaced out', () async {
    final state = make();
    final made = await classWithDeck(state);
    circles.learned[_me] = {
      for (final w in state.decks.first.words) w.word.toLowerCase(),
    };
    await state.checkAssignments();
    expect(state.newAssignments, isEmpty);

    circles.learned[_me] = {};
    await state.checkAssignments();
    expect(state.newAssignments, isEmpty, reason: 'checked a moment ago');
    await state.checkAssignments(force: true);
    expect(state.newAssignments.single.circle.id, made.id);
  });

  test('signed out, nothing is asked', () async {
    final state = fresh(shares: shares, circles: circles);
    await classWithDeck(state);
    await state.checkAssignments();
    expect(state.newAssignments, isEmpty);
  });

  testWidgets('Home announces a new deck and opens its class', (tester) async {
    final state = make();
    await classWithDeck(state);
    await state.checkAssignments();
    await mount(tester, state, const HomeScreen(animateAmbient: false));
    await tester.pumpAndSettle();
    expect(find.text('BÀI MỚI · LỚP 7B'), findsOneWidget);
    expect(find.text(state.decks.first.title), findsWidgets);
    expect(find.textContaining('Hạn 8 thg 11'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('home-assignment')));
    await tester.pumpAndSettle();
    expect(find.byType(CircleScreen), findsOneWidget);
    expect(state.newAssignments, isEmpty);
    await tester.tap(find.byTooltip('Quay lại'));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('home-assignment')), findsNothing);
  });
}
