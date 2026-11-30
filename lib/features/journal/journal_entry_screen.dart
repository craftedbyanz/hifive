import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/design/design.dart';
import '../../domain/journal/journal.dart';
import '../../domain/repositories/repositories.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import 'journal_screen.dart';

part 'journal_review_view.dart';
part 'journal_reviewing.dart';

/// Writing the entry for [day] (`yyyy-mm-dd`) in the studied language, and
/// AI's feedback on it. What is typed is kept as it goes.
class JournalEntryScreen extends StatefulWidget {
  final String day;
  const JournalEntryScreen({super.key, required this.day});

  @override
  State<JournalEntryScreen> createState() => _JournalEntryScreenState();
}

class _JournalEntryScreenState extends State<JournalEntryScreen> {
  late final AppState _app = AppScope.read(context);
  late final _text = TextEditingController(
    text: _app.journalFor(widget.day)?.text ?? '',
  );
  final _focus = FocusNode();
  Timer? _save;
  var _reviewing = false;

  /// Whether the feedback on screen just came, so it animates in.
  var _fresh = false;
  final _resultKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _text.addListener(_changed);
  }

  void _changed() {
    _save?.cancel();
    _save = Timer(const Duration(milliseconds: 500), _keep);
    setState(() {});
  }

  void _keep() => _app.saveJournal(_text.text, day: widget.day);

  @override
  void dispose() {
    _save?.cancel();
    // Saving notifies listeners, which can't happen while the tree is
    // being torn down.
    final text = _text.text, app = _app, day = widget.day;
    scheduleMicrotask(() => app.saveJournal(text, day: day));
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _review() async {
    final t = context.t;
    if (_text.text.trim().length < 20) return toast(context, t.journalTooShort);
    _focus.unfocus();
    _save?.cancel();
    _keep();
    setState(() => _reviewing = true);
    try {
      await _app.reviewJournal(day: widget.day);
      _app.feedback.success();
      if (mounted) {
        setState(() => _fresh = true);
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
      if (mounted) {
        toast(context, switch (e.error) {
          JournalReviewError.dailyLimit => t.journalDailyLimit,
          JournalReviewError.length => t.journalTooShort,
          JournalReviewError.unauthorized => t.journalSignIn,
          JournalReviewError.unavailable => t.journalReviewFailed,
        });
      }
    } finally {
      if (mounted) setState(() => _reviewing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final entry = state.journalFor(widget.day);
    final review = entry?.review;
    final today = widget.day == AppState.dayKey(state.now());
    final words = JournalEntry.wordCount(_text.text);
    final bottom = MediaQuery.paddingOf(context).bottom + 32;
    return AppPage(
      title: today ? t.journalToday : journalDate(context, widget.day),
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('journal-entry'),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(20, 4, 20, bottom),
        children: [
          CapsLabel(t.journalIdeaCaps),
          const SizedBox(height: 4),
          Text(
            promptFor(state.language.code, widget.day),
            style: D.system(16, weight: FontWeight.w600, height: 1.35),
          ),
          const SizedBox(height: 14),
          Stack(
            children: [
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
                      minLines: 8,
                      maxLines: null,
                      maxLength: 2000,
                      keyboardType: TextInputType.multiline,
                      textCapitalization: TextCapitalization.sentences,
                      style: D.system(16, height: 1.45),
                      decoration: InputDecoration(
                        hintText: t.journalHint,
                        hintStyle: D.system(16, color: D.muted, height: 1.45),
                        border: InputBorder.none,
                        counterText: '',
                      ),
                    ),
                    Text(
                      t.journalWords(words),
                      key: const ValueKey('journal-words'),
                      style: D.text(12, color: D.muted),
                    ),
                  ],
                ),
              ),
              if (_reviewing) const Positioned.fill(child: _ScanSweep()),
            ],
          ),
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 260),
            child: _reviewing
                ? const _ReviewingPanel()
                : ActionButton(
                    _reviewing
                        ? t.journalReviewing
                        : review == null
                        ? t.journalReview
                        : t.journalReviewAgain,
                    key: const ValueKey('journal-review'),
                    icon: CupertinoIcons.sparkles,
                    onTap: _reviewing || _text.text.trim().isEmpty
                        ? null
                        : _review,
                  ),
          ),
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
            _ReviewView(key: _resultKey, review: review, animate: _fresh),
          ],
        ],
      ),
    );
  }
}
