import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/game/game.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/features/game/game.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  Finder tile(String id) => find.byKey(ValueKey('letter-$id'));

  /// The first seed that shuffles "Cat" into A T C.
  final seed = [
    for (var s = 0; s < 500; s++)
      if (flowScramble(flowTiles('Cat'), Random(s)).join() == '120') s,
  ].first;

  /// "Cat" shuffled into A T C; ids are the letters' places in the word:
  /// C 0, A 1, T 2.
  Future<void> start(WidgetTester tester) async {
    await mount(
      tester,
      fresh(),
      GameScreen(
        words: [FlashWord(id: 'w', word: 'Cat', meaning: 'Con mèo')],
        title: 'T',
        random: Random(seed),
      ),
    );
    await tester.pump();
    expect(find.text('A T C'), findsOneWidget);
  }

  /// Drags C from the end to before A, a little each frame like a finger;
  /// [hold] first when given.
  Future<void> dragCToFront(WidgetTester tester, {Duration? hold}) async {
    final from = tester.getCenter(tile('0'));
    final to = tester.getCenter(tile('1')) - const Offset(14, 0);
    final g = await tester.startGesture(from);
    if (hold != null) await tester.pump(hold);
    const steps = 12;
    for (var i = 0; i < steps; i++) {
      await g.moveBy((to - from) / steps.toDouble());
      await tester.pump(const Duration(milliseconds: 16));
    }
    // Carried: it grows, and the others stay where they were.
    final scale = tester.widget<AnimatedScale>(
      find.ancestor(of: find.text('C'), matching: find.byType(AnimatedScale)),
    );
    expect(scale.scale, greaterThan(1.1));
    expect(find.text('A T C'), findsOneWidget);
    await g.up();
    for (var i = 0; i < 6; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }
  }

  testWidgets(
    'a letter dragged at once goes in where it is let go',
    variant: TargetPlatformVariant.mobile(),
    (tester) async {
      await start(tester);
      await dragCToFront(tester);
      // Spelled: the letters read the word and it shows large.
      expect(find.text('C A T'), findsOneWidget);
      expect(find.text('Cat'), findsOneWidget);
    },
  );

  testWidgets(
    'a letter held, then dragged, moves too',
    variant: TargetPlatformVariant.mobile(),
    (tester) async {
      await start(tester);
      await dragCToFront(tester, hold: const Duration(milliseconds: 600));
      expect(find.text('C A T'), findsOneWidget);
    },
  );

  testWidgets('a letter let go near its own place stays', (tester) async {
    await start(tester);
    final g = await tester.startGesture(tester.getCenter(tile('2')));
    await g.moveBy(const Offset(8, 20));
    await tester.pump();
    await g.up();
    await tester.pumpAndSettle();
    expect(find.text('A T C'), findsOneWidget);
  });

  testWidgets('the ruler makes the letters larger or smaller', (tester) async {
    await start(tester);
    final normal = tester.getSize(tile('1')).width;
    final ruler = find.byKey(const ValueKey('flow-zoom'));
    final box = tester.getRect(ruler);
    await tester.tapAt(box.centerRight - const Offset(2, 0));
    await tester.pumpAndSettle();
    expect(tester.getSize(tile('1')).width, greaterThan(normal * 1.5));
    await tester.drag(ruler, Offset(-box.width, 0));
    await tester.pumpAndSettle();
    expect(tester.getSize(tile('1')).width, lessThan(normal * .7));
  });
}
