import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/design/design.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../domain/journal/journal.dart';
import '../../domain/models/models.dart';
import '../../domain/repositories/repositories.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../flashcards/flashcards.dart';
import 'journal_screen.dart';

part 'journal_marks.dart';
part 'journal_review_view.dart';
part 'journal_reviewing.dart';

/// The entry for [day] (`yyyy-mm-dd`) in the studied language, and AI's
/// feedback on it. Today's opens to write; an earlier day opens to read,
/// with its mistakes marked and every check it had, and the pencil turns it
/// back to writing. What is typed is kept as it goes.
class JournalEntryScreen extends StatefulWidget {
  final String day;
  const JournalEntryScreen({super.key, required this.day});

  @override
  State<JournalEntryScreen> createState() => _JournalEntryScreenState();
}

class _JournalEntryScreenState extends State<JournalEntryScreen>
    with SingleTickerProviderStateMixin {
  late final AppState _app = AppScope.read(context);
  late final _text = _MarkedController(
    text: _app.journalFor(widget.day)?.text ?? '',
  );
  late String _last = _text.text;
  final _focus = FocusNode();
  Timer? _save;
  var _reviewing = false;

  /// What the check came to, for the game played while it runs; and
  /// whether that game is open, which then says so in place of a toast.
  final _outcome = ValueNotifier<({String? ready, String? failure})>((
    ready: null,
    failure: null,
  ));
  var _playing = false;

  /// Writing, or reading an earlier day.
  late var _editing =
      widget.day == AppState.dayKey(_app.now()) || _text.text.trim().isEmpty;

  /// Whether the feedback on screen just came, so it animates in.
  var _fresh = false;
  final _resultKey = GlobalKey();

  /// Moves the reading tint along the sentences while AI checks the entry.
  late final _read = AnimationController(vsync: this)..addListener(_reading);
  Timer? _marks;

  @override
  void initState() {
    super.initState();
    _text.addListener(_changed);
  }

  void _changed() {
    // The controller also tells when only the reading or the marks move.
    if (_text.text == _last) return;
    _last = _text.text;
    _save?.cancel();
    _save = Timer(const Duration(milliseconds: 500), _keep);
    setState(() {});
  }

  void _keep() => _app.saveJournal(_text.text, day: widget.day);

  void _reading() {
    final n = sentenceRanges(_text.text).length;
    if (n == 0) return;
    final at = _read.value * n;
    final sentence = math.min(n - 1, at.floor());
    _text.reading = (
      sentence: sentence,
      fade: Curves.easeOut.transform(((at - sentence) * 3).clamp(0, 1)),
    );
    _text.redraw();
  }

  /// Sweeps the reading tint over the sentences, about 0.9 s each, again
  /// and again until the check comes.
  void _startReading() {
    if (MediaQuery.disableAnimationsOf(context)) return;
    final n = math.max(1, sentenceRanges(_text.text).length);
    _read.duration = Duration(milliseconds: 900 * n);
    _read.repeat();
  }

  void _stopReading() {
    _read.stop();
    _text.reading = null;
    _text.redraw();
  }

  /// The marks of a check that just came appear one by one.
  void _showMarks(int count) {
    _marks?.cancel();
    if (count == 0 || MediaQuery.disableAnimationsOf(context)) return;
    _text.shown = 0;
    _text.redraw();
    _marks = Timer.periodic(const Duration(milliseconds: 160), (timer) {
      final next = (_text.shown ?? count) + 1;
      _text.shown = next >= count ? null : next;
      if (_text.shown == null) timer.cancel();
      _text.redraw();
    });
  }

  /// Puts the fix of mistake [index] in the text, in place.
  void _apply(int index) {
    final span = _text.spans.where((s) => s.issue == index).firstOrNull;
    if (span == null) return;
    final issue = _text.issues[index];
    final caret = span.start + issue.fix.length;
    _text.value = TextEditingValue(
      text: applyFix(_text.text, span, issue),
      selection: TextSelection.collapsed(offset: caret),
    );
    _app.feedback.tap();
  }

  void _edit() {
    setState(() => _editing = true);
    _focus.requestFocus();
  }

  @override
  void dispose() {
    _save?.cancel();
    _marks?.cancel();
    _read.dispose();
    // Saving notifies listeners, which can't happen while the tree is
    // being torn down.
    final text = _text.text, app = _app, day = widget.day;
    scheduleMicrotask(() => app.saveJournal(text, day: day));
    _text.dispose();
    _focus.dispose();
    _outcome.dispose();
    super.dispose();
  }

  Future<void> _review() async {
    final t = context.t;
    if (_text.text.trim().length < 20) return toast(context, t.journalTooShort);
    _focus.unfocus();
    _save?.cancel();
    _keep();
    setState(() => _reviewing = true);
    _outcome.value = (ready: null, failure: null);
    _startReading();
    try {
      final review = await _app.reviewJournal(day: widget.day);
      _app.feedback.success();
      _outcome.value = (ready: t.journalReviewReady, failure: null);
      if (mounted) {
        _stopReading();
        setState(() => _fresh = true);
        _showMarks(review.issues.length);
        // The feedback comes into view under the entry.
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final at = _resultKey.currentContext;
          if (at != null && at.mounted) {
            Scrollable.ensureVisible(
              at,
              duration: const Duration(milliseconds: 450),
              curve: Curves.easeOutCubic,
              alignment: .05,
            );
          }
        });
      }
    } on JournalReviewException catch (e) {
      final why = switch (e.error) {
        JournalReviewError.dailyLimit => t.journalDailyLimit,
        JournalReviewError.length => t.journalTooShort,
        JournalReviewError.unauthorized => t.journalSignIn,
        JournalReviewError.unavailable => t.journalReviewFailed,
      };
      _outcome.value = (ready: null, failure: why);
      if (mounted) {
        _stopReading();
        // The game, when open, says why and stays until "Tiếp tục".
        if (!_playing) toast(context, why);
      }
    } finally {
      if (mounted) setState(() => _reviewing = false);
    }
  }

  /// Tic-tac-toe while AI checks the entry; the feedback waits under the
  /// entry until the learner is done playing.
  Future<void> _play() async {
    _playing = true;
    await playWhileWaiting(context, _outcome);
    _playing = false;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final entry = state.journalFor(widget.day);
    final review = entry?.review;
    final today = widget.day == AppState.dayKey(state.now());
    final words = JournalEntry.wordCount(_text.text);
    _text.issues = review?.issues ?? const [];
    final marked = _text.spans.length;
    final attempts = entry?.attempts ?? const <JournalAttempt>[];
    final bottom = MediaQuery.paddingOf(context).bottom + 32;
    return AppPage(
      title: today ? t.journalToday : journalDate(context, widget.day),
      background: Palette.settingsPage,
      trailing: _editing
          ? null
          : RoundButton(
              key: const ValueKey('journal-edit'),
              icon: CupertinoIcons.pencil,
              label: t.journalEdit,
              onTap: _edit,
            ),
      child: ListView(
        key: const ValueKey('journal-entry'),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(20, 4, 20, bottom),
        children: [
          if (_editing) ...[
            CapsLabel(t.journalIdeaCaps),
            const SizedBox(height: 4),
            Text(
              promptFor(state.language.code, widget.day),
              style: D.system(16, weight: FontWeight.w600, height: 1.35),
            ),
            const SizedBox(height: 14),
          ] else
            const SizedBox(height: 6),
          Surface(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
            radius: 22,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                TextField(
                  key: const ValueKey('journal-text'),
                  controller: _text,
                  focusNode: _focus,
                  readOnly: !_editing || _reviewing,
                  showCursor: _editing && !_reviewing,
                  minLines: _editing ? 8 : 1,
                  maxLines: null,
                  maxLength: 2000,
                  keyboardType: TextInputType.multiline,
                  textCapitalization: TextCapitalization.sentences,
                  style: D.system(16, height: 1.45),
                  decoration: InputDecoration(
                    hintText: t.journalHint,
                    hintStyle: D.system(16, color: D.muted, height: 1.45),
                    // Borderless inside its card (design system, Text
                    // fields): the theme's outline and fill stay off.
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    filled: false,
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    counterText: '',
                  ),
                ),
                Row(
                  children: [
                    if (marked > 0 && !_reviewing) ...[
                      const Icon(
                        CupertinoIcons.exclamationmark_circle,
                        size: 14,
                        color: Palette.wrong,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          t.journalMarked(marked),
                          key: const ValueKey('journal-marked'),
                          style: D.text(12, color: Palette.wrong),
                        ),
                      ),
                    ] else
                      const Spacer(),
                    Text(
                      t.journalWords(words),
                      key: const ValueKey('journal-words'),
                      style: D.text(12, color: D.muted),
                    ),
                  ],
                ),
              ],
            ),
          ),
          if (_editing || review == null) ...[
            const SizedBox(height: 16),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 260),
              switchInCurve: Curves.easeOutCubic,
              child: _reviewing
                  ? Column(
                      key: const ValueKey('journal-reviewing-wait'),
                      children: [
                        const _ReviewStatus(),
                        const SizedBox(height: 12),
                        PlayWhileWaiting(onTap: _play),
                      ],
                    )
                  : ActionButton(
                      review == null ? t.journalReview : t.journalReviewAgain,
                      key: const ValueKey('journal-review'),
                      icon: CupertinoIcons.sparkles,
                      onTap: _text.text.trim().isEmpty ? null : _review,
                    ),
            ),
          ],
          if (review != null && !_reviewing) ...[
            const SizedBox(height: 26),
            if (entry!.edited) ...[
              Text(
                t.journalEdited,
                key: const ValueKey('journal-edited'),
                style: D.text(12.5, color: D.orange),
              ),
              const SizedBox(height: 10),
            ],
            _ReviewView(
              key: _resultKey,
              review: review,
              animate: _fresh,
              spans: _text.spans,
              text: _text.text,
              onApply: _apply,
              canApply: _editing,
            ),
            if (attempts.length > 1) ...[
              const SizedBox(height: 26),
              _Attempts(attempts: attempts),
            ],
          ],
        ],
      ),
    );
  }
}
