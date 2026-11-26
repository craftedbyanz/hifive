import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/core/services/text_scan.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/features/flashcards/flashcards.dart';
import 'package:hifive/state/state.dart';

import '../../domain/dictionary/lookup_test.dart' show packBytes, packInfo;
import '../../helpers.dart';

/// A line as Vision answers it, with its words spread evenly over [box].
Map<String, Object?> visionLine(String text, Rect box) {
  final words = <Map<String, Object?>>[];
  for (final m in RegExp(r"[A-Za-z']+").allMatches(text)) {
    final x = box.left + box.width * m.start / text.length;
    final w = box.width * (m.end - m.start) / text.length;
    words.add({
      'text': m.group(0),
      'start': m.start,
      'box': [x, box.top, w, box.height],
    });
  }
  return {
    'text': text,
    'box': [box.left, box.top, box.width, box.height],
    'words': words,
  };
}

void main() {
  late Directory dir;
  setUpAll(() async {
    await loadAppFonts();
    dir = Directory.systemTemp.createTempSync('hifive-scan-ui');
    await SqliteDictionaryStore(dir.path).install(packInfo(), packBytes());
  });
  tearDownAll(() => dir.deleteSync(recursive: true));

  const channel = MethodChannel('hifive/scan');
  late List<MethodCall> calls;
  var liveState = 'unsupported';
  Object? recognized;

  setUp(() {
    TextScan.debugEnabled = true;
    calls = [];
    liveState = 'unsupported';
    recognized = [
      visionLine(
        'We went out. I met her at the',
        const Rect.fromLTWH(.1, .3, .8, .05),
      ),
      visionLine(
        'bank yesterday and we had to give',
        const Rect.fromLTWH(.1, .36, .8, .05),
      ),
      visionLine('up the plan.', const Rect.fromLTWH(.1, .42, .3, .05)),
    ];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return switch (call.method) {
            'liveState' => liveState,
            'pick' || 'capture' => {
              'path': '${dir.path}/missing.jpg',
              'width': 1000.0,
              'height': 1000.0,
            },
            'recognize' =>
              recognized is Exception
                  ? throw PlatformException(code: 'failed')
                  : recognized,
            _ => null,
          };
        });
  });
  tearDown(() {
    TextScan.debugEnabled = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  Future<AppState> withPack(WidgetTester tester) async {
    final state = fresh(dictionaryStore: SqliteDictionaryStore(dir.path));
    await tester.runAsync(state.load);
    return state;
  }

  /// Where the point at [x], [y] (0–1) of the 1000 × 1000 photo is on
  /// screen while no panel is open.
  Offset onPhoto(WidgetTester tester, double x, double y) {
    final area = tester.getRect(find.byKey(const ValueKey('scan-photo')));
    final side = area.width < area.height ? area.width : area.height;
    final image = Rect.fromCenter(
      center: area.center,
      width: side,
      height: side,
    );
    return Offset(image.left + x * side, image.top + y * side);
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 6; i++) {
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  Future<void> openPhoto(WidgetTester tester) async {
    await tester.tap(find.byKey(const ValueKey('dict-scan')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Chọn ảnh'));
    await settle(tester);
    expect(find.byType(ScanPhotoScreen), findsOneWidget);
  }

  test('lines join into paragraphs, and hyphenated words are joined back', () {
    const lines = [
      ScanLine('The infor-', Rect.fromLTWH(.1, .1, .5, .05), [
        ScanWord('The', 0, Rect.fromLTWH(.1, .1, .1, .05)),
        ScanWord('infor', 4, Rect.fromLTWH(.25, .1, .3, .05)),
      ]),
      ScanLine('mation is here. 42', Rect.fromLTWH(.1, .16, .5, .05), [
        // Vision gave every word the whole line's box.
        ScanWord('mation', 0, Rect.fromLTWH(.1, .16, .5, .05)),
        ScanWord('is', 7, Rect.fromLTWH(.1, .16, .5, .05)),
        ScanWord('here', 10, Rect.fromLTWH(.1, .16, .5, .05)),
        ScanWord('42', 16, Rect.fromLTWH(.1, .16, .5, .05)),
      ]),
      ScanLine('Far away', Rect.fromLTWH(.1, .8, .5, .05), [
        ScanWord('Far', 0, Rect.fromLTWH(.1, .8, .2, .05)),
        ScanWord('away', 4, Rect.fromLTWH(.3, .8, .3, .05)),
      ]),
    ];
    final (tokens, blocks) = scanTokens(lines);
    expect(blocks, ['The information is here. 42', 'Far away']);
    expect(tokens.map((t) => t.text), [
      'The',
      'infor',
      'mation',
      'is',
      'here',
      'Far',
      'away',
    ]);
    final here = tokens[4];
    expect(blocks[0].substring(here.start, here.end), 'here');
    // Spread by letters instead of the whole line.
    expect(here.box.left, closeTo(.1 + .5 * 10 / 18, 1e-9));
    expect(here.box.width, closeTo(.5 * 4 / 18, 1e-9));
    expect(tokens[5].block, 1);
  });

  testWidgets(
    'tapping a word in a photo shows its meaning, and + saves it with the '
    'sentence it was in',
    (tester) async {
      final state = await withPack(tester);
      await mount(tester, state, const DictionaryScreen());
      await openPhoto(tester);
      expect(calls.firstWhere((c) => c.method == 'pick').arguments, {
        'source': 'library',
      });
      expect(
        find.text('Chạm vào một từ để tra. Giữ rồi kéo để chọn cả cụm.'),
        findsOneWidget,
      );

      // "bank" starts the second line.
      await tester.tapAt(onPhoto(tester, .1 + .8 * 2 / 33, .385));
      await settle(tester);
      expect(find.byKey(const ValueKey('scan-panel')), findsOneWidget);
      expect(find.byKey(const ValueKey('scan-query')), findsOneWidget);
      expect(
        tester.widget<Text>(find.byKey(const ValueKey('scan-query'))).data,
        'bank',
      );
      expect(find.textContaining('ngân hàng, nhà băng'), findsOneWidget);
      expect(
        find.text(
          '“I met her at the bank yesterday and we had to give up '
          'the plan.”',
        ),
        findsOneWidget,
      );

      await tester.tap(
        find
            .byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  (w.key! as ValueKey<String>).value.startsWith('dict-add-'),
            )
            .first,
      );
      await settle(tester);
      final saved = state.decks.firstWhere((d) => d.id == 'saved');
      expect(saved.words.single.word, 'bank');
      expect(
        saved.words.single.example,
        'I met her at the bank yesterday and we had to give up the plan.',
      );

      await tester.tap(find.byKey(const ValueKey('scan-back')));
      await tester.pumpAndSettle();
      // What the scan added counts in the dictionary.
      expect(find.text('Đã thêm 1'), findsOneWidget);
    },
  );

  testWidgets('holding and dragging across words looks up the phrase', (
    tester,
  ) async {
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await openPhoto(tester);

    // "give" ends the second line, "up" starts the third.
    final give = onPhoto(tester, .1 + .8 * 31 / 33, .385);
    final up = onPhoto(tester, .1 + .3 * 1 / 12, .445);
    final gesture = await tester.startGesture(give);
    await tester.pump(const Duration(milliseconds: 600));
    await gesture.moveTo(up);
    await tester.pump();
    await gesture.up();
    await settle(tester);
    expect(
      tester.widget<Text>(find.byKey(const ValueKey('scan-query'))).data,
      'give up',
    );
    expect(find.text('give up'), findsWidgets);
  });

  testWidgets('a photo without text says so and goes back to take another', (
    tester,
  ) async {
    recognized = const <Object>[];
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await openPhoto(tester);
    expect(find.text('Không thấy chữ tiếng Anh nào'), findsOneWidget);
    await tester.tap(find.text('Chụp lại'));
    await tester.pumpAndSettle();
    expect(find.byType(ScanPhotoScreen), findsNothing);
  });

  testWidgets('a photo that cannot be read offers to try again', (
    tester,
  ) async {
    recognized = Exception();
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    await openPhoto(tester);
    expect(find.text('Không đọc được ảnh này'), findsOneWidget);
    recognized = [visionLine('hello', const Rect.fromLTWH(.2, .2, .2, .05))];
    await tester.tap(find.text('Thử lại'));
    await settle(tester);
    expect(find.text('Không đọc được ảnh này'), findsNothing);
    expect(calls.where((c) => c.method == 'recognize'), hasLength(2));
  });

  testWidgets(
    'without the live camera the menu takes a photo; a refused camera '
    'offers Settings',
    (tester) async {
      final state = await withPack(tester);
      await mount(tester, state, const DictionaryScreen());
      await tester.tap(find.byKey(const ValueKey('dict-scan')));
      await tester.pumpAndSettle();
      expect(find.text('Chụp ảnh'), findsOneWidget);
      expect(find.text('Cho phép dùng camera'), findsNothing);
      await tester.tap(find.text('Chụp ảnh'));
      await settle(tester);
      expect(calls.firstWhere((c) => c.method == 'pick').arguments, {
        'source': 'camera',
      });
      await tester.tap(find.byKey(const ValueKey('scan-back')));
      await tester.pumpAndSettle();

      liveState = 'denied';
      await tester.tap(find.byKey(const ValueKey('dict-scan')));
      await tester.pumpAndSettle();
      expect(find.text('Chụp ảnh'), findsNothing);
      expect(find.text('Chọn ảnh'), findsOneWidget);
      expect(find.text('Cho phép dùng camera'), findsOneWidget);
    },
  );

  testWidgets(
    'in the live camera, tapped text lists its words to look one up, and '
    'the shutter opens the frame as a photo',
    (tester) async {
      liveState = 'ready';
      final state = await withPack(tester);
      await mount(tester, state, const DictionaryScreen());
      await tester.tap(find.byKey(const ValueKey('dict-scan')));
      await tester.pumpAndSettle();
      expect(find.byType(ScanCameraScreen), findsOneWidget);

      await tester.binding.defaultBinaryMessenger.handlePlatformMessage(
        'hifive/scan',
        const StandardMethodCodec().encodeMethodCall(
          const MethodCall('liveTapped', 'Open a bank  account'),
        ),
        (_) {},
      );
      await tester.pumpAndSettle();
      expect(find.text('Chạm vào từ cần tra'), findsOneWidget);
      expect(find.text('account'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('scan-word-7')));
      await settle(tester);
      expect(
        tester.widget<Text>(find.byKey(const ValueKey('scan-query'))).data,
        'bank',
      );
      expect(find.textContaining('ngân hàng, nhà băng'), findsOneWidget);
      await tester.tap(
        find
            .byWidgetPredicate(
              (w) =>
                  w.key is ValueKey<String> &&
                  (w.key! as ValueKey<String>).value.startsWith('dict-add-'),
            )
            .first,
      );
      await settle(tester);
      final saved = state.decks.firstWhere((d) => d.id == 'saved');
      expect(saved.words.single.example, 'Open a bank account');

      await tester.tap(find.byKey(const ValueKey('scan-panel-close')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('scan-capture')));
      await settle(tester);
      expect(find.byType(ScanPhotoScreen), findsOneWidget);
      expect(
        calls.map((c) => c.method),
        containsAllInOrder(['capture', 'livePause', 'recognize']),
      );
      await tester.tap(find.byKey(const ValueKey('scan-back')));
      await settle(tester);
      expect(calls.last.method, 'liveResume');
    },
  );

  testWidgets('the scan is offered only where it can run', (tester) async {
    TextScan.debugEnabled = false;
    final state = await withPack(tester);
    await mount(tester, state, const DictionaryScreen());
    expect(find.byKey(const ValueKey('dict-scan')), findsNothing);
  });
}
