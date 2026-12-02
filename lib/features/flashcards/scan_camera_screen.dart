import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/design/design.dart';
import '../../core/services/text_scan.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../domain/models/models.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'scan_lookup_panel.dart';
import 'scan_photo_screen.dart';

/// Opens the scan from the dictionary: the live camera when the phone has
/// it, otherwise a menu at [anchor] to take or pick a photo (and to allow
/// the camera in Settings when it was refused).
Future<void> startScan(
  BuildContext anchor, {
  required Deck? deck,
  required AddedWords added,
}) async {
  final live = await TextScan.liveState();
  if (!anchor.mounted) return;
  if (live == LiveScan.ready) {
    await go<void>(anchor, ScanCameraScreen(deck: deck, added: added));
    return;
  }
  final t = anchor.t;
  final picked = await showGlassMenu<String>(anchor, [
    if (live == LiveScan.unsupported)
      GlassMenuItem('camera', t.scanTakePhoto, icon: CupertinoIcons.camera),
    GlassMenuItem('library', t.scanChoosePhoto, icon: CupertinoIcons.photo),
    if (live == LiveScan.denied)
      GlassMenuItem(
        'settings',
        t.scanAllowCamera,
        icon: CupertinoIcons.settings,
      ),
  ]);
  if (picked == null || !anchor.mounted) return;
  if (picked == 'settings') {
    await AppScope.read(anchor).system.openAppSettings();
    return;
  }
  await pickAndScan(
    anchor,
    camera: picked == 'camera',
    deck: deck,
    added: added,
  );
}

/// Takes or picks a photo and opens it to look its words up.
Future<void> pickAndScan(
  BuildContext context, {
  required bool camera,
  required Deck? deck,
  required AddedWords added,
}) async {
  final ScanPhoto? photo;
  try {
    photo = await TextScan.pick(camera: camera);
  } on ScanException {
    if (context.mounted) toast(context, context.t.scanCameraFailed);
    return;
  }
  if (photo == null || !context.mounted) return;
  await go<void>(
    context,
    ScanPhotoScreen(photo: photo, deck: deck, added: added),
  );
}

/// The live camera: text in the study language is highlighted as the camera moves; tap
/// it to pick a word from it and see its meaning, or take a photo to pick
/// single words or phrases on it. VisionKit, iOS 16+.
class ScanCameraScreen extends StatefulWidget {
  final Deck? deck;
  final AddedWords added;
  const ScanCameraScreen({super.key, required this.deck, required this.added});

  @override
  State<ScanCameraScreen> createState() => _ScanCameraScreenState();
}

class _ScanCameraScreenState extends State<ScanCameraScreen> {
  /// The text last tapped, and the word picked in it.
  String? _line;
  (int, int)? _word;
  var _busy = false;

  @override
  void initState() {
    super.initState();
    TextScan.onLiveTap = _tapped;
  }

  @override
  void dispose() {
    TextScan.onLiveTap = null;
    super.dispose();
  }

  void _tapped(String text) {
    if (!mounted || !isLookupWord(text)) return;
    final line = text.replaceAll(RegExp(r'\s+'), ' ').trim();
    final words = wordSpans(line);
    setState(() {
      _line = line;
      _word = words.length == 1 ? words.first : null;
    });
  }

  /// Covers the camera with [page], with the camera stopped meanwhile.
  Future<void> _cover(Future<void> Function() page) async {
    await TextScan.livePause();
    await page();
    if (mounted) await TextScan.liveResume();
  }

  Future<void> _capture() async {
    if (_busy) return;
    setState(() => _busy = true);
    ScanPhoto? photo;
    try {
      photo = await TextScan.capture();
    } on ScanException {
      if (mounted) toast(context, context.t.scanCameraFailed);
    }
    if (mounted) setState(() => _busy = false);
    if (photo == null || !mounted) return;
    final taken = photo;
    await _cover(
      () => go<void>(
        context,
        ScanPhotoScreen(photo: taken, deck: widget.deck, added: widget.added),
      ),
    );
  }

