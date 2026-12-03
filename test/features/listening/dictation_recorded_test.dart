import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/domain/dictation/dictation.dart';
import 'package:hifive/domain/dictation/recorded.dart';
import 'package:hifive/domain/repositories/repositories.dart';
import 'package:hifive/domain/speech/spoken.dart';
import 'package:hifive/features/listening/listening.dart';
import 'package:hifive/state/state.dart';
import 'package:hifive/widgets/common.dart';

import '../../helpers.dart';

const _lesson = RecordedLesson(
  id: 12,
  title: 'Conversation 2',
  section: 'Practice Test 1',
  level: 'A2',
  ms: 9000,
  sentences: 2,
  audio: 'dictation/en/12.bbbbbbbbbbbb.m4a',
  bytes: 3,
  sha256: 'x',
);

class _Index implements RecordedIndex {
  @override
  int get version => 1;
  @override
  Future<List<RecordedCourse>> courses() async => const [
    RecordedCourse(id: 1, slug: 'toeic', title: 'Toeic', lessons: 1),
  ];
  @override
  Future<List<RecordedLesson>> lessons(int course) async => const [_lesson];
  @override
  Future<RecordedLesson?> lesson(int id) async =>
      id == _lesson.id ? _lesson : null;
  @override
  Future<List<DictationSentence>> sentences(int lesson) async => const [
    DictationSentence('Hi Amanda.', start: 130, end: 1180),
    DictationSentence('I need a big house.', start: 1180, end: 9000),
  ];
  @override
  void close() {}
}

/// The pack on the device; audio is "saved" by name.
class _Store implements RecordedStore {
  final files = <String>{};
  @override
  Future<RecordedIndex?> open(String lang) async =>
      lang == 'en' ? _Index() : null;
  @override
  Future<void> install(DictionaryPackInfo pack, List<int> bytes) async {}
  @override
  Future<String?> audioFile(RecordedLesson lesson) async =>
      files.contains(lesson.file) ? '/audio/${lesson.file}' : null;
  @override
  Future<String> saveAudio(RecordedLesson lesson, List<int> bytes) async {
    files.add(lesson.file);
    return '/audio/${lesson.file}';
  }

  @override
  Future<Set<String>> downloaded() async => {...files};
  @override
  Future<int> audioBytes() async => files.length * 3;
  @override
  Future<void> clearAudio() async => files.clear();
}

class _Packs implements RecordedPacks {
  var fail = false;

  /// When set, the audio comes only once it completes.
  Completer<void>? wait;
  final tokens = <String>[];
  @override
  Future<DictionaryPackInfo?> latest(String lang) async => null;
  @override
  Future<List<int>> download(DictionaryPackInfo pack) async => const [];
  @override
  Future<List<int>> audio(
    RecordedLesson lesson, {
    required String idToken,
    void Function(double)? progress,
  }) async {
    await wait?.future;
    if (fail) throw StateError('offline');
    tokens.add(idToken);
    progress?.call(1);
    return const [1, 2, 3];
  }
}

