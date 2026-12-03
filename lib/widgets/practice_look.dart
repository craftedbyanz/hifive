import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../core/design/design.dart';
import '../l10n/l10n.dart';

/// The cards of Home's "Chế độ học tập", in order: the practices that run
/// on real content (docs/learning-methods-plan.md). Writing, grammar and
/// conversation ([StudyMode]) come back here when their content is real.
/// Not stored: the order is fixed.
enum HomePractice { listen, shadow, talk, read, combine }

/// How each practice card looks and reads. It sits in widgets, beside
/// [StudyModeLook], so Home and the appearance preview share it.
extension HomePracticeLook on HomePractice {
  Color get color => switch (this) {
    HomePractice.listen => Palette.practiceListen,
    HomePractice.shadow => D.blue,
    HomePractice.talk => Palette.practiceTalk,
    HomePractice.read => Palette.practiceRead,
    HomePractice.combine => D.violet,
  };

  IconData get icon => switch (this) {
    HomePractice.listen => CupertinoIcons.headphones,
    HomePractice.shadow => CupertinoIcons.waveform,
    HomePractice.talk => CupertinoIcons.mic_fill,
    HomePractice.read => CupertinoIcons.book_fill,
    HomePractice.combine => CupertinoIcons.link,
  };

  /// Card fill and ink per appearance: Mono pale grey with slate ink,
  /// Minimal white with ink, Regular and Glass the practice's colour.
  (Color, Color) cardLook(String appearance) => switch (appearance) {
    'Mono' => (Palette.monoCard, Palette.monoInk),
    'Minimal' => (Colors.white, D.ink),
    _ => (color, Colors.white),
  };

  String title(BuildContext context) {
    final t = context.t;
    return switch (this) {
      HomePractice.listen => t.practiceListenTitle,
      HomePractice.shadow => t.practiceShadowTitle,
      HomePractice.talk => t.practiceTalkTitle,
      HomePractice.read => t.practiceReadTitle,
      HomePractice.combine => t.practiceCombineTitle,
    };
  }

  String category(BuildContext context) {
    final t = context.t;
    return switch (this) {
      HomePractice.listen => t.practiceListenTag,
      HomePractice.shadow => t.practiceShadowTag,
      HomePractice.talk => t.practiceTalkTag,
      HomePractice.read => t.practiceReadTag,
      HomePractice.combine => t.practiceCombineTag,
    };
  }

  String blurb(BuildContext context) {
    final t = context.t;
    return switch (this) {
      HomePractice.listen => t.practiceListenBlurb,
      HomePractice.shadow => t.practiceShadowBlurb,
      HomePractice.talk => t.practiceTalkBlurb,
      HomePractice.read => t.practiceReadBlurb,
      HomePractice.combine => t.practiceCombineBlurb,
    };
  }
}
