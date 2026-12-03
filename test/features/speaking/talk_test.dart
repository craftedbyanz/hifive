import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/domain/speaking/speaking.dart';
import 'package:hifive/domain/speech/spoken.dart';
import 'package:hifive/features/speaking/speaking.dart';
import 'package:hifive/state/state.dart';

import '../../helpers.dart';

SpeechTake _take(int words, {int fillers = 0}) => SpeechTake(
  [...List.filled(fillers, 'um'), ...List.filled(words, 'word')].join(' '),
  file: '/tmp/round-$words.m4a',
  length: const Duration(minutes: 1),
);

class _Limited implements SpeakingCoach {
  @override
  Future<SpeakingFeedback> feedback({
    required String? idToken,
    required language,
    required String level,
    required String topic,
    required List<RoundStats> rounds,
  }) async =>
      throw const SpeakingFeedbackException(SpeakingFeedbackError.dailyLimit);
}

void main() {
  setUpAll(loadAppFonts);

  Future<void> open(WidgetTester tester, AppState state) async {
    await mount(
      tester,
      state,
      const SpeakingScreen(),
      size: const Size(393, 1400),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('speak-topic-hometown')));
    await tester.pumpAndSettle();
  }

  testWidgets('three rounds of 4, 3 and 2 minutes are measured, kept as '
      'numbers only, compared and given AI feedback', (tester) async {
    final speech = SilentSpeech(
      accessIs: SpeechAccess.unasked,
      takes: [_take(60, fillers: 6), _take(80, fillers: 2), _take(90)],
    );
    final clips = SilentClipPlayer();
    final state = fresh(speech: speech, clips: clips);
    await open(tester, state);
    expect(find.byKey(const ValueKey('talk-ideas')), findsOneWidget);

    // Round 1 runs out on its own after four minutes.
    await tester.tap(find.byKey(const ValueKey('talk-start')));
    await tester.pump();
    expect(speech.asked, 1);
    expect(find.text('4:00'), findsOneWidget);
    await tester.pump(const Duration(seconds: 61));
    expect(find.text('2:59'), findsOneWidget);
    await tester.pump(const Duration(minutes: 3));
    await tester.pump();
    expect(speech.stopped, 1);
    expect(find.text('Xong vòng 1!'), findsOneWidget);
    expect(find.byKey(const ValueKey('talk-wpm')), findsOneWidget);
    expect(find.text('60'), findsOneWidget);

    // Round 2 is 3 minutes, finished early.
    await tester.tap(find.byKey(const ValueKey('talk-start')));
    await tester.pump();
    expect(find.text('3:00'), findsOneWidget);
    speech.hear('my hometown is');
    await tester.pump();
    expect(find.text('my hometown is'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('talk-stop')));
    await tester.pump();
    await tester.pump();
    expect(find.text('Xong vòng 2!'), findsOneWidget);
    // Compared with round 1.
    expect(find.text('+20'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('talk-start')));
    await tester.pump();
    expect(find.text('2:00'), findsOneWidget);
    await tester.pump(const Duration(minutes: 2));
    await tester.pump();
    expect(find.byKey(const ValueKey('talk-done')), findsOneWidget);

    // Each round is a speech record of numbers; no transcript, no audio.
    final rounds = state.spoken.where((s) => s.source == SpeechSource.talk);
    expect([for (final r in rounds) r.round], [1, 2, 3]);
    expect([for (final r in rounds) r.wpm], [60, 80, 90]);
    expect([for (final r in rounds) r.fillers], [6, 2, 0]);
    expect(rounds.first.text, 'Your hometown');
    expect(state.studyDays, contains('2026-11-01'));

    await tester.tap(find.byKey(const ValueKey('talk-play-2')));
    await tester.pump();
    expect(clips.played.single.$1, '/tmp/round-80.m4a');

    await tester.tap(find.byKey(const ValueKey('talk-ai')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('talk-feedback')), findsOneWidget);
    expect(
      find.text('Vòng cuối nói nhanh và trôi chảy hơn vòng đầu.'),
      findsOneWidget,
    );

    // Leaving deletes the three recordings.
    await tester.pumpWidget(const SizedBox());
    expect(speech.discarded, hasLength(3));
  });

  testWidgets('a refused microphone explains and opens Settings; past the '
      'day\'s feedback it says so', (tester) async {
    final speech = SilentSpeech(accessIs: SpeechAccess.denied);
    final system = RecordingSystemActions();
    final state = fresh(
      speech: speech,
      system: system,
      speakingCoach: _Limited(),
    );
    await open(tester, state);
    expect(find.byKey(const ValueKey('talk-blocked')), findsOneWidget);
    speech.accessIs = SpeechAccess.granted;
    await tester.tap(find.byKey(const ValueKey('talk-settings')));
    await tester.pumpAndSettle();
    expect(system.calls, contains('settings'));
    expect(find.byKey(const ValueKey('talk-blocked')), findsNothing);

    for (var i = 0; i < 3; i++) {
      speech.takes.add(_take(40));
      await tester.tap(find.byKey(const ValueKey('talk-start')));
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('talk-stop')));
      await tester.pump();
      await tester.pump();
    }
    await tester.tap(find.byKey(const ValueKey('talk-ai')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('talk-ai-error')), findsOneWidget);
    expect(find.textContaining('hết lượt'), findsOneWidget);
  });

  testWidgets('a call cuts a round off and it starts again', (tester) async {
    final speech = SilentSpeech();
    final state = fresh(speech: speech);
    await open(tester, state);
    await tester.tap(find.byKey(const ValueKey('talk-start')));
    await tester.pump();
    speech.interrupt();
    await tester.pump();
    expect(find.byKey(const ValueKey('talk-note')), findsOneWidget);
    expect(find.text('Bắt đầu vòng 1 · 4 phút'), findsOneWidget);
    await tester.pump(const Duration(minutes: 5));
    expect(state.spoken, isEmpty);
  });

  testWidgets('Korean has no topics yet', (tester) async {
    final state = fresh()..setLanguage(Language.korean);
    await mount(tester, state, const SpeakingScreen());
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('speak-soon')), findsOneWidget);
  });
}
