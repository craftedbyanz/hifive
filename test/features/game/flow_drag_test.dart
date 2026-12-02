import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/features/game/game.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  final tiles = find.byWidgetPredicate(
    (w) =>
        w.key is ValueKey<String> &&
        (w.key! as ValueKey<String>).value.startsWith('letter-'),
  );

  Future<void> start(WidgetTester tester) async {
    await mount(
      tester,
      fresh(),
      GameScreen(
        words: [FlashWord(id: 'w', word: 'Cat', meaning: 'Con mèo')],
        title: 'T',
      ),
    );
    await tester.pump();
    // The word starts with its first letter moved to the end.
    expect(find.text('A T C'), findsOneWidget);
  }

  testWidgets(
    'a letter dragged at once moves, without a long press',
    variant: TargetPlatformVariant.mobile(),
    (tester) async {
      await start(tester);
      final g = await tester.startGesture(tester.getCenter(tiles.last));
      await g.moveBy(const Offset(-20, 0));
      await tester.pump();
      // A finger moves a little each frame.
      for (var i = 0; i < 16; i++) {
        await g.moveBy(const Offset(-10, 0));
        await tester.pump(const Duration(milliseconds: 16));
      }
      await tester.pump(const Duration(milliseconds: 300));
      // The carried letter is drawn larger.
      final grown = tester
          .widgetList<Transform>(find.byType(Transform))
          .map((t) => t.transform.getMaxScaleOnAxis())
          .reduce((a, b) => a > b ? a : b);
      expect(grown, greaterThan(1.2));
      await g.up();
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      // Spelled: the letters read the word and it shows large.
      expect(find.text('C A T'), findsOneWidget);
      expect(find.text('Cat'), findsOneWidget);
    },
  );

  testWidgets(
    'a letter held, then dragged, moves',
    variant: TargetPlatformVariant.mobile(),
    (tester) async {
      await start(tester);
      final g = await tester.startGesture(tester.getCenter(tiles.last));
      await tester.pump(const Duration(milliseconds: 600));
      await g.moveBy(const Offset(-20, 0));
      await tester.pump();
      // A finger moves a little each frame.
      for (var i = 0; i < 16; i++) {
        await g.moveBy(const Offset(-10, 0));
        await tester.pump(const Duration(milliseconds: 16));
      }
      await tester.pump(const Duration(milliseconds: 300));
      await g.up();
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 50));
      }
      // Spelled: the letters read the word and it shows large.
      expect(find.text('C A T'), findsOneWidget);
      expect(find.text('Cat'), findsOneWidget);
    },
  );
}
