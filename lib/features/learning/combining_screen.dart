import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/combining/combining.dart';
import '../../domain/repositories/sentence_checker.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

/// "Ghép câu" (docs/learning-methods-plan.md, step 4), from Viết: sets of
/// short sentences to join into one, by level, each with the pattern it
/// practises and the learner's best score.
class CombiningScreen extends StatefulWidget {
  const CombiningScreen({super.key});

  @override
  State<CombiningScreen> createState() => _CombiningScreenState();
}

class _CombiningScreenState extends State<CombiningScreen> {
  String? _level;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final all = combineSets(state.language);
    final levels = {for (final s in all) s.level}.toList()..sort();
    final shown = [
      for (final s in all)
        if (_level == null || s.level == _level) s,
    ];
    return AppPage(
      title: t.combineTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('combine-sets'),
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          Text(
            t.combineIntro,
            style: D.text(14, color: D.secondary, height: 1.45),
          ),
          const SizedBox(height: 14),
          if (all.isEmpty)
            Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                t.combineSoon,
                key: const ValueKey('combine-soon'),
                textAlign: TextAlign.center,
                style: D.text(15, color: D.secondary, height: 1.4),
              ),
            )
          else ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final lv in [null, ...levels])
                  ChoiceChip(
                    key: ValueKey('combine-level-${lv ?? 'all'}'),
                    label: Text(lv ?? t.dictationAllLevels),
                    selected: _level == lv,
                    onSelected: (_) => setState(() => _level = lv),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            for (final (i, set) in shown.indexed)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: _SetRow(
                  key: ValueKey('combine-set-${set.id}'),
                  set: set,
                  best: state.combined[set.id]?.best,
                  onTap: () => go<void>(
                    context,
                    CombineExerciseScreen(sets: shown, start: i),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _SetRow extends StatelessWidget {
  final CombineSet set;
  final int? best;
  final VoidCallback onTap;
  const _SetRow({
    super.key,
    required this.set,
    required this.best,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final b = best;
    return Surface(
      onTap: onTap,
      radius: 16,
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${set.level} · ${set.pattern.words}',
                  style: D.text(
                    12,
                    weight: FontWeight.w700,
                    color: Palette.grammarAccent,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  set.parts.join(' '),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: D.system(14.5, height: 1.35),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (b != null)
            PillBadge('$b%', color: b >= 80 ? D.green : D.orange)
          else
            const Icon(CupertinoIcons.chevron_right, size: 16, color: D.muted),
        ],
      ),
    );
  }
}

/// Joins [sets] one after another from [start]: the short sentences, the
/// pattern, the learner's sentence, and the check.
class CombineExerciseScreen extends StatefulWidget {
  final List<CombineSet> sets;
  final int start;
  const CombineExerciseScreen({super.key, required this.sets, this.start = 0});

  @override
  State<CombineExerciseScreen> createState() => _CombineExerciseScreenState();
}

class _CombineExerciseScreenState extends State<CombineExerciseScreen> {
  late final AppState _app = AppScope.read(context);
  late int _index = widget.start;
  final _text = TextEditingController();
  final _focus = FocusNode();
  CombineCheck? _check;
  var _checking = false;

  /// The day's AI checks are used up.
  var _limit = false;

  CombineSet get _set => widget.sets[_index];

  @override
  void dispose() {
    _text.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _checkIt() async {
    final answer = _text.text.trim();
    if (answer.isEmpty || _checking) return;
    _focus.unfocus();
    setState(() => _checking = true);
    CombineCheck check;
    var limit = false;
    try {
      check = await _app.checkCombined(_set, answer);
    } on CombineCheckException {
      check = const CombineCheck.offline();
      limit = true;
    }
    if (!mounted) return;
    check.correct ? _app.feedback.success() : _app.feedback.tap();
    setState(() {
      _checking = false;
      _check = check;
      _limit = limit;
    });
  }

  void _retry() {
    setState(() => _check = null);
    _focus.requestFocus();
  }

  void _next() {
    if (_index + 1 >= widget.sets.length) {
      Navigator.maybePop(context);
      return;
    }
    _text.clear();
    setState(() {
      _index++;
      _check = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final set = _set;
    final check = _check;
    return AppPage(
      title: t.combineTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('combine-exercise'),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          Row(
            children: [
              Text(
                '${_index + 1}/${widget.sets.length}',
                key: const ValueKey('combine-progress'),
                style: D.text(13, weight: FontWeight.w700, color: D.secondary),
              ),
              const Spacer(),
              PillBadge(
                t.combinePattern(set.pattern.words),
                color: Palette.grammarAccent,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Surface(
            radius: 20,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.combineAsk,
                  style: D.text(
                    13,
                    weight: FontWeight.w600,
                    color: D.secondary,
                  ),
                ),
                const SizedBox(height: 8),
                for (final (i, p) in set.parts.indexed)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Text(
                      '${i + 1}. $p',
                      style: D.system(16.5, height: 1.4),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('combine-text'),
            controller: _text,
            focusNode: _focus,
            enabled: check == null,
            minLines: 2,
            maxLines: 5,
            textCapitalization: TextCapitalization.sentences,
            style: D.system(16.5, height: 1.4),
            decoration: InputDecoration(
              hintText: t.combineHint,
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(color: D.line),
              ),
            ),
          ),
          const SizedBox(height: 12),
          if (check == null)
            ActionButton(
              t.dictationCheck,
              key: const ValueKey('combine-check'),
              icon: CupertinoIcons.checkmark_seal,
              onTap: _checking ? null : _checkIt,
            )
          else
            _Verdict(
              key: ValueKey('combine-verdict-$_index'),
              set: set,
              answer: _text.text.trim(),
              check: check,
              limit: _limit,
            ),
          if (_checking) ...[
            const SizedBox(height: 12),
            const Center(child: CupertinoActivityIndicator()),
          ],
          if (check != null) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                if (!check.correct) ...[
                  Expanded(
                    child: ActionButton(
                      t.dictationRetry,
                      key: const ValueKey('combine-retry'),
                      outlined: true,
                      onTap: _retry,
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: ActionButton(
                    _index + 1 >= widget.sets.length
                        ? t.dictationFinish
                        : t.dictationNext,
                    key: const ValueKey('combine-next'),
                    icon: CupertinoIcons.arrow_right,
                    onTap: _next,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// The check: the score and note, the sentence corrected, and other good
/// ways; offline, only the model answers to compare with.
class _Verdict extends StatelessWidget {
  final CombineSet set;
  final String answer;
  final CombineCheck check;
  final bool limit;
  const _Verdict({
    super.key,
    required this.set,
    required this.answer,
    required this.check,
    required this.limit,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final score = check.score;
    final others = [
      for (final a in [...set.answers, ...check.alternatives])
        if (a.toLowerCase() != answer.toLowerCase()) a,
    ];
    return Surface(
      radius: 20,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            score == null
                ? (limit ? t.combineLimit : t.combineOffline)
                : check.correct
                ? t.combineRight(score)
                : t.combineScore(score),
            key: const ValueKey('combine-score'),
            style: D.text(
              15,
              weight: FontWeight.w800,
              color: score == null
                  ? D.secondary
                  : check.correct
                  ? D.green
                  : D.orange,
            ),
          ),
          if (check.note.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              check.note,
              key: const ValueKey('combine-note'),
              style: D.text(14, height: 1.45),
            ),
          ],
          if (check.better.isNotEmpty &&
              check.better.toLowerCase() != answer.toLowerCase()) ...[
            const SizedBox(height: 10),
            Text(
              t.combineBetter,
              style: D.text(12, weight: FontWeight.w700, color: D.secondary),
            ),
            const SizedBox(height: 2),
            Text(
              check.better,
              key: const ValueKey('combine-better'),
              style: D.system(16, weight: FontWeight.w600, color: D.green),
            ),
          ],
          if (others.isNotEmpty) ...[
            const SizedBox(height: 10),
            const Divider(height: 1, color: D.line),
            const SizedBox(height: 10),
            Text(
              t.combineOthers,
              style: D.text(12, weight: FontWeight.w700, color: D.secondary),
            ),
            for (final a in others)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text('• $a', style: D.system(15, height: 1.4)),
              ),
          ],
        ],
      ),
    );
  }
}
