import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictation/dictation.dart';
import '../../domain/dictation/recorded.dart';
import '../../domain/reading/reading.dart';
import '../../domain/repositories/recall_checker.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';
import '../flashcards/flashcards.dart' show AddedWords, ScanLookupPanel;
import 'reading_screen.dart' show Sq3rSteps;

part 'read_parts.dart';

enum _Step { survey, question, read, recite, result }

/// One text read with SQ3R: Survey (title, length, opening lines), Question
/// (up to three questions of the learner's own), Read (every word can be
/// looked up and saved), Recite (a summary from memory, checked by AI), and
/// the result with the next review's day. A [review] starts at Recite.
class ReadScreen extends StatefulWidget {
  final RecordedLesson lesson;
  final bool review;
  const ReadScreen({super.key, required this.lesson, this.review = false});

  @override
  State<ReadScreen> createState() => _ReadScreenState();
}

class _ReadScreenState extends State<ReadScreen> {
  late final AppState _app = AppScope.read(context);
  late final Future<List<DictationSentence>> _text = _app.recordedSentences(
    widget.lesson.id,
  );
  late var _step = widget.review ? _Step.recite : _Step.survey;
  final _questions = List.generate(3, (_) => TextEditingController());
  final _summary = TextEditingController();
  final AddedWords _added = {};

  /// The word tapped while reading, and its sentence.
  (String, String)? _word;

  var _checking = false;
  ReadingRecall? _recall;
  String? _recallError;
  ReadingRecord? _record;

  @override
  void dispose() {
    for (final c in _questions) {
      c.dispose();
    }
    _summary.dispose();
    super.dispose();
  }

  List<String> get _asked => [
    for (final c in _questions)
      if (c.text.trim().isNotEmpty) c.text.trim(),
  ];

  void _go(_Step step) {
    FocusScope.of(context).unfocus();
    setState(() {
      _step = step;
      _word = null;
    });
  }

