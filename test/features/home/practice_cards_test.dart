import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/features/home/home.dart';
import 'package:hifive/features/learning/learning.dart';
import 'package:hifive/features/listening/listening.dart';
import 'package:hifive/features/reading/reading.dart';
import 'package:hifive/features/speaking/speaking.dart';
import 'package:hifive/widgets/common.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('"Chế độ học tập" holds the practices, each opening its '
      'screen', (tester) async {
    await mount(tester, fresh(), const HomeScreen(animateAmbient: false));
    expect(find.text('Sắp ra mắt'), findsNothing);
    final pages = tester.widget<PageView>(
      find.byKey(const ValueKey('mode-carousel')),
    );
    for (final (i, (practice, screen)) in const [
      (HomePractice.listen, ListeningScreen),
      (HomePractice.shadow, ShadowingScreen),
      (HomePractice.talk, SpeakingScreen),
      (HomePractice.read, ReadingScreen),
      (HomePractice.combine, CombiningScreen),
    ].indexed) {
      pages.controller!.jumpToPage(i);
      await tester.pumpAndSettle();
      final card = find.byKey(ValueKey('practice-${practice.name}'));
      await tester.ensureVisible(card);
      await tester.pumpAndSettle();
      await tester.tap(card);
      await tester.pumpAndSettle();
      expect(find.byType(screen), findsOneWidget, reason: practice.name);
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('the menu no longer lists what Home already shows', (
    tester,
  ) async {
    await mount(tester, fresh(), const HomeScreen(animateAmbient: false));
    await tester.tap(find.text('Menu'));
    await tester.pumpAndSettle();
    for (final gone in ['Vườn', 'Luyện nghe', 'Luyện nói', 'Đọc hiểu']) {
      expect(
        find.descendant(
          of: find.byType(HomeMenuOverlay),
          matching: find.text(gone),
        ),
        findsNothing,
        reason: gone,
      );
    }
    expect(
      find.descendant(
        of: find.byType(HomeMenuOverlay),
        matching: find.text('Nhật ký'),
      ),
      findsOneWidget,
    );
  });
}
