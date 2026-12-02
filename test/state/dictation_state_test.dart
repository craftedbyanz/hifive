import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/domain/dictation/dictation.dart';
import 'package:hifive/domain/models/models.dart';
import 'package:hifive/state/state.dart';

import '../domain/dictionary/korean_test.dart'
    show koreanPackBytes, koreanPackInfo;
import '../domain/dictionary/lookup_test.dart' show packBytes, packInfo;

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('hifive-dictation'));
  tearDown(() => dir.deleteSync(recursive: true));

  Future<AppState> withPacks() async {
    final store = SqliteDictionaryStore(dir.path);
    await store.install(packInfo(), packBytes());
    await store.install(koreanPackInfo(), koreanPackBytes());
    final state = createAppState(
      store: MemoryRecordStore(),
      dictionaryStore: store,
      feedback: SilentFeedback(),
      now: () => DateTime(2026, 12, 2, 9),
    );
    await state.load();
    return state;
  }

  test(
    'a lesson takes translated examples of the level, 4 to 16 words',
    () async {
      final state = await withPacks();
      final lesson = await state.dictationLesson(level: 'A1');
      expect(lesson, hasLength(10));
      for (final s in lesson) {
        final n = dictationWords(s.text).length;
        expect(n, inInclusiveRange(4, 16));
        expect(s.meaning, isNotEmpty);
      }
      expect(lesson.map((s) => s.text).toSet(), hasLength(10));
      final food = await state.dictationLesson(topic: 'food');
      expect(food, isNotEmpty);
    },
  );

  test('Korean lessons follow the study language and its levels', () async {
    final state = await withPacks();
    state.level = 'B1';
    state.setLanguage(Language.korean);
    for (var i = 0; i < 500 && state.dictionaryPair != 'ko-vi'; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
    expect(state.dictationLevels, ['beginner', 'intermediate', 'advanced']);
    expect(state.dictationLevel, 'intermediate');
    final lesson = await state.dictationLesson(level: 'beginner');
    expect(lesson, isNotEmpty);
    expect(lesson.first.text, matches(RegExp('[가-힣]')));
  });

  test('time spent counts as listening, but is no episode', () async {
    final state = await withPacks();
    expect(state.listenedToday, 0);
    state.dictated(45);
    state.dictated(30);
    expect(state.listenedToday, 75);
    expect(state.studyDays, contains('2026-12-02'));
    expect(state.listenSessionLog, isEmpty);
  });
}
