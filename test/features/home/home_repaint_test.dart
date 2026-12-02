import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifive/features/home/home.dart';

import '../../helpers.dart';

void main() {
  setUpAll(loadAppFonts);

  testWidgets('the ambient orb sways without painting the words beside it', (
    tester,
  ) async {
    await mount(tester, fresh(), const HomeScreen(), settle: false);
    await tester.pump(const Duration(seconds: 1));

    final label = tester.renderObject(find.text('Để AI gợi ý cho bạn'));
    final orb = tester.renderObject(
      find
          .descendant(
            of: find.byType(AiOrb),
            matching: find.byType(CustomPaint),
          )
          .first,
    );
    var labelPaints = 0, orbPaints = 0;
    debugProfilePaintsEnabled = true;
    debugOnProfilePaint = (o) {
      if (identical(o, label)) labelPaints++;
      if (identical(o, orb)) orbPaints++;
    };
    try {
      for (var i = 0; i < 10; i++) {
        await tester.pump(const Duration(milliseconds: 16));
      }
    } finally {
      debugProfilePaintsEnabled = false;
      debugOnProfilePaint = null;
    }

    // The orb moves on every frame; the link beside it stays as painted.
    expect(orbPaints, greaterThanOrEqualTo(9));
    expect(labelPaints, 0);
  });
}
