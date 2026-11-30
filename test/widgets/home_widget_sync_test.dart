import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/l10n/l10n.dart';
import 'package:hifive/state/state.dart';
import 'package:hifive/widgets/home_widget_sync.dart';

import '../helpers.dart';

void main() {
  final t = lookupAppLocalizations(const Locale('vi'));

  test('the widget gets the words due now and through the next day', () {
    final now = DateTime(2026, 11, 20, 9, 30);
    final state = createAppState(
      store: MemoryRecordStore(),
      feedback: SilentFeedback(),
      now: () => now,
    );
    final word = state.decks.first.words.first;
    state.rate(word, 2);
    final due = word.due!;

    final data = todayWidgetData(state, t);
    final points = (data['points']! as List).cast<Map<String, Object?>>();
    expect(points, hasLength(25));
    expect(points.first['at'], now.millisecondsSinceEpoch);
    expect(points.first['due'], 0);
    // On the hour from 10:00, and the word counts from its due time on.
    expect(points[1]['at'], DateTime(2026, 11, 20, 10).millisecondsSinceEpoch);
    for (final p in points.skip(1)) {
      final at = DateTime.fromMillisecondsSinceEpoch(p['at']! as int);
      expect(p['due'], at.isBefore(due) ? 0 : 1, reason: '$at');
    }
    // Today's new words count until the study day ends at 04:00.
    expect(data['fresh'], state.today.fresh.length);
    expect(
      data['freshUntil'],
      DateTime(2026, 11, 21, 4).millisecondsSinceEpoch,
    );
    final labels = data['labels']! as Map<String, Object?>;
    expect(labels['title'], 'Ôn hôm nay');
    expect(labels['due'], 'từ cần ôn');
    expect(labels['tree'], 'Cây học · 1/10 lượt tưới');
    expect(data['growing'], 1);
  });

  testWidgets('the widget is sent once things settle, and only on a change', (
    tester,
  ) async {
    const channel = MethodChannel('hifive/widget');
    final sent = <Map<Object?, Object?>>[];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          sent.add(call.arguments as Map<Object?, Object?>);
          return null;
        });
    addTearDown(
      () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null),
    );
    final state = fresh(auth: signedIn());
    await mount(tester, state, const HomeWidgetSync(child: SizedBox()));
    Future<void> settle() async {
      await tester.pump(const Duration(seconds: 4));
      // Drawing the tree's picture is real work.
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 300)),
      );
      await tester.pump();
    }

    await settle();
    expect(sent, hasLength(1));
    expect(sent.single['tree'], isA<Uint8List>());
    final data = jsonDecode(sent.single['json']! as String) as Map;
    expect(data['streak'], 0);

    // Nothing changed: nothing sent.
    state.notifyListeners();
    await settle();
    expect(sent, hasLength(1));

    // The learner changed their tree: a new picture goes too.
    state.setStudySpecies('pine');
    await settle();
    expect(sent, hasLength(2));
    expect(sent.last['tree'], isA<Uint8List>());
  });
}