  Future<void> _check(String text) async {
    if (_summary.text.trim().isEmpty || _checking) return;
    FocusScope.of(context).unfocus();
    final t = context.t;
    setState(() {
      _checking = true;
      _recallError = null;
    });
    ReadingRecall? recall;
    String? error;
    try {
      recall = await _app.checkRecall(
        title: widget.lesson.title,
        text: text,
        questions: _asked,
        summary: _summary.text,
      );
    } on RecallCheckException catch (e) {
      error = switch (e.error) {
        RecallCheckError.length => t.readingErrLength,
        RecallCheckError.dailyLimit => t.readingErrLimit,
        RecallCheckError.unauthorized => t.speakErrUnauthorized,
        RecallCheckError.unavailable => t.readingErrOffline,
      };
      if (e.error == RecallCheckError.length) {
        if (mounted) {
          setState(() {
            _checking = false;
            _recallError = error;
          });
        }
        return;
      }
    }
    if (!mounted) return;
    final record = _app.recited(widget.lesson, coverage: recall?.coverage);
    _app.feedback.success();
    setState(() {
      _checking = false;
      _recall = recall;
      _recallError = error;
      _record = record;
      _step = _Step.result;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return AppPage(
      title: t.readingTitle,
      background: Palette.settingsPage,
      child: FutureBuilder<List<DictationSentence>>(
        future: _text,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CupertinoActivityIndicator());
          }
          final sentences = [
            for (final s in snap.data ?? const <DictationSentence>[]) s.text,
          ];
          if (sentences.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(32),
              child: Text(
                t.readingNoTexts,
                textAlign: TextAlign.center,
                style: D.text(15, color: D.secondary, height: 1.4),
              ),
            );
          }
          final paragraphs = readingParagraphs(sentences);
          final body = ListView(
            key: ValueKey('reading-step-${_step.name}'),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              20,
              4,
              20,
              MediaQuery.paddingOf(context).bottom + 24,
            ),
            children: [
              Sq3rSteps(current: _step.index.clamp(0, 4)),
              const SizedBox(height: 14),
              Text(
                widget.lesson.title,
                style: D.system(21, weight: FontWeight.w700, height: 1.25),
              ),
              const SizedBox(height: 12),
              ...switch (_step) {
                _Step.survey => _survey(t, sentences, paragraphs),
                _Step.question => _question(t),
                _Step.read => _read(t, sentences, paragraphs),
                _Step.recite => _recite(t, sentences.join(' ')),
                _Step.result => _result(t, paragraphs),
              },
            ],
          );
          final word = _word;
          if (word == null) return body;
          return Column(
            children: [
              Expanded(child: body),
              Material(
                color: Colors.white,
                elevation: 8,
                child: SafeArea(
                  top: false,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.sizeOf(context).height * .42,
                    ),
                    child: ScanLookupPanel(
                      key: ValueKey('reading-lookup-${word.$1}'),
                      query: word.$1,
                      sentence: word.$2,
                      deck: null,
                      added: _added,
                      onClose: () => setState(() => _word = null),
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

  List<Widget> _survey(
    AppLocalizations t,
    List<String> sentences,
    List<String> paragraphs,
  ) => [
    _Tip(t.readingSurveyTip),
    const SizedBox(height: 12),
    Surface(
      key: const ValueKey('reading-survey'),
      radius: 18,
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            [
              ?widget.lesson.level,
              t.readingMinutes(readingMinutes(widget.lesson.ms * 150 ~/ 60000)),
              t.readingParagraphs(paragraphs.length),
            ].join(' · '),
            style: D.text(13, weight: FontWeight.w700, color: D.secondary),
          ),
          const SizedBox(height: 10),
          Text(
            t.readingOpening,
            style: D.text(12, weight: FontWeight.w700, color: D.secondary),
          ),
          const SizedBox(height: 4),
          Text(sentences.take(2).join(' '), style: D.system(16, height: 1.5)),
        ],
      ),
    ),
    const SizedBox(height: 16),
    ActionButton(
      t.readingNextQuestion,
      key: const ValueKey('reading-next'),
      icon: CupertinoIcons.arrow_right,
      onTap: () => _go(_Step.question),
    ),
  ];

  List<Widget> _question(AppLocalizations t) => [
    _Tip(t.readingQuestionTip),
    const SizedBox(height: 12),
    for (final (i, c) in _questions.indexed)
      Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: TextField(
          key: ValueKey('reading-question-$i'),
          controller: c,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          style: D.system(15.5),
          decoration: InputDecoration(
            hintText: ['Who…?', 'What happens…?', 'Why…?'][i],
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: D.line),
            ),
          ),
        ),
      ),
    const SizedBox(height: 8),
    ActionButton(
      t.readingNextRead,
      key: const ValueKey('reading-next'),
      icon: CupertinoIcons.book,
      onTap: _asked.isEmpty ? null : () => _go(_Step.read),
    ),
  ];

  List<Widget> _read(
    AppLocalizations t,
    List<String> sentences,
    List<String> paragraphs,
  ) => [
    if (_asked.isNotEmpty) ...[
      _Questions(questions: _asked),
      const SizedBox(height: 12),
    ],
    _Tip(t.readingReadTip),
    const SizedBox(height: 12),
    _TappableText(
      paragraphs: paragraphs,
      sentences: sentences,
      selected: _word?.$1,
      onWord: (word, sentence) => setState(() => _word = (word, sentence)),
    ),
    const SizedBox(height: 16),
    ActionButton(
      t.readingNextRecite,
      key: const ValueKey('reading-next'),
      icon: CupertinoIcons.eye_slash,
      onTap: () => _go(_Step.recite),
    ),
  ];

  List<Widget> _recite(AppLocalizations t, String text) => [
    _Tip(widget.review ? t.readingReviewTip : t.readingReciteTip),
    if (_asked.isNotEmpty) ...[
      const SizedBox(height: 12),
      _Questions(questions: _asked),
    ],
    const SizedBox(height: 12),
    TextField(
      key: const ValueKey('reading-summary'),
      controller: _summary,
      minLines: 6,
      maxLines: 12,
      textCapitalization: TextCapitalization.sentences,
      onChanged: (_) => setState(() {}),
      style: D.system(15.5, height: 1.45),
      decoration: InputDecoration(
        hintText: t.readingSummaryHint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: D.line),
        ),
      ),
    ),
    if (_recallError case final e?) ...[
      const SizedBox(height: 8),
      Text(
        e,
        key: const ValueKey('reading-error'),
        style: D.text(13, color: Palette.wrong, height: 1.4),
      ),
    ],
    const SizedBox(height: 12),
    ActionButton(
      t.dictationCheck,
      key: const ValueKey('reading-check'),
      icon: CupertinoIcons.checkmark_seal,
      onTap: _checking || _summary.text.trim().isEmpty
          ? null
          : () => _check(text),
    ),
    if (_checking) ...[
      const SizedBox(height: 12),
      const Center(child: CupertinoActivityIndicator()),
    ],
  ];

  List<Widget> _result(AppLocalizations t, List<String> paragraphs) {
    final due = _record?.dueOn;
    return [
      _RecallCard(recall: _recall, error: _recallError, questions: _asked),
      if (due != null) ...[
        const SizedBox(height: 12),
        Row(
          children: [
            const Icon(
              CupertinoIcons.calendar,
              size: 18,
              color: Palette.listenInk,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                t.readingNextReview(
                  MaterialLocalizations.of(context).formatMediumDate(due),
                ),
                key: const ValueKey('reading-due'),
                style: D.text(14, weight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
      const SizedBox(height: 16),
      CapsLabel(t.readingCompare.toUpperCase()),
      const SizedBox(height: 8),
      for (final p in paragraphs)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text(p, style: D.system(15.5, height: 1.55)),
        ),
      const SizedBox(height: 8),
      ActionButton(
        t.readingDone,
        key: const ValueKey('reading-finish'),
        onTap: () => Navigator.maybePop(context),
      ),
    ];
  }
}
