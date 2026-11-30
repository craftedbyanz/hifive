import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/app/app.dart';
import 'package:hifive/data/data.dart';
import 'package:hifive/features/profile/profile.dart';
import 'package:hifive/state/state.dart';
import 'package:hifive/widgets/common.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  test('only an unlocked plant can be the picture, and it is kept', () async {
    final store = MemoryRecordStore();
    AppState make() => createAppState(
      store: store,
      feedback: SilentFeedback(),
      now: () => DateTime(2026, 11, 30, 9),
    );
    final state = make();
    await state.load();
    expect(state.avatar, '');
    // The cherry needs fifty words remembered.
    expect(state.setAvatar('cherry'), isFalse);
    expect(state.avatar, '');
    expect(state.setAvatar('pine'), isTrue);
    await state.flush();
    final again = make();
    await again.load();
    expect(again.avatar, 'pine');
    expect(again.setAvatar(''), isTrue);
    expect(again.avatar, '');
  });

  testWidgets('the edit page picks a garden plant as the picture', (
    tester,
  ) async {
    final state = fresh();
    await mount(tester, state, const EditProfileScreen());
    await tester.tap(find.byKey(const ValueKey('edit-avatar')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('avatar-sheet')), findsOneWidget);

    // Locked: says how to get it, and changes nothing.
    await tester.tap(find.byKey(const ValueKey('avatar-cherry')));
    await tester.pump();
    expect(
      find.text('Mở khoá cây này trong Vườn để dùng làm ảnh đại diện.'),
      findsOneWidget,
    );
    expect(state.avatar, '');
    await tester.pumpAndSettle(const Duration(seconds: 3));

    await tester.tap(find.byKey(const ValueKey('avatar-pine')));
    await tester.pumpAndSettle();
    expect(state.avatar, 'pine');
    expect(find.byKey(const ValueKey('avatar-sheet')), findsNothing);
    expect(
      tester
          .widget<ProfileAvatar>(
            find.descendant(
              of: find.byKey(const ValueKey('edit-avatar')),
              matching: find.byType(ProfileAvatar),
            ),
          )
          .species,
      'pine',
    );
  });
}
