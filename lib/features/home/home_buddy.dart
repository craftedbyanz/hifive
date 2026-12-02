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
                dimension: 84,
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

/// Mầm, the buddy: a seed just sprouting. A plump mint mochi bean with a
/// sticker outline and seed speckles, wearing half its seed hull (cracked
/// rim) as a cap, a sprout of two veined leaves, a curl and a pink bud
/// growing through it; shiny teal eyes with lashes, blushing cheeks,
/// little arms and feet.
///
/// [phase] (0–1, Home's ambient loop) bobs it, sways the leaves and the
/// hull, and blinks it once a loop; [hop] (0–1) is the jump of a new
/// suggestion, which springs its leaves up; [burst] (0–1) the sparkles of a
/// finished day. Its [mood]: smiling; waving with a small "o" to nudge; star
/// eyes, both arms up, the bud in bloom and confetti in a party; or shut
/// eyes, folded leaves, a moon and drifting "z"s when sleepy.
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
    final hopping = hop > 0 && hop < 1;
    final rise = hopping ? math.sin(h * math.pi) : 0.0;
    final jump = rise * w * .1;
    final squash = hopping
        ? math.max(0, math.sin((h - .7) / .3 * math.pi)) * .08
        : 0.0;
    final bob = math.sin(loop) * w * .015;
    final r = w * .3;
    final c = Offset(w / 2, w * .6 + bob - jump);
    final stroke = w * .018;
    final outline = Paint()
      ..color = Palette.buddyLine
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    Paint fill(Color color) => Paint()..color = color;
    void both(Path p, Paint f, [Paint? edge]) {
      canvas.drawPath(p, edge ?? outline);
      canvas.drawPath(p, f);
    }

    // Shadow on the ground, smaller as it rises.
    final ground = 1 - rise * .4;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(w / 2, w * .955),
        width: w * .56 * ground,
        height: w * .07 * ground,
      ),
      fill(D.ink.withValues(alpha: .07)),
    );

    canvas.save();
    canvas.translate(c.dx, c.dy + r);
    canvas.scale(1 + squash, 1 - squash);
    canvas.translate(-c.dx, -c.dy - r);

    // Feet.
    for (final side in [-1.0, 1.0]) {
      both(
        Path()..addOval(
          Rect.fromCenter(
            center: c + Offset(side * r * .45, r * .9),
            width: r * .46,
            height: r * .28,
          ),
        ),
        fill(Palette.buddyBodyDeep),
      );
    }

    // Arms, behind the body: resting, one waving, or both up.
    final waving = mood == CoachMood.nudge;
    final cheer = mood == CoachMood.party;
    for (final side in [-1.0, 1.0]) {
      final raised = cheer || (waving && side < 0);
      final wave = waving && side < 0 ? math.sin(loop * 4) * .3 : 0.0;
      canvas.save();
      canvas.translate(
        c.dx + side * r * (raised ? .98 : .95),
        c.dy + r * (raised ? 0 : .3),
      );
      canvas.rotate(
        raised ? (side < 0 ? 2.5 + wave : -2.5 - wave) : side * .45,
      );
      both(
        Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset(0, r * .18),
              width: r * .28,
              height: r * .48,
            ),
            Radius.circular(r * .14),
          ),
        ),
        fill(Palette.buddyBody),
      );
      canvas.restore();
    }

    _sprout(canvas, c, r, loop, rise, stroke, outline);

    // The body: a plump mochi bean, flatter below.
    final bodyRect = Rect.fromCenter(
      center: c,
      width: r * 2.15,
      height: r * 1.95,
    );
    final body = Path()
      ..addRRect(
        RRect.fromRectAndCorners(
          bodyRect,
          topLeft: Radius.elliptical(r * 1.07, r * 1.05),
          topRight: Radius.elliptical(r * 1.07, r * 1.05),
          bottomLeft: Radius.elliptical(r * 1.07, r * .85),
          bottomRight: Radius.elliptical(r * 1.07, r * .85),
        ),
      );
    canvas.drawPath(body, outline..strokeWidth = stroke * 1.15);
    outline.strokeWidth = stroke;
    canvas.drawPath(
      body,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(-.35, -.45),
          radius: 1.05,
          colors: [
            Palette.buddyBodyLight,
            Palette.buddyBody,
            Palette.buddyBodyDeep,
          ],
          stops: [0, .55, 1],
        ).createShader(bodyRect),
    );
    canvas.save();
    canvas.clipPath(body);
    // A pale belly and seed speckles, kept off the face.
    canvas.drawOval(
      Rect.fromCenter(
        center: c + Offset(0, r * .92),
        width: r * 1.1,
        height: r * .55,
      ),
      fill(Palette.buddyBelly.withValues(alpha: .5)),
    );
    final speckles = math.Random(7);
    for (var i = 0; i < 9; i++) {
      final a = speckles.nextDouble() * 2 * math.pi;
      final d = r * (.55 + speckles.nextDouble() * .35);
      final p = c + Offset(math.cos(a) * d, math.sin(a) * d * .9);
      if ((p - (c + Offset(0, r * .1))).distance < r * .6) continue;
      canvas.drawOval(
        Rect.fromCenter(center: p, width: r * .07, height: r * .05),
        fill(Palette.buddyBodyDeep.withValues(alpha: .55)),
      );
    }
    canvas.restore();
    // Gloss.
    canvas.drawOval(
      Rect.fromCenter(
        center: c + Offset(-r * .55, -r * .45),
        width: r * .4,
        height: r * .22,
      ),
      fill(Colors.white.withValues(alpha: .75)),
    );
    canvas.drawCircle(
      c + Offset(-r * .28, -r * .58),
      r * .05,
      fill(Colors.white.withValues(alpha: .75)),
    );

    _hull(canvas, c, r, loop, stroke);

    // Blush with little hatch lines.
    final eyeY = c.dy + r * .08;
    final hatch = Paint()
      ..color = Colors.white.withValues(alpha: .85)
      ..strokeWidth = stroke * .6
      ..strokeCap = StrokeCap.round;
    for (final side in [-1.0, 1.0]) {
      final b = Offset(c.dx + side * r * .62, eyeY + r * .26);
      canvas.drawOval(
        Rect.fromCenter(center: b, width: r * .32, height: r * .17),
        fill(Palette.buddyBlush.withValues(alpha: .8)),
      );
      for (final d in [-.08, 0.0, .08]) {
        canvas.drawLine(
          b + Offset(r * d - r * .03, r * .04),
          b + Offset(r * d + r * .03, -r * .04),
          hatch,
        );
      }
    }

    _eyes(canvas, c, r, eyeY, stroke);
    _mouth(canvas, c, r, eyeY, stroke);
    canvas.restore();

    if (mood == CoachMood.sleepy) _night(canvas, c, r, w);
    if (mood == CoachMood.party) _confetti(canvas, w, r);

    // Sparkles flying out of a finished day.
    if (burst > 0 && burst < 1) {
      final e = Curves.easeOutCubic.transform(burst);
      const colors = [D.orange, D.green, Palette.buddySpark, D.blue];
      for (var i = 0; i < 8; i++) {
        final a = i * math.pi / 4 + .3;
        final at = c + Offset(math.cos(a), math.sin(a)) * r * (1.2 + .9 * e);
        _star(
          canvas,
          at,
          r * .16 * (1 - burst * .6),
          colors[i % colors.length].withValues(alpha: 1 - burst),
        );
      }
    }
  }

  /// The stem, a curl, two veined leaves and the bud (in bloom in a
  /// party), coming out of the hull. The leaves sway with the loop, spring
  /// up by [spring] in a hop, stand tall in a party and fold when sleepy.
  void _sprout(
    Canvas canvas,
    Offset c,
    double r,
    double loop,
    double spring,
    double stroke,
    Paint outline,
  ) {
    final top = c + Offset(r * .12, -r * 1.02);
    final sway = math.sin(loop) * .1;
    final tip = top + Offset(math.sin(sway) * r * .25 + r * .02, -r * .42);
    final stem = Path()
      ..moveTo(top.dx, top.dy)
      ..quadraticBezierTo(top.dx - r * .08, top.dy - r * .25, tip.dx, tip.dy);
    Paint line(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(stem, line(Palette.buddyLine, r * .11 + stroke));
    canvas.drawPath(stem, line(Palette.buddyLeaf, r * .11));
    canvas.drawPath(
      Path()
        ..moveTo(tip.dx - r * .03, tip.dy + r * .18)
        ..cubicTo(
          tip.dx - r * .3,
          tip.dy + r * .1,
          tip.dx - r * .32,
          tip.dy + r * .34,
          tip.dx - r * .18,
          tip.dy + r * .32,
        ),
      line(Palette.buddyLeaf, stroke),
    );
    final lift = switch (mood) {
      CoachMood.sleepy => -.75,
      CoachMood.party => .35,
      _ => 0.0,
    };
    for (final side in [-1.0, 1.0]) {
      final angle =
          side * (1.0 - lift - spring * .35) +
          sway +
          side * math.sin(loop * 2) * .05;
      _leaf(
        canvas,
        tip,
        r * .78 * (side < 0 ? 1 : .92),
        angle,
        stroke,
        outline,
      );
    }
    if (mood == CoachMood.party) {
      _flower(canvas, tip + Offset(0, -r * .06), r * .2, stroke);
    } else {
      final bud = Path()
        ..moveTo(tip.dx - r * .07, tip.dy)
        ..quadraticBezierTo(tip.dx, tip.dy - r * .24, tip.dx + r * .07, tip.dy)
        ..close();
      canvas.drawPath(bud, outline);
      canvas.drawPath(bud, Paint()..color = Palette.buddyPetal);
    }
  }

  /// A leaf from [at], [length] long, [angle] from straight up, with veins.
  void _leaf(
    Canvas canvas,
    Offset at,
    double length,
    double angle,
    double stroke,
    Paint outline,
  ) {
    canvas.save();
    canvas.translate(at.dx, at.dy);
    canvas.rotate(angle);
    final half = length * .36;
    final leaf = Path()
      ..moveTo(0, 0)
      ..cubicTo(
        -half * 1.2,
        -length * .3,
        -half * .6,
        -length * .85,
        0,
        -length,
      )
      ..cubicTo(half * .6, -length * .85, half * 1.2, -length * .3, 0, 0)
      ..close();
    canvas.drawPath(leaf, outline);
    canvas.drawPath(
      leaf,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [Palette.buddyLeaf, Palette.buddyLeafLight],
        ).createShader(Rect.fromLTWH(-half, -length, half * 2, length)),
    );
    final vein = Paint()
      ..color = Colors.white.withValues(alpha: .6)
      ..strokeWidth = stroke * .7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0, -length * .08), Offset(0, -length * .82), vein);
    for (final f in [.3, .5, .68]) {
      for (final s in [-1.0, 1.0]) {
        canvas.drawLine(
          Offset(0, -length * f),
          Offset(s * half * .55, -length * (f + .12)),
          vein,
        );
      }
    }
    canvas.restore();
  }

  /// Five pink petals round a gold heart.
  void _flower(Canvas canvas, Offset c, double s, double stroke) {
    for (var i = 0; i < 5; i++) {
      final a = i * 2 * math.pi / 5 - math.pi / 2;
      final rect = Rect.fromCenter(
        center: c + Offset(math.cos(a), math.sin(a)) * s * .7,
        width: s * .9,
        height: s * .9,
      );
      canvas.drawOval(
        rect,
        Paint()
          ..color = Palette.buddyPetalLine
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke,
      );
      canvas.drawOval(
        rect,
        Paint()
          ..shader = const RadialGradient(
            colors: [Palette.buddyPetalLight, Palette.buddyPetal],
          ).createShader(rect),
      );
    }
    canvas.drawCircle(c, s * .38, Paint()..color = Palette.buddyGoldDeep);
    canvas.drawCircle(c, s * .3, Paint()..color = Palette.buddyGold);
  }

  /// Half the seed's hull, worn as a cap with a cracked zigzag rim.
  void _hull(Canvas canvas, Offset c, double r, double loop, double stroke) {
    canvas.save();
    canvas.translate(c.dx + r * .05, c.dy - r * .78);
    canvas.rotate(-.18 + math.sin(loop) * .03);
    final hull = Path()
      ..moveTo(-r * .62, r * .12)
      ..quadraticBezierTo(-r * .55, -r * .42, 0, -r * .44)
      ..quadraticBezierTo(r * .55, -r * .42, r * .62, r * .12);
    const teeth = 7;
    for (var i = 1; i <= teeth; i++) {
      final x = r * .62 - i * r * 1.24 / teeth;
      hull
        ..lineTo(x + r * .62 / teeth, r * (i.isOdd ? -.02 : .14))
        ..lineTo(x, r * .1);
    }
    hull.close();
    canvas.drawPath(
      hull,
      Paint()
        ..color = Palette.buddyHullDeep
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawPath(
      hull,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Palette.buddyHullLight,
            Palette.buddyHull,
            Palette.buddyHullDeep,
          ],
        ).createShader(Rect.fromLTWH(-r * .62, -r * .44, r * 1.24, r * .6)),
    );
    final grain = Paint()
      ..color = Palette.buddyHullDeep.withValues(alpha: .45)
      ..strokeWidth = stroke * .6
      ..strokeCap = StrokeCap.round;
    for (final x in [-.3, 0.0, .3]) {
      canvas.drawLine(
        Offset(r * x * 1.1, -r * .34),
        Offset(r * x, -r * .04),
        grain,
      );
    }
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(-r * .28, -r * .28),
        width: r * .2,
        height: r * .08,
      ),
      Paint()..color = Colors.white.withValues(alpha: .55),
    );
    canvas.restore();
  }

  void _eyes(Canvas canvas, Offset c, double r, double eyeY, double stroke) {
    final eyeDx = r * .38;
    final ink = Paint()
      ..color = Palette.buddyEye
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke * 1.3
      ..strokeCap = StrokeCap.round;
    switch (mood) {
      case CoachMood.sleepy:
        for (final side in [-1.0, 1.0]) {
          final x = c.dx + side * eyeDx;
          canvas.drawArc(
            Rect.fromCenter(
              center: Offset(x, eyeY),
              width: r * .3,
              height: r * .2,
            ),
            .2,
            math.pi - .4,
            false,
            ink,
          );
          canvas.drawLine(
            Offset(x + side * r * .15, eyeY + r * .02),
            Offset(x + side * r * .21, eyeY + r * .07),
            ink,
          );
        }
      case CoachMood.party:
        for (final side in [-1.0, 1.0]) {
          _star(
            canvas,
            Offset(c.dx + side * eyeDx, eyeY),
            r * .19,
            Palette.buddyGold,
            edge: Palette.buddyGoldDeep,
            stroke: stroke,
          );
        }
      case CoachMood.happy || CoachMood.nudge:
        // Blink once a loop.
        final b = ((phase - .72) / .06).clamp(0.0, 2.0);
        final blink = b <= 0 || b >= 2 ? 0.0 : 1 - (b - 1).abs();
        final lash = Paint()
          ..color = Palette.buddyEye
          ..strokeWidth = stroke * .8
          ..strokeCap = StrokeCap.round;
        for (final side in [-1.0, 1.0]) {
          final e = Offset(c.dx + side * eyeDx, eyeY);
          final rect = Rect.fromCenter(
            center: e,
            width: r * .27,
            height: r * .34 * (1 - .9 * blink),
          );
          canvas.drawOval(
            rect,
            Paint()
              ..shader = const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Palette.buddyEye, Palette.buddyEye, Palette.buddyIris],
                stops: [0, .45, 1],
              ).createShader(rect),
          );
          if (blink < .5) {
            canvas.drawCircle(
              e + Offset(r * .045, -r * .07),
              r * .06,
              Paint()..color = Colors.white,
            );
            canvas.drawCircle(
              e + Offset(-r * .055, r * .08),
              r * .028,
              Paint()..color = Colors.white.withValues(alpha: .9),
            );
          }
          for (final y in [-.06, .02]) {
            canvas.drawLine(
              e + Offset(side * r * .13, r * y),
              e + Offset(side * r * .19, r * (y - .04)),
              lash,
            );
          }
        }
    }
  }

  void _mouth(Canvas canvas, Offset c, double r, double eyeY, double stroke) {
    final m = Offset(c.dx, eyeY + r * .26);
    final ink = Paint()..color = Palette.buddyEye;
    void open(double width, double depth, double tongue) {
      final mouth = Path()
        ..moveTo(m.dx - r * width, m.dy - r * .03)
        ..quadraticBezierTo(
          m.dx,
          m.dy + r * depth,
          m.dx + r * width,
          m.dy - r * .03,
        )
        ..close();
      canvas.drawPath(mouth, ink);
      canvas.save();
      canvas.clipPath(mouth);
      canvas.drawOval(
        Rect.fromCenter(
          center: m + Offset(0, r * depth * .6),
          width: r * tongue,
          height: r * tongue * .65,
        ),
        Paint()..color = Palette.buddyTongue,
      );
      canvas.restore();
    }

    switch (mood) {
      case CoachMood.happy:
        open(.15, .24, .15);
      case CoachMood.nudge:
        canvas.drawOval(
          Rect.fromCenter(
            center: m + Offset(0, r * .02),
            width: r * .12,
            height: r * .15,
          ),
          ink,
        );
      case CoachMood.party:
        open(.2, .34, .24);
      case CoachMood.sleepy:
        final line = Paint()
          ..color = Palette.buddyEye
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke * .9
          ..strokeCap = StrokeCap.round;
        for (final side in [-1.0, 1.0]) {
          canvas.drawArc(
            Rect.fromCenter(
              center: m + Offset(side * r * .06, -r * .02),
              width: r * .12,
              height: r * .12,
            ),
            .15,
            math.pi - .3,
            false,
            line,
          );
        }
    }
  }

  /// A crescent moon and two "z"s drifting up and fading.
  void _night(Canvas canvas, Offset c, double r, double w) {
    final moon = c + Offset(-r * 1.1, -r * 1.05);
    final crescent = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: moon, radius: r * .2)),
      Path()..addOval(
        Rect.fromCircle(
          center: moon + Offset(r * .09, -r * .05),
          radius: r * .17,
        ),
      ),
    );
    canvas.drawPath(crescent, Paint()..color = Palette.buddyGold);
    for (final (i, s) in [(0, .16), (1, .11)]) {
      final z = (phase + i * .5) % 1;
      final tp = TextPainter(
        text: TextSpan(
          text: 'z',
          style: D.text(
            w * s,
            weight: FontWeight.w800,
            color: Palette.buddyLine.withValues(alpha: 1 - z),
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        c +
            Offset(
              r * (.95 + i * .3) + z * r * .2,
              -r * (1.25 + i * .2) - z * r * .4,
            ),
      );
    }
  }

  /// Confetti and little stars around a party.
  void _confetti(Canvas canvas, double w, double r) {
    final rnd = math.Random(4);
    const colors = [
      D.orange,
      D.green,
      Palette.buddySpark,
      D.blue,
      Palette.buddyGold,
      D.violet,
    ];
    for (var i = 0; i < 14; i++) {
      final a = rnd.nextDouble() * 2 * math.pi;
      final d = r * (1.4 + rnd.nextDouble() * .5);
      final p =
          Offset(w / 2, w * .52) +
          Offset(math.cos(a) * d, math.sin(a) * d * .85);
      final color = colors[i % colors.length];
      if (i.isEven) {
        _star(canvas, p, r * (.08 + rnd.nextDouble() * .06), color);
      } else {
        canvas.save();
        canvas.translate(p.dx, p.dy);
        canvas.rotate(rnd.nextDouble() * math.pi);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: r * .16,
              height: r * .07,
            ),
            Radius.circular(r * .02),
          ),
          Paint()..color = color,
        );
        canvas.restore();
      }
    }
  }

  /// A five-pointed star; with [edge], outlined and with a shine.
  void _star(
    Canvas canvas,
    Offset c,
    double s,
    Color color, {
    Color? edge,
    double stroke = 0,
  }) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final a = i * math.pi / 5 - math.pi / 2;
      final p = c + Offset(math.cos(a), math.sin(a)) * (i.isEven ? s : s * .48);
      i == 0 ? path.moveTo(p.dx, p.dy) : path.lineTo(p.dx, p.dy);
    }
    path.close();
    if (edge != null) {
      canvas.drawPath(
        path,
        Paint()
          ..color = edge
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..strokeJoin = StrokeJoin.round,
      );
    }
    canvas.drawPath(path, Paint()..color = color);
    if (edge != null) {
      canvas.drawCircle(
        c + Offset(-s * .2, -s * .2),
        s * .14,
        Paint()..color = Colors.white,
      );
    }
  }

  @override
  bool shouldRepaint(BuddyPainter old) =>
      old.phase != phase ||
      old.hop != hop ||
      old.burst != burst ||
      old.mood != mood;
}
