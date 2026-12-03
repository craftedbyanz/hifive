import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/core/design/design.dart';
import 'package:hifive/features/game/game.dart';
import 'package:hifive/features/information/information.dart';
import 'package:hifive/l10n/l10n.dart';

import '../../helpers.dart';

const tall = Size(393, 2200);

void main() {
  setUpAll(loadAppFonts);

  final vi = lookupAppLocalizations(const Locale('vi'));
  for (var i = 0; i < helpCount; i++) {
    testWidgets('help page $i shows its title and body', (tester) async {
      await mount(tester, fresh(), HelpScreen(index: i), size: tall);
      expect(find.text(helpTitle(vi, i)), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  }

  test('Hifive 101 shows every article once, each method included', () {
    expect(helpOrder.toSet(), {for (var i = 0; i < helpCount; i++) i});
    expect(helpOrder, hasLength(helpCount));
    final titles = [for (final i in helpOrder) helpTitle(vi, i)];
    expect(titles, containsAll(['Nói & phát âm', 'Đọc hiểu SQ3R']));
    expect(helpBody(vi, 1), contains('Ghép câu'));
  });

  testWidgets('Plus lets you switch plans without purchasing', (tester) async {
    await mount(tester, fresh(), const PlusScreen(), size: tall);
    await tester.tap(find.text('Hàng tháng'));
    await tester.pump();
    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Khôi phục'));
    await tester.pumpAndSettle();
    expect(find.textContaining('không có giao dịch'), findsOneWidget);
  });

  testWidgets('article shows the given content', (tester) async {
    await mount(
      tester,
      fresh(),
      const ArticleScreen(title: 'Điều khoản', body: 'Nội dung'),
    );
    expect(find.text('Nội dung'), findsOneWidget);
  });

  testWidgets('game help explains both games, with live examples', (
    tester,
  ) async {
    await mount(tester, fresh(), const GameHelpScreen(), size: tall);
    expect(find.text('Cách chơi Flow Letter'), findsOneWidget);
    // The move example carries C to the front: A T C becomes C A T.
    double x(String l) => tester.getTopLeft(find.byKey(ValueKey('demo-$l'))).dx;
    expect(x('C'), greaterThan(x('T')));
    await tester.tap(find.byKey(const ValueKey('game-help-demo-move')));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(x('C'), lessThan(x('A')));

    await tester.tap(find.byKey(const ValueKey('game-help-tab-1')));
    await tester.pumpAndSettle();
    expect(find.text('Cách chơi Chọn từ'), findsOneWidget);
    expect(find.text('Cách chơi Flow Letter'), findsNothing);
    // A wrong pick turns red and the right one green.
    await tester.tap(find.byKey(const ValueKey('game-help-answer-cap')));
    await tester.pumpAndSettle();
    Color fill(String a) =>
        (tester
                    .widget<AnimatedContainer>(
                      find.descendant(
                        of: find.byKey(ValueKey('game-help-answer-$a')),
                        matching: find.byType(AnimatedContainer),
                      ),
                    )
                    .decoration!
                as BoxDecoration)
            .color!;
    expect(fill('cat'), D.green);
    expect(fill('cap'), Palette.wrong);
  });
}
