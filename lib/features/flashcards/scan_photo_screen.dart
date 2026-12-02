import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../core/services/text_scan.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../domain/models/models.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'scan_lookup_panel.dart';

/// A word found in the photo: its text, where it sits, and where it lies in
/// its paragraph's text (for the sentence around it).
class ScanToken {
  final String text;

  /// The box in 0–1 of the photo, from its top left.
  final Rect box;
  final int line, block, start, end;
  const ScanToken(
    this.text,
    this.box, {
    required this.line,
    required this.block,
    required this.start,
    required this.end,
  });
}

/// The words of [lines] worth looking up, in reading order, and the text of
/// each paragraph they belong to. A line joins the paragraph above it when
/// it starts close below it and overlaps it sideways; a word broken by a
/// hyphen at the end of a line is joined back.
(List<ScanToken>, List<String>) scanTokens(List<ScanLine> lines) {
  final tokens = <ScanToken>[];
  final blocks = <String>[];
  Rect? previous;
  for (final (i, line) in lines.indexed) {
    final joins =
        previous != null &&
        line.box.top - previous.bottom < previous.height * 1.2 &&
        line.box.top >= previous.top &&
        line.box.left < previous.right &&
        line.box.right > previous.left;
    if (!joins) blocks.add('');
    var text = blocks.last;
    if (text.isNotEmpty) {
      text = RegExp(r'[A-Za-z]-$').hasMatch(text)
          ? text.substring(0, text.length - 1)
          : '$text ';
    }
    final offset = text.length;
    blocks.last = text + line.text;
    previous = line.box;
    // Vision sometimes gives every word the whole line's box; then each
    // word gets its share of the line by its letters.
    final spread =
        line.words.length > 1 &&
        line.words.every((w) => w.box.width >= line.box.width * .9);
    for (final w in line.words) {
      if (!isLookupWord(w.text)) continue;
      final len = line.text.isEmpty ? 1 : line.text.length;
      final box = spread
          ? Rect.fromLTWH(
              line.box.left + line.box.width * w.start / len,
              line.box.top,
              line.box.width * w.text.length / len,
              line.box.height,
            )
          : w.box;
      tokens.add(
        ScanToken(
          w.text,
          box,
          line: i,
          block: blocks.length - 1,
          start: offset + w.start,
          end: offset + w.start + w.text.length,
        ),
      );
    }
  }
  return (tokens, blocks);
}

/// A photo with every English word marked: tap a word, or hold and drag
/// across several, to see its meaning below without leaving the photo.
/// Pinch to zoom. docs/dictionary-plan.md, "Scan".
class ScanPhotoScreen extends StatefulWidget {
  final ScanPhoto photo;
  final Deck? deck;
  final AddedWords added;
  const ScanPhotoScreen({
    super.key,
    required this.photo,
    required this.deck,
    required this.added,
  });

  @override
  State<ScanPhotoScreen> createState() => _ScanPhotoScreenState();
}

class _ScanPhotoScreenState extends State<ScanPhotoScreen> {
  late Future<(List<ScanToken>, List<String>)> _scan;

  /// The picked words, as indices into the tokens, in order.
  (int, int)? _picked;
  int? _anchor;

  @override
  void initState() {
    super.initState();
    _read();
  }

  void _read() {
    _scan = TextScan.recognize(
      widget.photo,
      locale: AppScope.read(context).language.speechLocale,
    ).then(scanTokens);
  }

  /// The token under [point] (in the photo's pixels on screen), if any.
  int? _hit(List<ScanToken> tokens, Rect image, Offset point) {
    int? best;
    var bestDistance = double.infinity;
    for (final (i, tk) in tokens.indexed) {
      final r = _onScreen(tk.box, image).inflate(6);
      if (!r.contains(point)) continue;
      final d = (r.center - point).distanceSquared;
      if (d < bestDistance) {
        best = i;
        bestDistance = d;
      }
    }
    return best;
  }

  static Rect _onScreen(Rect box, Rect image) => Rect.fromLTWH(
    image.left + box.left * image.width,
    image.top + box.top * image.height,
    box.width * image.width,
    box.height * image.height,
  );

  void _pick(int a, int b) {
    final from = a < b ? a : b, to = a < b ? b : a;
    // A phrase is at most six words, as in the dictionary's search.
    setState(() => _picked = (from, to - from > 5 ? from + 5 : to));
  }

