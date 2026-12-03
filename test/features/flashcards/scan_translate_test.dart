import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/features/flashcards/flashcards.dart';

import '../../helpers.dart';

class _Worker implements SentenceTranslator {
  TranslateError? fails;
  var asked = 0;
  @override
  Future<String> translate({
    required String? idToken,
    required Language language,
    required String text,
  }) async {
    asked++;
    if (fails case final e?) throw TranslateException(e);
    return 'Tuyết rất đẹp.';
  }
}

Widget _panel({String sentence = 'The snow is beautiful.', bool on = true}) =>
    ScanLookupPanel(
      query: 'snow',
      sentence: sentence,
      deck: null,
      added: {},
      onClose: () {},
      translatable: on,
    );

void main() {
  setUpAll(loadAppFonts);

  testWidgets('the picked word\'s sentence can be translated whole', (
    tester,
  ) async {
    final worker = _Worker();
    final state = fresh(sentenceTranslator: worker);
    await mount(tester, state, Scaffold(body: _panel()));
    expect(find.byKey(const ValueKey('scan-translation')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('scan-translate')));
    await tester.pumpAndSettle();
    expect(find.text('Tuyết rất đẹp.'), findsOneWidget);
    expect(find.byKey(const ValueKey('scan-translate')), findsNothing);

    // Another sentence starts untranslated.
    await mount(
      tester,
      state,
      Scaffold(body: _panel(sentence: 'It snowed all day.')),
    );
    expect(find.byKey(const ValueKey('scan-translate')), findsOneWidget);
  });

  testWidgets('out of translations says so without a retry; a failure can '
      'be retried', (tester) async {
    final worker = _Worker()..fails = TranslateError.dailyLimit;
    final state = fresh(sentenceTranslator: worker);
    await mount(tester, state, Scaffold(body: _panel()));
    await tester.tap(find.byKey(const ValueKey('scan-translate')));
    await tester.pumpAndSettle();
    expect(find.text('Hôm nay bạn đã dùng hết lượt dịch câu.'), findsOneWidget);
    expect(find.byKey(const ValueKey('scan-translate-retry')), findsNothing);

    worker.fails = TranslateError.unavailable;
    await mount(tester, state, Scaffold(body: _panel(sentence: 'Other.')));
    await tester.tap(find.byKey(const ValueKey('scan-translate')));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('scan-translation-error')),
      findsOneWidget,
    );
    worker.fails = null;
    await tester.tap(find.byKey(const ValueKey('scan-translate-retry')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('scan-translation')), findsOneWidget);
    expect(worker.asked, 3);
  });

  testWidgets('the journal\'s own writing offers no translation', (
    tester,
  ) async {
    await mount(tester, fresh(), Scaffold(body: _panel(on: false)));
    expect(find.byKey(const ValueKey('scan-translate')), findsNothing);
  });
}
