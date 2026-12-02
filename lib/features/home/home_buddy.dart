import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/coach/coach.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../flashcards/flashcards.dart';
import '../journal/journal.dart';
import '../listening/listening.dart';

/// The study buddy on Home (docs/coach-plan.md): a small round friend who
/// knows what the learner did today and says what to do next, with the
/// day's three tasks under it. It bobs and blinks with Home's ambient
/// motion; each new suggestion makes it hop and its words type out; with
/// everything done it beams and sparkles; late at night it is sleepy.
/// "Để sau" moves to the next suggestion.
class HomeBuddyCard extends StatefulWidget {
  final Animation<double> ambient;
  const HomeBuddyCard({super.key, required this.ambient});

  @override
  State<HomeBuddyCard> createState() => _HomeBuddyCardState();
}

class _HomeBuddyCardState extends State<HomeBuddyCard>
    with TickerProviderStateMixin {
  /// The hop and the bubble coming in, for each new suggestion.
  late final _enter = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );

  /// The words typing out, at about 26 ms a letter.
  late final _type = AnimationController(vsync: this);

  /// Sparkles flying out when everything is done.
  late final _burst = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  /// Which suggestion of today's is shown; "Để sau" moves it on.
  var _index = 0;

  /// The suggestion last played in, to replay on a change.
  String? _shown;

  @override
  void dispose() {
    _enter.dispose();
    _type.dispose();
    _burst.dispose();
    super.dispose();
  }

  /// Plays [nudge] in: the buddy hops, the bubble comes, the words type.
  void _play(String id, String text, CoachMood mood) {
    if (_shown == id) return;
    _shown = id;
    if (MediaQuery.disableAnimationsOf(context)) {
      _enter.value = 1;
      _type.value = 1;
      return;
    }
    _type.duration = Duration(
      milliseconds: (text.length * 26).clamp(450, 1700),
    );
    _enter.forward(from: 0);
    _type.forward(from: 0);
    if (mood == CoachMood.party) _burst.forward(from: 0);
  }

  void _later(int count) {
    AppScope.read(context).feedback.tap();
    setState(() => _index = (_index + 1) % count);
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final day = state.coach;
    final nudge = day.nudges[_index % day.nudges.length];
    final text = _say(t, nudge);
    final id = '${nudge.kind.name}:${nudge.count}:$_index';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _play(id, text, nudge.mood);
    });
    final action = _action(t, nudge);
    return Container(
      key: const ValueKey('home-buddy'),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: D.shadow,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox.square(
                dimension: 68,
                child: AnimatedBuilder(
                  animation: Listenable.merge([widget.ambient, _enter, _burst]),
                  builder: (_, _) => CustomPaint(
                    key: ValueKey('home-buddy-${nudge.mood.name}'),
                    painter: BuddyPainter(
                      phase: widget.ambient.value,
                      hop: _enter.value,
                      burst: _burst.value,
                      mood: nudge.mood,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AnimatedBuilder(
                  animation: Listenable.merge([_enter, _type]),
                  builder: (_, _) {
                    final e = Curves.easeOutCubic.transform(
                      (_enter.value * 1.6).clamp(0, 1),
                    );
                    return Opacity(
                      opacity: e,
                      child: Transform.translate(
                        offset: Offset(-10 * (1 - e), 0),
                        child: _Bubble(
                          title: t.coachTitle,
                          text: text,
                          shown: (text.length * _type.value).round(),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (final (i, task) in CoachTask.values.indexed) ...[
                if (i > 0) const SizedBox(width: 6),
                Expanded(
                  child: _TaskChip(
                    task: task,
                    done: day.done.contains(task),
                    onTap: () => _open(context, task),
                  ),
                ),
              ],
            ],
          ),
          if (action != null || day.nudges.length > 1) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                if (action case (final label, final icon, final go)?)
                  Expanded(
                    child: PressFade(
                      key: const ValueKey('home-buddy-action'),
                      onTap: go,
                      child: Container(
                        height: 44,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: D.ink,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, size: 17, color: Colors.white),
                            const SizedBox(width: 7),
                            Flexible(
                              child: Text(
                                label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: D.text(
                                  14.5,
                                  weight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                else
                  const Spacer(),
                if (day.nudges.length > 1) ...[
                  const SizedBox(width: 8),
                  PressFade(
                    key: const ValueKey('home-buddy-later'),
                    onTap: () => _later(day.nudges.length),
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: D.background,
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: D.line),
                      ),
                      child: Text(
                        t.coachLater,
                        style: D.text(
                          14,
                          weight: FontWeight.w600,
                          color: D.secondary,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// What the buddy says for [n].
  String _say(AppLocalizations t, CoachNudge n) => switch (n.kind) {
    CoachKind.review =>
      n.mood == CoachMood.nudge
          ? t.coachReviewEvening(n.count, n.minutes)
          : t.coachReview(n.count, n.minutes),
    CoachKind.newWords => t.coachNewWords(n.count),
    CoachKind.listen => t.coachListen,
    CoachKind.journal =>
      n.mood == CoachMood.nudge ? t.coachJournalEvening : t.coachJournal,
    CoachKind.checkJournal => t.coachCheckJournal,
    CoachKind.keepStreak => t.coachKeepStreak(n.count),
    CoachKind.allDone => t.coachAllDone,
    CoachKind.rest => t.coachRest,
  };

  /// The button for [n]: its label, icon and what it opens; none for a
  /// party or a good night.
  (String, IconData, VoidCallback)? _action(AppLocalizations t, CoachNudge n) =>
      switch (n.kind) {
        CoachKind.review => (
          t.coachActionReview(n.count),
          CupertinoIcons.square_stack_3d_up_fill,
          () => openTodayReview(context),
        ),
        CoachKind.newWords => (
          t.coachActionLearn,
          CupertinoIcons.sparkles,
          () => openTodayReview(context),
        ),
        CoachKind.keepStreak => (
          t.coachActionStreak,
          CupertinoIcons.flame_fill,
          () => openTodayReview(context),
        ),
        CoachKind.listen => (
          t.coachActionListen,
          CupertinoIcons.headphones,
          () => _open(context, CoachTask.listen),
        ),
        CoachKind.journal => (
          t.coachActionJournal,
          CupertinoIcons.pencil,
          () => _open(context, CoachTask.journal),
        ),
        CoachKind.checkJournal => (
          t.coachActionCheck,
          CupertinoIcons.checkmark_seal,
          () => _open(context, CoachTask.journal),
        ),
        CoachKind.allDone || CoachKind.rest => null,
      };

  void _open(BuildContext context, CoachTask task) {
    final state = AppScope.read(context);
    switch (task) {
      case CoachTask.vocab:
        openTodayReview(context);
      case CoachTask.listen:
        go<void>(context, const ListeningScreen());
      case CoachTask.journal:
        go<void>(
          context,
          JournalEntryScreen(day: AppState.dayKey(state.now())),
        );
    }
  }
}

/// The buddy's words in a bubble pointing at it, [shown] letters typed. The
/// whole text is laid out unseen beneath, so the bubble keeps its size
/// while the words come.
class _Bubble extends StatelessWidget {
  final String title, text;
  final int shown;
  const _Bubble({required this.title, required this.text, required this.shown});

  @override
  Widget build(BuildContext context) {
    final style = D.text(15, weight: FontWeight.w600, height: 1.38);
    return CustomPaint(
      painter: const _BubbleTail(),
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
        decoration: BoxDecoration(
          color: Palette.settingsPage,
          borderRadius: BorderRadius.circular(18),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: CapsLabel.smallStyle.copyWith(color: D.violet)),
            const SizedBox(height: 4),
            Stack(
              children: [
                Opacity(opacity: 0, child: Text(text, style: style)),
                Text(
                  text.substring(0, shown.clamp(0, text.length)),
                  key: const ValueKey('home-buddy-text'),
                  style: style,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// The bubble's little tail toward the buddy, on its left.
class _BubbleTail extends CustomPainter {
  const _BubbleTail();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 22)
      ..quadraticBezierTo(-4, 30, -9, 33)
      ..quadraticBezierTo(0, 34, 6, 30)
      ..close();
    canvas.drawPath(path, Paint()..color = Palette.settingsPage);
  }

  @override
  bool shouldRepaint(_BubbleTail old) => false;
}

/// One of the day's tasks: a tick once done, its icon before.
class _TaskChip extends StatelessWidget {
  final CoachTask task;
  final bool done;
  final VoidCallback onTap;
  const _TaskChip({
    required this.task,
    required this.done,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final (label, icon) = switch (task) {
      CoachTask.vocab => (t.coachTaskVocab, CupertinoIcons.square_stack_3d_up),
      CoachTask.listen => (t.coachTaskListen, CupertinoIcons.headphones),
      CoachTask.journal => (t.coachTaskJournal, CupertinoIcons.book),
    };
    return PressFade(
      key: ValueKey('home-buddy-task-${task.name}'),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: done ? D.green.withValues(alpha: .1) : D.background,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(
            color: done ? D.green.withValues(alpha: .35) : D.line,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, a) => ScaleTransition(
                scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
                child: child,
              ),
              child: Icon(
                done ? CupertinoIcons.checkmark_circle_fill : icon,
                key: ValueKey(done),
                size: 15,
                color: done ? D.green : D.secondary,
              ),
            ),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: D.text(
                  12.5,
                  weight: FontWeight.w700,
                  color: done ? D.green : D.secondary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The buddy: a round blue-violet friend with big eyes and rosy cheeks.
/// [phase] (0–1, Home's ambient loop) bobs it, blinks it once a loop and
/// moves its eyes; [hop] (0–1) is the jump of a new suggestion; [burst]
/// (0–1) the sparkles of a finished day. Its [mood] sets the face: a smile,
/// an encouraging "o", a beam, or sleepy shut eyes with a floating "z".
class BuddyPainter extends CustomPainter {
  final double phase, hop, burst;
  final CoachMood mood;
  const BuddyPainter({
    required this.phase,
    required this.hop,
    required this.burst,
    required this.mood,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final loop = phase * 2 * math.pi;
    // The hop: up and back with a squash on landing.
    final h = Curves.easeOut.transform(hop.clamp(0, 1));
    final jump = hop <= 0 || hop >= 1 ? 0.0 : math.sin(h * math.pi) * w * .14;
    final squash = hop <= 0 || hop >= 1
        ? 0.0
        : math.max(0, math.sin((h - .7) / .3 * math.pi)) * .08;
    final bob = math.sin(loop) * w * .03;
    final r = w * .4;
    final center = Offset(w / 2, w * .52 - jump + bob);

    // Shadow on the ground, smaller as it rises.
    final ground = 1 - jump / (w * .2);
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w / 2, w * .96),
        width: r * 1.4 * ground,
        height: r * .22 * ground,
      ),
      Paint()..color = D.ink.withValues(alpha: .08),
    );

    canvas.save();
    canvas.translate(center.dx, center.dy + r);
    canvas.scale(1 + squash, 1 - squash);
    canvas.translate(-center.dx, -center.dy - r);

    final body = Rect.fromCircle(center: center, radius: r);
    canvas.drawOval(
      body,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Palette.buddyTop, D.violet],
        ).createShader(body),
    );
    // A soft shine on the top left.
    canvas.drawOval(
      Rect.fromCenter(
        center: center + Offset(-r * .42, -r * .5),
        width: r * .5,
        height: r * .3,
      ),
      Paint()..color = Colors.white.withValues(alpha: .35),
    );

    // Cheeks.
    final cheek = Paint()..color = Palette.buddyCheek.withValues(alpha: .55);
    canvas.drawCircle(center + Offset(-r * .55, r * .2), r * .13, cheek);
    canvas.drawCircle(center + Offset(r * .55, r * .2), r * .13, cheek);

    final eyeY = center.dy - r * .08;
    final ink = Paint()..color = D.ink;
    if (mood == CoachMood.sleepy) {
      final lid = Paint()
        ..color = D.ink
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * .035
        ..strokeCap = StrokeCap.round;
      for (final dx in [-r * .36, r * .36]) {
        canvas.drawArc(
          Rect.fromCenter(
            center: Offset(center.dx + dx, eyeY),
            width: r * .34,
            height: r * .22,
          ),
          .2,
          math.pi - .4,
          false,
          lid,
        );
      }
      // A "z" drifting up and fading.
      final z = phase;
      final tp = TextPainter(
        text: TextSpan(
          text: 'z',
          style: D.text(
            w * .2,
            weight: FontWeight.w800,
            color: D.violet.withValues(alpha: 1 - z),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        center + Offset(r * .7 + z * r * .2, -r * 1.05 - z * r * .5),
      );
    } else {
      // Blink once a loop; the eyes wander slowly.
      final b = ((phase - .72) / .06).clamp(0.0, 2.0);
      final blink = b <= 0 || b >= 2 ? 0.0 : 1 - (b - 1).abs();
      final look = Offset(math.sin(loop) * r * .06, math.cos(loop) * r * .03);
      final big = mood == CoachMood.party ? 1.08 : 1.0;
      for (final dx in [-r * .36, r * .36]) {
        final eye = Offset(center.dx + dx, eyeY);
        canvas.drawOval(
          Rect.fromCenter(
            center: eye,
            width: r * .36 * big,
            height: r * .44 * big * (1 - .9 * blink),
          ),
          Paint()..color = Colors.white,
        );
        if (blink < .6) {
          canvas.drawCircle(eye + look, r * .12 * big, ink);
          canvas.drawCircle(
            eye + look + Offset(-r * .04, -r * .05),
            r * .04,
            Paint()..color = Colors.white,
          );
        }
      }
    }

    // The mouth.
    final mouthY = center.dy + r * .34;
    final stroke = Paint()
      ..color = D.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * .035
      ..strokeCap = StrokeCap.round;
    switch (mood) {
      case CoachMood.happy:
        canvas.drawArc(
          Rect.fromCenter(
            center: Offset(center.dx, mouthY - r * .08),
            width: r * .42,
            height: r * .3,
          ),
          .25,
          math.pi - .5,
          false,
          stroke,
        );
      case CoachMood.nudge:
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(center.dx, mouthY),
            width: r * .2,
            height: r * .22,
          ),
          ink,
        );
      case CoachMood.party:
        final mouth = Path()
          ..moveTo(center.dx - r * .26, mouthY - r * .08)
          ..quadraticBezierTo(
            center.dx,
            mouthY + r * .42,
            center.dx + r * .26,
            mouthY - r * .08,
          )
          ..close();
        canvas.drawPath(mouth, ink);
        canvas.drawCircle(
          Offset(center.dx, mouthY + r * .1),
          r * .08,
          Paint()..color = Palette.buddyTongue,
        );
      case CoachMood.sleepy:
        canvas.drawLine(
          Offset(center.dx - r * .1, mouthY),
          Offset(center.dx + r * .1, mouthY),
          stroke,
        );
    }
    canvas.restore();

    // Sparkles flying out of a finished day.
    if (burst > 0 && burst < 1) {
      final e = Curves.easeOutCubic.transform(burst);
      const colors = [D.orange, D.green, Palette.buddySpark, D.blue];
      for (var i = 0; i < 8; i++) {
        final a = i * math.pi / 4 + .3;
        final at = center + Offset(math.cos(a), math.sin(a)) * r * (1 + .9 * e);
        _star(
          canvas,
          at,
          r * .16 * (1 - burst * .6),
          colors[i % colors.length].withValues(alpha: 1 - burst),
        );
      }
    }
  }

  void _star(Canvas canvas, Offset c, double size, Color color) {
    final path = Path();
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4 - math.pi / 2;
      final len = i.isEven ? size : size * .38;
      final p = c + Offset(math.cos(a), math.sin(a)) * len;
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path..close(), Paint()..color = color);
  }

  @override
  bool shouldRepaint(BuddyPainter old) =>
      old.phase != phase ||
      old.hop != hop ||
      old.burst != burst ||
      old.mood != mood;
}