  (String, String) _query(List<ScanToken> tokens, List<String> blocks) {
    final (from, to) = _picked!;
    final first = tokens[from], last = tokens[to];
    if (first.block == last.block) {
      final text = blocks[first.block];
      return (
        phraseIn(text, first.start, last.end),
        sentenceAround(text, first.start, last.end),
      );
    }
    final words = [for (final tk in tokens.sublist(from, to + 1)) tk.text];
    final text = blocks[first.block];
    return (words.join(' '), sentenceAround(text, first.start, first.end));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Scaffold(
      backgroundColor: Colors.black,
      body: FutureBuilder<(List<ScanToken>, List<String>)>(
        future: _scan,
        builder: (context, snap) {
          final done = snap.connectionState == ConnectionState.done;
          final (tokens, blocks) =
              snap.data ?? (const <ScanToken>[], const <String>[]);
          final picked = _picked;
          final query = picked == null ? null : _query(tokens, blocks);
          return Column(
            children: [
              Expanded(
                child: Stack(
                  children: [
                    Positioned.fill(child: _photo(tokens, done)),
                    Positioned(
                      top: MediaQuery.paddingOf(context).top + 6,
                      left: 16,
                      child: HeaderRoundButton(
                        key: const ValueKey('scan-back'),
                        icon: CupertinoIcons.chevron_back,
                        iconSize: 22,
                        label: t.close,
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                    ),
                    if (!done)
                      _Status(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CupertinoActivityIndicator(
                              color: Colors.white,
                            ),
                            const SizedBox(width: 10),
                            Text(
                              t.scanReading,
                              style: D.text(
                                15,
                                weight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      )
                    else if (snap.hasError)
                      _Problem(
                        title: t.scanFailed,
                        action: t.retry,
                        onAction: () => setState(_read),
                      )
                    else if (tokens.isEmpty)
                      _Problem(
                        title: t.scanNoText,
                        body: t.scanNoTextBody,
                        action: t.scanRetake,
                        onAction: () => Navigator.of(context).maybePop(),
                      )
                    else if (picked == null)
                      Positioned(
                        left: 20,
                        right: 20,
                        bottom: 16,
                        child: _Hint(t.scanPhotoHint),
                      ),
                  ],
                ),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                alignment: Alignment.topCenter,
                child: query == null
                    ? const SizedBox(width: double.infinity)
                    : ScanLookupPanel(
                        query: query.$1,
                        sentence: query.$2,
                        deck: widget.deck,
                        added: widget.added,
                        onClose: () => setState(() => _picked = null),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _photo(List<ScanToken> tokens, bool done) => LayoutBuilder(
    builder: (context, box) {
      final area = Offset.zero & box.biggest;
      final size = widget.photo.size;
      final scale = (area.width / size.width) < (area.height / size.height)
          ? area.width / size.width
          : area.height / size.height;
      final image = Rect.fromCenter(
        center: area.center,
        width: size.width * scale,
        height: size.height * scale,
      );
      return InteractiveViewer(
        maxScale: 5,
        child: GestureDetector(
          key: const ValueKey('scan-photo'),
          behavior: HitTestBehavior.opaque,
          onTapUp: (d) {
            final i = _hit(tokens, image, d.localPosition);
            if (i == null) return setState(() => _picked = null);
            _pick(i, i);
          },
          onLongPressStart: (d) {
            final i = _hit(tokens, image, d.localPosition);
            _anchor = i;
            if (i != null) _pick(i, i);
          },
          onLongPressMoveUpdate: (d) {
            final a = _anchor;
            final i = _hit(tokens, image, d.localPosition);
            if (a != null && i != null) _pick(a, i);
          },
          child: Stack(
            children: [
              Positioned.fromRect(
                rect: image,
                child: Opacity(
                  opacity: done ? 1 : .6,
                  child: Image.file(
                    File(widget.photo.path),
                    fit: BoxFit.fill,
                    gaplessPlayback: true,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
              Positioned.fill(
                child: CustomPaint(
                  painter: _MarksPainter([
                    for (final tk in tokens) _onScreen(tk.box, image),
                  ], _picked),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

/// The highlighter marks on every word, and the picked words in blue.
class _MarksPainter extends CustomPainter {
  final List<Rect> boxes;
  final (int, int)? picked;
  const _MarksPainter(this.boxes, this.picked);

  @override
  void paint(Canvas canvas, Size size) {
    final word = Paint()..color = Palette.scanWord;
    final chosen = Paint()..color = Palette.scanPicked;
    for (final (i, r) in boxes.indexed) {
      final on = picked != null && i >= picked!.$1 && i <= picked!.$2;
      canvas.drawRRect(
        RRect.fromRectAndRadius(r.inflate(2), const Radius.circular(4)),
        on ? chosen : word,
      );
    }
  }

  @override
  bool shouldRepaint(_MarksPainter old) =>
      old.picked != picked || old.boxes.length != boxes.length;
}

class _Status extends StatelessWidget {
  final Widget child;
  const _Status({required this.child});
  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: .55),
        borderRadius: BorderRadius.circular(22),
      ),
      child: child,
    ),
  );
}

class _Hint extends StatelessWidget {
  final String text;
  const _Hint(this.text);
  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      key: const ValueKey('scan-hint'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: .55),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: D.text(13.5, weight: FontWeight.w600, color: Colors.white),
      ),
    ),
  );
}

class _Problem extends StatelessWidget {
  final String title, body, action;
  final VoidCallback onAction;
  const _Problem({
    required this.title,
    required this.action,
    required this.onAction,
    this.body = '',
  });
  @override
  Widget build(BuildContext context) => Center(
    child: Container(
      key: const ValueKey('scan-problem'),
      margin: const EdgeInsets.symmetric(horizontal: 32),
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            CupertinoIcons.doc_text_viewfinder,
            size: 40,
            color: D.muted,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: D.text(17, weight: FontWeight.w700),
          ),
          if (body.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              body,
              textAlign: TextAlign.center,
              style: D.text(14, color: D.secondary),
            ),
          ],
          const SizedBox(height: 16),
          ActionButton(
            action,
            key: const ValueKey('scan-problem-action'),
            onTap: onAction,
          ),
        ],
      ),
    ),
  );
}