  Future<void> _library() => _cover(
    () => pickAndScan(
      context,
      camera: false,
      deck: widget.deck,
      added: widget.added,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final top = MediaQuery.paddingOf(context).top;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final line = _line;
    final word = _word;
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                const Positioned.fill(child: _Camera()),
                Positioned(
                  top: top + 6,
                  left: 16,
                  child: HeaderRoundButton(
                    key: const ValueKey('scan-close'),
                    icon: CupertinoIcons.xmark,
                    iconSize: 20,
                    label: t.close,
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                ),
                Positioned(
                  top: top + 62,
                  left: 24,
                  right: 24,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: .55),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        t.scanLiveHint,
                        textAlign: TextAlign.center,
                        style: D.text(
                          13.5,
                          weight: FontWeight.w600,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
                if (line == null)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: bottom + 20,
                    child: _Controls(
                      busy: _busy,
                      onCapture: _capture,
                      onLibrary: _library,
                    ),
                  ),
              ],
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: line == null
                ? const SizedBox(width: double.infinity)
                : ScanLookupPanel(
                    query: word == null ? '' : phraseIn(line, word.$1, word.$2),
                    sentence: line,
                    deck: widget.deck,
                    added: widget.added,
                    onClose: () => setState(() {
                      _line = null;
                      _word = null;
                    }),
                    header: _Words(
                      line: line,
                      picked: word,
                      onPick: (w) => setState(() => _word = w),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// VisionKit's live camera; nothing where it can't run (tests, Android).
class _Camera extends StatelessWidget {
  const _Camera();
  @override
  Widget build(BuildContext context) {
    if (!TextScan.showsCamera) return const SizedBox.expand();
    return UiKitView(
      viewType: TextScan.viewType,
      creationParams: {'language': AppScope.read(context).language.code},
      creationParamsCodec: const StandardMessageCodec(),
      gestureRecognizers: const {
        Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
      },
    );
  }
}

class _Controls extends StatelessWidget {
  final bool busy;
  final VoidCallback onCapture, onLibrary;
  const _Controls({
    required this.busy,
    required this.onCapture,
    required this.onLibrary,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(width: 64),
        const Spacer(),
        Semantics(
          button: true,
          label: t.scanCapture,
          child: PressFade(
            key: const ValueKey('scan-capture'),
            onTap: busy ? null : onCapture,
            child: Container(
              width: 76,
              height: 76,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 4),
              ),
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: busy ? const CupertinoActivityIndicator() : null,
              ),
            ),
          ),
        ),
        const Spacer(),
        Semantics(
          button: true,
          label: t.scanChoosePhoto,
          child: PressFade(
            key: const ValueKey('scan-library'),
            onTap: onLibrary,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: .45),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                CupertinoIcons.photo,
                size: 22,
                color: Colors.white,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
      ],
    );
  }
}

/// The words of the tapped text, to pick the one to look up.
class _Words extends StatelessWidget {
  final String line;
  final (int, int)? picked;
  final ValueChanged<(int, int)> onPick;
  const _Words({
    required this.line,
    required this.picked,
    required this.onPick,
  });

  @override
  Widget build(BuildContext context) {
    final spans = wordSpans(line);
    return ConstrainedBox(
      constraints: const BoxConstraints(maxHeight: 112),
      child: SingleChildScrollView(
        child: Wrap(
          spacing: 6,
          runSpacing: 6,
          children: [
            for (final span in spans)
              PressFade(
                key: ValueKey('scan-word-${span.$1}'),
                onTap: () => onPick(span),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 44),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: span == picked ? D.ink : Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: span == picked ? D.ink : D.line),
                  ),
                  child: Center(
                    widthFactor: 1,
                    child: Text(
                      line.substring(span.$1, span.$2),
                      style: D.text(
                        15,
                        weight: FontWeight.w600,
                        color: span == picked ? Colors.white : D.ink,
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
