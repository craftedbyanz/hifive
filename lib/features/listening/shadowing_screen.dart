import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../l10n/l10n.dart';
import '../../widgets/common.dart';
import 'dictation_recorded_screen.dart';

/// "Nói theo" from Home's practice cards: the recorded courses, each
/// opening in shadowing (docs/dictation-plan.md, step 2).
class ShadowingScreen extends StatelessWidget {
  const ShadowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return AppPage(
      title: t.practiceShadowTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('shadowing-home'),
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          Text(
            t.shadowingIntro,
            style: D.text(14, color: D.secondary, height: 1.45),
          ),
          const SizedBox(height: 16),
          const RecordedCourses(shadowing: true),
        ],
      ),
    );
  }
}
