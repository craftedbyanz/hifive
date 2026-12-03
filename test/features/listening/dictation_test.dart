import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/features/listening/listening.dart';
import 'package:hifive/state/state.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  const sentence = 'I want to book a room for two nights.';

  testWidgets('a sentence is heard, typed, checked, fixed and moved on', (
    tester,
  ) async {
    final feedback = RecordingFeedback();
    final state = fresh(feedback: feedback);
    state.addDeck(
      Deck(
        id: 'd1',
        title: 'Travel',
        description: '',
        words: [
          FlashWord(id: 'w1', word: 'book', meaning: 'đặt', example: sentence),
        ],
      ),
    );
    await mount(
      tester,
      state,
      const DictationScreen(title: 'Câu của từ bạn đang học'),
      size: const Size(393, 1200),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // Heard on arrival.
    expect(feedback.spoken.last.$1, sentence);
    expect(find.text('1/1'), findsOneWidget);

    await tester.enterText(
      find.byKey(const ValueKey('dictation-text')),
      'I want to book a rom for nights',
    );
    await tester.tap(find.byKey(const ValueKey('dictation-hint')));
    await tester.pump();
    expect(find.text('r___'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dictation-check')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Chính xác 78%'), findsOneWidget);
    expect(find.byKey(const ValueKey('read-aloud')), findsOneWidget);

    // Fixed and checked again: perfect.
    await tester.tap(find.byKey(const ValueKey('dictation-retry')));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('dictation-text')),
      'i want to book a room for two nights',
    );
    await tester.tap(find.byKey(const ValueKey('dictation-check')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Chính xác hoàn toàn!'), findsOneWidget);
    expect(find.byKey(const ValueKey('dictation-retry')), findsNothing);

    await tester.tap(find.byKey(const ValueKey('dictation-next')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('dictation-result')), findsOneWidget);
    // The first check is what the lesson counts.
    expect(find.text('78%'), findsOneWidget);
    expect(find.text('room'), findsOneWidget);
    expect(find.text('two'), findsOneWidget);
  });

  testWidgets('the listening page has Nghe – Chép as a tab, with reading '
      'aloud to come where speech is unsupported', (tester) async {
    final state = fresh(
      speech: SilentSpeech(accessIs: SpeechAccess.unsupported),
    );
    await mount(
      tester,
      state,
      const ListeningScreen(),
      size: const Size(393, 1400),
    );
    await tester.pump(const Duration(seconds: 1));
    // Listening to sources first; Nghe – Chép is the second tab.
    expect(find.byType(DictationHome), findsNothing);
    expect(find.text('Nguồn nghe'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('listen-dictation')));
    await tester.pumpAndSettle();
    expect(find.byType(DictationHome), findsOneWidget);
    expect(find.text('Nguồn nghe'), findsNothing);
    expect(state.listenTab, 1);
    expect(find.text('Sắp ra mắt'), findsOneWidget);
    // Without a pack, the levels wait for it; the learner's words don't.
    expect(find.byKey(const ValueKey('dictation-need-pack')), findsOneWidget);
    expect(find.byKey(const ValueKey('dictation-level-A1')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dictation-mine')));
    await tester.pumpAndSettle();
    expect(find.byType(DictationScreen), findsOneWidget);
  });

  testWidgets('Nghe – Chép reminds the learner to practise 30 minutes a '
      'day, in the interface language', (tester) async {
    for (final (code, tip) in [
      ('vi', 'Luyện ít nhất 30 phút mỗi ngày để tiến bộ nhanh hơn!'),
      ('en', 'Practice at least 30 minutes every day to improve faster!'),
    ]) {
      final state = fresh()..setAppLanguage(code);
      await mount(
        tester,
        state,
        const Scaffold(body: SingleChildScrollView(child: DictationHome())),
        size: const Size(393, 1400),
      );
      final card = find.byKey(const ValueKey('dictation-daily-tip'));
      expect(
        find.descendant(of: card, matching: find.text(tip)),
        findsOneWidget,
      );
    }
  });

  testWidgets('leaving a sentence after a while counts its time without '
      'notifying while the tree is locked', (tester) async {
    final state = fresh();
    state.addDeck(
      Deck(
        id: 'd1',
        title: 'Travel',
        description: '',
        words: [
          FlashWord(id: 'w1', word: 'book', meaning: 'đặt', example: sentence),
        ],
      ),
    );
    final shown = ValueNotifier(true);
    await mount(
      tester,
      state,
      ValueListenableBuilder<bool>(
        valueListenable: shown,
        builder: (_, on, _) => on
            ? const DictationScreen(title: 'Câu của từ bạn đang học')
            : const SizedBox(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    // The sentence's stopwatch runs on real time.
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 1100)),
    );
    // Left while the app, and its state, stay.
    shown.value = false;
    await tester.pump();
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(state.listenedToday, greaterThanOrEqualTo(1));
  });
}