void main() {
  setUpAll(loadAppFonts);

  testWidgets('a recorded lesson downloads its audio, plays each sentence '
      'from it and resumes where it was left', (tester) async {
    final clips = SilentClipPlayer();
    final store = _Store(), packs = _Packs();
    final state = fresh(
      auth: signedIn(),
      clips: clips,
      recordedStore: store,
      recordedPacks: packs,
    );
    state.listenTab = 1;
    await mount(
      tester,
      state,
      const ListeningScreen(),
      size: const Size(393, 1600),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('dictation-course-toeic')));
    await tester.pumpAndSettle();
    expect(find.text('PRACTICE TEST 1'), findsOneWidget);
    expect(find.text('A2 · 0:09 · 2 câu'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('dictation-lesson-12')));
    await tester.pumpAndSettle();
    expect(packs.tokens, hasLength(1));
    expect(store.files, {_lesson.file});
    // The first sentence plays from its stretch of the audio.
    expect(clips.played.last, (
      '/audio/12.bbbbbbbbbbbb.m4a',
      const Duration(milliseconds: 130),
      const Duration(milliseconds: 1180),
      1.0,
    ));
    await tester.tap(find.byKey(const ValueKey('dictation-slow')));
    await tester.pump();
    await tester.tap(find.byKey(const ValueKey('dictation-play')));
    await tester.pump();
    expect(clips.played.last.$4, .75);

    await tester.enterText(
      find.byKey(const ValueKey('dictation-text')),
      'hi amanda',
    );
    await tester.tap(find.byKey(const ValueKey('dictation-check')));
    await tester.pumpAndSettle();
    expect(find.text('Chính xác hoàn toàn!'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dictation-next')));
    await tester.pumpAndSettle();
    expect(find.text('2/2'), findsOneWidget);
    expect((await state.recordedProgress())[12]?.next, 1);

    // Leaving and coming back starts at the second sentence, from the
    // audio already on the device.
    await tester.tap(find.byTooltip('Quay lại').last);
    await tester.pumpAndSettle();
    expect(find.text('1/2'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dictation-lesson-12')));
    await tester.pumpAndSettle();
    expect(find.text('2/2'), findsOneWidget);
    expect(packs.tokens, hasLength(1));
    expect(clips.played.last.$2, const Duration(milliseconds: 1180));

    // Back on the tab, "Học tiếp" offers the lesson left halfway.
    await tester.tap(find.byTooltip('Quay lại').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Quay lại').last);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('dictation-continue')), findsOneWidget);
    expect(find.text('1/2'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('dictation-continue')));
    await tester.pumpAndSettle();
    expect(find.text('2/2'), findsOneWidget);
  });

  testWidgets(
    'a long download offers tic-tac-toe; the lesson starts after it',
    (tester) async {
      const big = RecordedLesson(
        id: 12,
        title: 'Conversation 2',
        section: 'Practice Test 1',
        ms: 9000,
        sentences: 2,
        audio: 'dictation/en/12.bbbbbbbbbbbb.m4a',
        bytes: 6 * 1000 * 1000,
        sha256: 'x',
      );
      final clips = SilentClipPlayer();
      final packs = _Packs()..wait = Completer();
      final state = fresh(
        auth: signedIn(),
        clips: clips,
        recordedStore: _Store(),
        recordedPacks: packs,
      );
      await mount(
        tester,
        state,
        const DictationScreen(title: 'Conversation 2', recorded: big),
        settle: false,
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.byKey(const ValueKey('play-while-waiting')));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byKey(const ValueKey('waiting-game')), findsOneWidget);

      packs.wait!.complete();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      // Downloaded: the game says so; nothing plays until it is left.
      expect(find.text('Đã tải xong bài nghe!'), findsOneWidget);
      expect(clips.played, isEmpty);
      await tester.tap(find.byKey(const ValueKey('tic-continue')));
      await tester.pumpAndSettle();
      expect(find.text('1/2'), findsOneWidget);
      expect(clips.played, hasLength(1));
    },
  );

  testWidgets('a short download offers no game', (tester) async {
    final packs = _Packs()..wait = Completer();
    await mount(
      tester,
      fresh(auth: signedIn(), recordedStore: _Store(), recordedPacks: packs),
      const DictationScreen(title: 'Conversation 2', recorded: _lesson),
      settle: false,
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.byKey(const ValueKey('dictation-downloading')), findsOneWidget);
    expect(find.byKey(const ValueKey('play-while-waiting')), findsNothing);
    packs.wait!.complete();
    await tester.pumpAndSettle();
  });

  testWidgets('a lesson whose audio can\'t be fetched offers to try again', (
    tester,
  ) async {
    final packs = _Packs()..fail = true;
    final state = fresh(
      auth: signedIn(),
      recordedStore: _Store(),
      recordedPacks: packs,
    );
    await mount(
      tester,
      state,
      const DictationScreen(title: 'Conversation 2', recorded: _lesson),
    );
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('dictation-audio-failed')),
      findsOneWidget,
    );
    packs.fail = false;
    await tester.tap(find.byKey(const ValueKey('dictation-audio-retry')));
    await tester.pumpAndSettle();
    expect(find.text('1/2'), findsOneWidget);
  });

  testWidgets('without a recorded pack the home shows no recorded courses', (
    tester,
  ) async {
    await mount(
      tester,
      fresh()..listenTab = 1,
      const ListeningScreen(),
      size: const Size(393, 1400),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('dictation-course-toeic')), findsNothing);
    expect(find.byKey(const ValueKey('dictation-level-A1')), findsOneWidget);
  });

  testWidgets('a recorded lesson can be shadowed: said along with the voice, '
      'scored with its pace, without moving dictation\'s place', (
    tester,
  ) async {
    final clips = SilentClipPlayer();
    final speech = SilentSpeech(
      takes: [
        const SpeechTake(
          'hi Amanda',
          file: '/tmp/a.m4a',
          length: Duration(seconds: 2),
          words: [
            SpokenWord(
              'hi',
              start: Duration(milliseconds: 300),
              end: Duration(milliseconds: 600),
            ),
            SpokenWord(
              'Amanda',
              start: Duration(milliseconds: 600),
              end: Duration(milliseconds: 1350),
            ),
          ],
        ),
      ],
    );
    final state = fresh(
      auth: signedIn(),
      clips: clips,
      speech: speech,
      recordedStore: _Store(),
      recordedPacks: _Packs(),
    );
    state.listenTab = 1;
    await mount(
      tester,
      state,
      const ListeningScreen(),
      size: const Size(393, 1600),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('dictation-course-toeic')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('recorded-shadow')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('dictation-lesson-12')));
    await tester.pumpAndSettle();

    // The sentence is shown, not typed.
    expect(find.byKey(const ValueKey('dictation-text')), findsNothing);
    expect(find.byKey(const ValueKey('shadow-text')), findsOneWidget);
    expect(find.text('Hi Amanda.'), findsOneWidget);
    final played = clips.played.length;
    bool canGoOn() =>
        tester
            .widget<ActionButton>(find.byKey(const ValueKey('dictation-next')))
            .onTap !=
        null;
    // Nothing said yet: the next sentence waits for a scored take.
    expect(canGoOn(), isFalse);

    // Along: recording starts with the phone's echo cancelled, then the
    // sentence plays.
    await tester.tap(find.byKey(const ValueKey('read-aloud-start')));
    await tester.pump();
    expect(speech.echoCancelled.single, isTrue);
    expect(clips.played.length, played + 1);
    // Recording: stop and check first.
    expect(canGoOn(), isFalse);
    await tester.tap(find.byKey(const ValueKey('read-aloud-stop')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Phát âm chuẩn cả câu!'), findsOneWidget);
    // 1,050 ms of original over 1,050 ms said, starting 0.3 s in.
    expect(
      find.text('Tốc độ 100% so với bản gốc · trễ 0.3 giây'),
      findsOneWidget,
    );
    final kept = state.spoken.single;
    expect(kept.source, SpeechSource.shadowing);
    expect(kept.pace, 100);
    expect(kept.lagMs, 300);
    expect(canGoOn(), isTrue);
    // Trying again: locked while recording, open once stopped.
    await tester.tap(find.byKey(const ValueKey('read-aloud-again')));
    await tester.pump();
    await tester.pump();
    expect(canGoOn(), isFalse);
    await tester.tap(find.byKey(const ValueKey('read-aloud-stop')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(canGoOn(), isTrue);

    // Dictation's place in the lesson is left alone.
    await tester.tap(find.byKey(const ValueKey('dictation-next')));
    await tester.pumpAndSettle();
    expect((await state.recordedProgress())[12], isNull);
  });
}
