import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/features/flashcards/flashcards.dart';
import 'package:hifive/features/home/home.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('Home opens the dictionary from a search bar under the name', (
    tester,
  ) async {
    await mount(tester, fresh(), const HomeScreen(animateAmbient: false));
    final bar = find.byKey(const ValueKey('home-dictionary'));
    expect(find.text('Tra từ Anh – Việt'), findsOneWidget);
    // Above today's review, so it shows without scrolling.
    expect(
      tester.getRect(bar).bottom,
      lessThan(tester.getRect(find.byKey(const ValueKey('home-today'))).top),
    );
    await tester.tap(bar);
    await tester.pumpAndSettle();
    expect(find.byType(DictionaryScreen), findsOneWidget);
  });
}
