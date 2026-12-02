import 'package:flutter/material.dart';

/// [value] in [style], each digit that changes rolling to its new one: the
/// new digit comes up from below as the number grows and down from above
/// as it shrinks, the old one leaving the other way.
class RollingNumber extends StatefulWidget {
  final int value;
  final TextStyle style;
  const RollingNumber({super.key, required this.value, required this.style});

  @override
  State<RollingNumber> createState() => _RollingNumberState();
}

class _RollingNumberState extends State<RollingNumber> {
  var _up = true;

  @override
  void didUpdateWidget(RollingNumber old) {
    super.didUpdateWidget(old);
    if (old.value != widget.value) _up = widget.value > old.value;
  }

  @override
  Widget build(BuildContext context) {
    final digits = '${widget.value}';
    return Semantics(
      label: digits,
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Digits counted from the right, so the units roll in place when
          // the number gains a digit.
          for (var i = 0; i < digits.length; i++)
            _Digit(
              key: ValueKey(digits.length - i),
              digit: digits[i],
              up: _up,
              style: widget.style,
            ),
        ],
      ),
    );
  }
}

class _Digit extends StatelessWidget {
  final String digit;
  final bool up;
  final TextStyle style;
  const _Digit({
    super.key,
    required this.digit,
    required this.up,
    required this.style,
  });

  @override
  Widget build(BuildContext context) => ClipRect(
    child: AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        final incoming = child.key == ValueKey(digit);
        // The outgoing digit plays its animation backwards, from its place
        // to the start.
        final from = (up == incoming) ? .7 : -.7;
        return SlideTransition(
          position: Tween(
            begin: Offset(0, from),
            end: Offset.zero,
          ).animate(animation),
          child: FadeTransition(opacity: animation, child: child),
        );
      },
      layoutBuilder: (current, previous) =>
          Stack(alignment: Alignment.center, children: [...previous, ?current]),
      child: Text(digit, key: ValueKey(digit), style: style),
    ),
  );
}
