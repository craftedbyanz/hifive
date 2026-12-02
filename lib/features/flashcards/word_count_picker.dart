import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

/// How many words a new deck takes: the count, large, over a ruler dragged
/// sideways, from 5 to [max]. Each word the ruler passes clicks like a
/// picker; passing a labelled mark (every five) or reaching an end knocks a
/// little harder. A fast drag can skip values, so marks count when crossed,
/// not only landed on. Used by New Deck and Home's suggested topics.
class WordCountPicker extends StatelessWidget {
  final int value, max;
  final ValueChanged<int> onChanged;
  const WordCountPicker({
    super.key,
    required this.value,
    required this.max,
    required this.onChanged,
  });

  /// [from] is the ruler's own last value: several scroll updates can come
  /// in one frame, before [value] is rebuilt.
  void _set(BuildContext context, int from, int v) {
    final feedback = AppScope.read(context).feedback;
    final crossed = (from / 5).floor() != (v / 5).floor() || v % 5 == 0;
    if (crossed || v == max) {
      feedback.impact();
    } else {
      feedback.tap();
    }
    onChanged(v);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          RollingNumber(
            value: value,
            key: const ValueKey('deck-word-count'),
            style: D.text(
              45,
              weight: FontWeight.w800,
              spacing: -1,
              height: 60 / 45,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            context.t.wordsUnit,
            style: D.text(
              17,
              weight: FontWeight.w500,
              color: Palette.settingsHint,
              height: 22 / 17,
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      SizedBox(
        height: 62,
        child: OverflowBox(
          maxWidth: MediaQuery.sizeOf(context).width - 18,
          child: _Ruler(
            value: value,
            max: max,
            onChanged: (from, v) => _set(context, from, v),
          ),
        ),
      ),
      const SizedBox(height: 3),
      Center(
        child: Text(
          context.t.wordsToGenerateCaps,
          style: D.text(
            10.5,
            weight: FontWeight.w600,
            color: Palette.settingsHint,
            spacing: .9,
            height: 13 / 10.5,
          ),
        ),
      ),
    ],
  );
}

/// The horizontal word-count ruler, measured at 7.7 pt per word with the marker
/// fixed in the middle. Values run from 5, and the track scrolls under the marker.
class _Ruler extends StatefulWidget {
  static const step = 7.7, min = 5;
  final int value, max;

  /// The value the ruler moved from, and to.
  final void Function(int from, int to) onChanged;
  const _Ruler({
    required this.value,
    required this.max,
    required this.onChanged,
  });
  @override
  State<_Ruler> createState() => _RulerState();
}

class _RulerState extends State<_Ruler> {
  /// The value last reported, which [_Ruler.value] catches up with.
  late int _last = widget.value;
  late final _scroll = ScrollController(
    initialScrollOffset: (widget.value - _Ruler.min) * _Ruler.step,
  );

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  bool _onScroll(ScrollNotification n) {
    final v = (n.metrics.pixels / _Ruler.step).round() + _Ruler.min;
    final clamped = v.clamp(_Ruler.min, widget.max);
    if (clamped != _last) {
      final from = _last;
      _last = clamped;
      widget.onChanged(from, clamped);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 62,
    child: LayoutBuilder(
      builder: (context, c) {
        final half = c.maxWidth / 2;
        final span = (widget.max - _Ruler.min) * _Ruler.step;
        return Stack(
          children: [
            NotificationListener<ScrollNotification>(
              onNotification: _onScroll,
              child: SingleChildScrollView(
                key: const ValueKey('deck-ruler'),
                controller: _scroll,
                scrollDirection: Axis.horizontal,
                physics: const HomeScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: half),
                child: CustomPaint(
                  size: Size(span, 62),
                  painter: _RulerPainter(widget.max),
                ),
              ),
            ),
            Positioned(
              left: half - 1.25,
              top: 0,
              child: IgnorePointer(
                child: Container(
                  width: 2.5,
                  height: 38,
                  decoration: BoxDecoration(
                    color: D.ink,
                    borderRadius: BorderRadius.circular(1.25),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    ),
  );
}

class _RulerPainter extends CustomPainter {
  final int max;
  const _RulerPainter(this.max);
  @override
  void paint(Canvas canvas, Size size) {
    final major = Paint()
      ..color = Palette.settingsHint
      ..strokeWidth = 1;
    final minor = Paint()
      ..color = Palette.ctaDisabled
      ..strokeWidth = 1;
    for (var v = _Ruler.min; v <= max; v++) {
      final x = (v - _Ruler.min) * _Ruler.step;
      final big = v % 5 == 0;
      canvas.drawLine(
        Offset(x, big ? 19 : 29),
        Offset(x, 38),
        big ? major : minor,
      );
      if (!big) continue;
      final text = TextPainter(
        text: TextSpan(
          text: '$v',
          style: D.text(
            12,
            color: Palette.settingsHint,
            weight: FontWeight.w500,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      text.paint(canvas, Offset(x - text.width / 2, 43));
      text.dispose();
    }
  }

  @override
  bool shouldRepaint(_RulerPainter oldDelegate) => max != oldDelegate.max;
}
