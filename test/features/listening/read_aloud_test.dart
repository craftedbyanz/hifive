import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/domain/sync/sync.dart';
import 'package:hifive/features/listening/listening.dart';
import 'package:hifive/state/state.dart';

import '../../helpers.dart';

const sentence = 'I want to book a room for two nights.';

AppState _state({
  required SpeechService speech,
  RecordingSystemActions? system,
  ClipPlayer? clips,
  RecordStore? store,
}) => fresh(speech: speech, system: system, clips: clips, store: store)
  ..addDeck(
    Deck(
      id: 'd1',
      title: 'Travel',
      description: '',
      words: [
        FlashWord(id: 'w1', word: 'book', meaning: 'đặt', example: sentence),
      ],
    ),
  );

/// Opens the lesson and checks a perfect typing, so reading aloud shows.
Future<void> _checked(WidgetTester tester, AppState state) async {
  await mount(
    tester,
    state,
    const DictationScreen(title: 'Câu của từ bạn đang học'),
    size: const Size(393, 1400),
  );
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 100));
  await tester.enterText(
    find.byKey(const ValueKey('dictation-text')),
    'I want to book a room for two nights',
  );
  await tester.tap(find.byKey(const ValueKey('dictation-check')));
  await tester.pump();
  await tester.pump(const Duration(seconds: 1));
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('a sentence read aloud is scored, kept as a score only, and '
      'heard after the original', (tester) async {
    const take = SpeechTake(
      'I want to look a room for 2 nights',
      file: '/tmp/take.m4a',
      length: Duration(seconds: 3),
    );
    final speech = SilentSpeech(accessIs: SpeechAccess.unasked, takes: [take]);
    final clips = SilentClipPlayer();
    final store = MemoryRecordStore();
    final state = _state(speech: speech, clips: clips, store: store);
    await _checked(tester, state);

    expect(find.byKey(const ValueKey('read-aloud')), findsOneWidget);
    // No note about where the take is kept.
    expect(find.textContaining('Bản ghi'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('read-aloud-start')));
    await tester.pump();
    // Asked on first use, then recording in the study language.
    expect(speech.asked, 1);
    expect(speech.started, 1);
    expect(speech.locales.single, 'en-US');
    expect(find.text('Đang nghe… đọc xong thì bấm dừng'), findsOneWidget);
    speech.hear('I want to');
    await tester.pump();
    expect(find.text('I want to'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('read-aloud-stop')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Phát âm đúng 89%'), findsOneWidget);

    // Only the score and the words that came out wrong are stored.
    final kept = state.spoken.single;
    expect(kept.score, 89);
    expect(kept.missed, ['book']);
    expect(kept.text, sentence);
    final records = await store.loadAll();
    final row = records.singleWhere((r) => r.kind == RecordKind.speech);
    expect(row.data!.containsKey('file'), isFalse);

    // The original first, then the learner's take once it has been said.
    await tester.tap(find.byKey(const ValueKey('read-aloud-compare')));
    await tester.pump();
    expect(clips.played, isEmpty);
    await tester.pump(const Duration(seconds: 5));
    expect(clips.played.single.$1, '/tmp/take.m4a');
    expect(clips.played.single.$3, const Duration(seconds: 3));

    // Moving on deletes the take.
    await tester.tap(find.byKey(const ValueKey('dictation-next')));
    await tester.pumpAndSettle();
    expect(speech.discarded, [take]);
  });

  testWidgets('refused speech explains and opens Settings', (tester) async {
    final speech = SilentSpeech(accessIs: SpeechAccess.denied);
    final system = RecordingSystemActions();
    final state = _state(speech: speech, system: system);
    await _checked(tester, state);
    expect(find.byKey(const ValueKey('read-aloud-denied')), findsOneWidget);
    expect(find.byKey(const ValueKey('read-aloud-start')), findsNothing);

    // Allowed in Settings: back in the app, reading aloud is offered.
    speech.accessIs = SpeechAccess.granted;
    await tester.tap(find.byKey(const ValueKey('read-aloud-settings')));
    await tester.pumpAndSettle();
    expect(system.calls, contains('settings'));
    expect(find.byKey(const ValueKey('read-aloud-start')), findsOneWidget);
  });

  testWidgets('an empty take or an interruption keeps nothing and asks '
      'again', (tester) async {
    final speech = SilentSpeech(takes: [const SpeechTake('', file: '/t')]);
    final state = _state(speech: speech);
    await _checked(tester, state);

    await tester.tap(find.byKey(const ValueKey('read-aloud-start')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('read-aloud-stop')));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const ValueKey('read-aloud-note')), findsOneWidget);
    expect(find.textContaining('Chưa nghe thấy gì'), findsOneWidget);
    expect(state.spoken, isEmpty);
    expect(speech.discarded.single.file, '/t');

    await tester.tap(find.byKey(const ValueKey('read-aloud-start')));
    await tester.pump();
    speech.interrupt();
    await tester.pump();
    expect(find.text('Bản ghi bị ngắt. Đọc lại nhé.'), findsOneWidget);
    expect(find.byKey(const ValueKey('read-aloud-start')), findsOneWidget);
    expect(state.spoken, isEmpty);
  });

  testWidgets('leaving while recording cancels the take', (tester) async {
    final speech = SilentSpeech();
    final state = _state(speech: speech);
    await _checked(tester, state);
    await tester.tap(find.byKey(const ValueKey('read-aloud-start')));
    await tester.pump();
    expect(speech.running, isTrue);
    await tester.pumpWidget(const SizedBox());
    expect(speech.cancelled, 1);
    expect(speech.running, isFalse);
  });
}
