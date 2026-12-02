import 'dart:math' as math;

import 'package:flutter/cupertino.dart';

import '../../core/design/design.dart';
import '../../domain/coach/coach.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import 'home_buddy.dart';
import 'home_painters.dart';

/// "Để AI gợi ý cho bạn" (docs/coach-plan.md): the AI orb glows while it
/// "analyses" the day, each thing it looks at appearing with a spinner and
/// then its finding; then the study buddy says what to do next. The
/// findings and the suggestion are worked out on the device at once; the
/// analysis is the show of reading them, about 2.6 s, skipped under Reduce
/// Motion.
class CoachSheet extends StatefulWidget {
  /// Home's idle motion, which the orb and the buddy move with.
  final Animation<double> ambient;
  const CoachSheet({super.key, required this.ambient});

  /// How long the analysis plays.
  static const scanTime = Duration(milliseconds: 2600);

  @override
  State<CoachSheet> createState() => _CoachSheetState();
}

class _CoachSheetState extends State<CoachSheet>
    with SingleTickerProviderStateMixin {
  late final _scan = AnimationController(
    vsync: this,
    duration: CoachSheet.scanTime,
  );

  Animation<double> get _ambient => widget.ambient;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _scan.value = 1;
    } else if (_scan.value == 0 && !_scan.isAnimating) {
      _scan.forward().then((_) {
        if (mounted) AppScope.read(context).feedback.success();
      });
    }
  }

  @override
  void dispose() {
    _scan.dispose();
    super.dispose();
  }

  /// What the AI looks at, and what it found: from [c].
  List<(IconData, String)> _findings(AppLocalizations t, CoachInput c) => [
    (
      CupertinoIcons.square_stack_3d_up,
      c.reviewed
          ? t.coachScanReviewed
          : c.due > 0
          ? t.coachScanDue(c.due)
          : t.coachScanNoDue,
    ),
    (
      CupertinoIcons.headphones,
      c.listened ? t.coachScanListened : t.coachScanNotListened,
    ),
    (
      CupertinoIcons.book,
      c.journalWritten ? t.coachScanJournal : t.coachScanNoJournal,
    ),
    (
      CupertinoIcons.flame,
      c.streak > 0 ? t.coachScanStreak(c.streak) : t.coachScanNoStreak,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final findings = _findings(t, state.coachInput);
    return AnimatedBuilder(
      animation: _scan,
      builder: (context, _) {
        final done = _scan.isCompleted;
        // The findings take the first 85% of the scan, one after another.
        bool found(int i) => _scan.value >= .2 + i * .17;
        return Column(
          key: const ValueKey('coach-sheet'),
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            Center(
              child: SizedBox.square(
                dimension: 96,
                child: AnimatedBuilder(
                  animation: _ambient,
                  builder: (_, _) => CustomPaint(
                    painter: _Rings(phase: _ambient.value, on: done ? 0 : 1),
                    child: Center(child: AiOrb(size: 52, animation: _ambient)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Text(
                done
                    ? t.coachScanReady
                    : '${t.coachScanTitle}${'.' * (1 + (_scan.value * 12).floor() % 3)}',
                key: ValueKey(done),
                textAlign: TextAlign.center,
                style: D.text(17, weight: FontWeight.w800),
              ),
            ),
            const SizedBox(height: 16),
            for (final (i, (icon, text)) in findings.indexed)
              _Finding(
                key: ValueKey('coach-finding-$i'),
                icon: icon,
                text: text,
                shown: _scan.value >= .05 + i * .17,
                found: found(i),
              ),
            AnimatedSize(
              duration: const Duration(milliseconds: 420),
              curve: Curves.easeOutCubic,
              alignment: Alignment.topCenter,
              child: done
                  ? Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: HomeBuddyCard(ambient: _ambient),
                    )
                  : const SizedBox(width: double.infinity),
            ),
          ],
        );
      },
    );
  }
}

/// One thing the AI looks at: it slides in with a spinner, then its finding
/// shows with a tick.
class _Finding extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool shown, found;
  const _Finding({
    super.key,
    required this.icon,
    required this.text,
    required this.shown,
    required this.found,
  });

  @override
  Widget build(BuildContext context) => AnimatedOpacity(
    duration: const Duration(milliseconds: 250),
    opacity: shown ? 1 : 0,
    child: AnimatedSlide(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOutCubic,
      offset: shown ? Offset.zero : const Offset(0, .3),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: found
                    ? Palette.buddyTop.withValues(alpha: .14)
                    : D.background,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 17, color: found ? D.violet : D.muted),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                layoutBuilder: (current, previous) => Stack(
                  alignment: Alignment.centerLeft,
                  children: [...previous, ?current],
                ),
                child: Text(
                  found ? text : '…',
                  key: ValueKey(found),
                  style: D.text(
                    14.5,
                    weight: FontWeight.w600,
                    color: found ? D.ink : D.muted,
                  ),
                ),
              ),
            ),
            SizedBox.square(
              dimension: 20,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, a) => ScaleTransition(
                  scale: CurvedAnimation(parent: a, curve: Curves.easeOutBack),
                  child: child,
                ),
                child: found
                    ? const Icon(
                        CupertinoIcons.checkmark_circle_fill,
                        key: ValueKey('tick'),
                        size: 20,
                        color: D.green,
                      )
                    : const CupertinoActivityIndicator(
                        key: ValueKey('spin'),
                        radius: 8,
                      ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Soft rings spreading out from the orb while it thinks; [on] fades them.
class _Rings extends CustomPainter {
  final double phase, on;
  const _Rings({required this.phase, required this.on});

  @override
  void paint(Canvas canvas, Size size) {
    if (on == 0) return;
    final c = size.center(Offset.zero);
    for (var i = 0; i < 3; i++) {
      final p = (phase * 2 + i / 3) % 1;
      canvas.drawCircle(
        c,
        26 + p * (size.width / 2 - 26),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..color = D.violet.withValues(alpha: .35 * (1 - p) * on),
      );
    }
    // A faint glow that breathes.
    canvas.drawCircle(
      c,
      30,
      Paint()
        ..color = Palette.buddyTop.withValues(
          alpha: (.12 + .08 * math.sin(phase * 4 * math.pi)) * on,
        ),
    );
  }

  @override
  bool shouldRepaint(_Rings old) => old.phase != phase || old.on != on;
}
