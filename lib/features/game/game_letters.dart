part of 'game_screen.dart';

/// The smallest and largest the letters get on the zoom ruler; the middle
/// of the ruler is about the size that fits the width.
const _minZoom = .55, _maxZoom = 1.8;

/// The zoom at [p] along the ruler (0–1), even steps in size.
double _zoomAt(double p) =>
    _minZoom * pow(_maxZoom / _minZoom, p.clamp(0, 1)).toDouble();

/// Where [zoom] sits along the ruler (0–1).
double _rulerAt(double zoom) => log(zoom / _minZoom) / log(_maxZoom / _minZoom);

/// The letters to put in order. A letter is picked up as soon as it is
/// dragged, held first or not: it grows and follows the finger while the
/// others stay, its place left empty. Let go, it goes in at the place
/// nearest the finger and the others slide to make room. When the letters
/// are larger than the width, the row scrolls sideways.
class _LetterRow extends StatefulWidget {
  final List<(int, String)> letters;

  /// Width of a tile at zoom 1, the room between two, and the zoom.
  final double tile, gap, zoom;
  final bool landscape, hintFirst;
  final void Function(int from, int to) onMove;
  final VoidCallback onPick;
  const _LetterRow({
    required this.letters,
    required this.tile,
    required this.gap,
    required this.zoom,
    required this.landscape,
    required this.hintFirst,
    required this.onMove,
    required this.onPick,
  });

  @override
  State<_LetterRow> createState() => _LetterRowState();
}

class _LetterRowState extends State<_LetterRow> {
  /// The id of the letter being carried, and where the finger has it: its
  /// centre in the row.
  int? _carried;
  Offset _at = Offset.zero;

  double get _size => widget.tile * widget.zoom;
  double get _step => _size + widget.gap * widget.zoom;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final n = widget.letters.length;
      final content = n * _step;
      // Centred when they fit; from the start, scrolling, when they don't.
      final width = max(box.maxWidth, content);
      final start = (width - content) / 2 + widget.gap * widget.zoom / 2;
      final height = box.maxHeight;
      final top = (height - _size) / 2;
      double slot(int i) => start + i * _step;

      final tiles = <Widget>[];
      Widget? carried;
      for (var i = 0; i < n; i++) {
        final (id, letter) = widget.letters[i];
        final held = id == _carried;
        final tile = AnimatedPositioned(
          key: ValueKey('slot-$id'),
          // Carried, it follows the finger at once; let go, it and the
          // others glide to their places.
          duration: held ? Duration.zero : const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          left: held ? _at.dx - _size / 2 : slot(i),
          top: held ? (_at.dy - _size / 2).clamp(0, height - _size) : top,
          width: _size,
          height: _size,
          child: GestureDetector(
            key: ValueKey('letter-$id'),
            behavior: HitTestBehavior.opaque,
            onPanStart: (d) {
              widget.onPick();
              setState(() {
                _carried = id;
                _at = Offset(slot(i) + _size / 2, height / 2);
              });
            },
            onPanUpdate: (d) => setState(() => _at += d.delta),
            onPanEnd: (_) => _drop(id, start),
            onPanCancel: () => _drop(id, start),
            child: AnimatedScale(
              scale: held ? 1.18 : 1,
              duration: const Duration(milliseconds: 160),
              curve: Curves.easeOutBack,
              child: _Tile(
                letter: letter,
                size: _size,
                landscape: widget.landscape,
                hint: widget.hintFirst && i == 0,
                lifted: held,
              ),
            ),
          ),
        );
        if (held) {
          carried = tile;
        } else {
          tiles.add(tile);
        }
      }
      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: content > box.maxWidth
            ? const BouncingScrollPhysics()
            : const NeverScrollableScrollPhysics(),
        child: SizedBox(
          width: width,
          height: height,
          // The carried letter is drawn over the others.
          child: Stack(clipBehavior: Clip.none, children: [...tiles, ?carried]),
        ),
      );
    },
  );

  void _drop(int id, double start) {
    if (_carried != id) return;
    final from = widget.letters.indexWhere((e) => e.$1 == id);
    final to = ((_at.dx - start - _size / 2) / _step).round().clamp(
      0,
      widget.letters.length - 1,
    );
    setState(() => _carried = null);
    if (from >= 0 && to != from) widget.onMove(from, to);
  }
}

class _Tile extends StatelessWidget {
  final String letter;
  final double size;
  final bool landscape, hint, lifted;
  const _Tile({
    required this.letter,
    required this.size,
    required this.landscape,
    required this.hint,
    required this.lifted,
  });

  @override
  Widget build(BuildContext context) => Container(
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: hint
          ? D.lime.withValues(alpha: .6)
          : Colors.white.withValues(alpha: lifted ? .3 : .12),
      borderRadius: BorderRadius.circular(landscape ? size * .22 : size / 2),
      border: Border.all(
        color: Colors.white.withValues(alpha: lifted ? .7 : .35),
        width: lifted ? 1.5 : 1,
      ),
      boxShadow: lifted
          ? [
              BoxShadow(
                color: Colors.black.withValues(alpha: .25),
                blurRadius: 14,
                offset: const Offset(0, 6),
              ),
            ]
          : null,
    ),
    child: Text(
      letter,
      textScaler: TextScaler.noScaling,
      style: D.text(
        size * (landscape ? .47 : .48),
        weight: FontWeight.w800,
        color: Colors.white,
      ),
    ),
  );
}

/// A row of ticks that sets the letters' size: drag along it, or tap a
/// spot; the bright tick shows where it is.
class _ZoomRuler extends StatelessWidget {
  final double zoom;
  final ValueChanged<double> onZoom;
  const _ZoomRuler({required this.zoom, required this.onZoom});

  static const _ticks = 11, _width = 132.0;

  @override
  Widget build(BuildContext context) {
    final at = _rulerAt(zoom).clamp(0.0, 1.0);
    final bright = (at * (_ticks - 1)).round();
    void set(double x) => onZoom(_zoomAt(x / _width));
    return Semantics(
      slider: true,
      label: context.t.zoomLetters,
      value: '${(zoom * 100).round()}%',
      child: GestureDetector(
        key: const ValueKey('flow-zoom'),
        behavior: HitTestBehavior.opaque,
        onTapDown: (d) => set(d.localPosition.dx),
        onHorizontalDragUpdate: (d) => set(d.localPosition.dx),
        child: SizedBox(
          width: _width,
          height: 32,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < _ticks; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 120),
                  width: i == bright ? 3 : 2,
                  height: i == bright ? 17 : 10,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(
                      alpha: i == bright ? 1 : .45,
                    ),
                    borderRadius: BorderRadius.circular(1.5),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
