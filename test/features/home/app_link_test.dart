import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/community/community.dart';
import 'package:hifive/features/community/community.dart';
import 'package:hifive/features/flashcards/flashcards.dart';
import 'package:hifive/features/home/home.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  const channel = MethodChannel('hifive/screen');
  String? link;
  setUp(() {
    link = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          if (call.method != 'takeLink') return null;
          final was = link;
          link = null;
          return was;
        });
  });
  tearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null),
  );

  testWidgets('a deck link that launched the app previews it, then adds it', (
    tester,
  ) async {
    final shares = MemoryShareRepository();
    final owner = fresh(auth: signedIn(), shares: shares);
    final code = await owner.shareDeck(owner.decks.first);
    link = 'hifive://deck/$code';

    final state = fresh(auth: signedIn(), shares: shares);
    final before = state.decks.length;
    await mount(tester, state, const HomeScreen(animateAmbient: false));
    await tester.pumpAndSettle();
    expect(find.byType(ImportDeckSheet), findsOneWidget);
    expect(find.byKey(const ValueKey('import-preview')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('import-add')));
    await tester.pumpAndSettle();
    expect(state.decks.length, before + 1);
    expect(find.byType(DeckScreen), findsOneWidget);
  });

  testWidgets('a circle link while the app runs fills in its code to join', (
    tester,
  ) async {
    final shares = MemoryShareRepository();
    final circles = MemoryCircleRepository(shares: shares);
    final owner = fresh(auth: signedIn(), shares: shares, circles: circles);
    final circle = await owner.createCircle(CircleKind.group, 'Lớp sáng');

    final state = fresh(auth: signedIn(), shares: shares, circles: circles);
    await mount(tester, state, const HomeScreen(animateAmbient: false));
    await tester.pumpAndSettle();
    expect(find.byType(JoinCircleSheet), findsNothing);

    link = 'hifive://circle/${circle.code}';
    await TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .handlePlatformMessage(
          channel.name,
          channel.codec.encodeMethodCall(const MethodCall('linkOpened')),
          (_) {},
        );
    await tester.pumpAndSettle();
    expect(find.byType(JoinCircleSheet), findsOneWidget);
    expect(find.text(circle.code), findsOneWidget);
    // Nothing is joined until the learner says so.
    await tester.tap(find.byKey(const ValueKey('circle-join-go')));
    await tester.pumpAndSettle();
    expect(find.byType(CircleScreen), findsOneWidget);
  });

  testWidgets('a link hifive does not open is ignored', (tester) async {
    link = 'hifive://lesson/ABC234';
    await mount(
      tester,
      fresh(auth: signedIn()),
      const HomeScreen(animateAmbient: false),
    );
    await tester.pumpAndSettle();
    expect(find.byType(ImportDeckSheet), findsNothing);
    expect(find.byType(JoinCircleSheet), findsNothing);
  });
}
