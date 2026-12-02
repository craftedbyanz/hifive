import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/dictionary/dictionary.dart';
import '../../domain/models/models.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

/// How a result's add button looks.
enum DictAddState { add, added, inDeck }

/// The note under a result that is a link rather than the word itself.
String? dictNote(AppLocalizations t, DictHit hit) => switch (hit.match) {
  DictMatch.form => switch (hit.formLabel) {
    'past' => t.dictFormPast(hit.entry.word),
    'pastParticiple' => t.dictFormPastParticiple(hit.entry.word),
    'ing' => t.dictFormIng(hit.entry.word),
    'plural' => t.dictFormPlural(hit.entry.word),
    'comparative' => t.dictFormComparative(hit.entry.word),
    'superlative' => t.dictFormSuperlative(hit.entry.word),
    'thirdPerson' => t.dictFormThird(hit.entry.word),
    _ => t.dictFormOther(hit.entry.word),
  },
  DictMatch.variant => t.dictSpellingOf,
  DictMatch.contraction => t.dictContraction(hit.entry.word, hit.expansion),
  _ => null,
};

/// A sense label's name (`slang` → "tiếng lóng").
String dictLabel(AppLocalizations t, String code) => switch (code) {
  'slang' => t.dictLabelSlang,
  'informal' => t.dictLabelInformal,
  'figurative' => t.dictLabelFigurative,
  'us' => t.dictLabelUs,
  'uk' => t.dictLabelUk,
  'literary' => t.dictLabelLiterary,
  'humorous' => t.dictLabelHumorous,
  'formal' => t.dictLabelFormal,
  'vulgar' => t.dictLabelVulgar,
  'offensive' => t.dictLabelOffensive,
  'derogatory' => t.dictLabelDerogatory,
  _ => code,
};

/// A word list level's name: CEFR levels as they are, krdict's
/// (`beginner`…) by name ("Sơ cấp").
String dictLevel(AppLocalizations t, String level) => switch (level) {
  'beginner' => t.dictLevelBeginner,
  'intermediate' => t.dictLevelIntermediate,
  'advanced' => t.dictLevelAdvanced,
  _ => level,
};

/// The tag and title of a definition in the studied language's own words:
/// English's (EN) or Korean's (KO).
(String, String) dictDefinitionTag(AppLocalizations t, Language language) =>
    language == Language.korean
    ? ('KO', t.dictExplainKo)
    : ('EN', t.dictExplainEn);

/// A Sino-Korean word's hanja and Hán-Việt reading on one line (學校 · học
/// hiệu), or null for any other word.
String? dictHanja(DictEntry e) => e.hanja.isEmpty
    ? null
    : e.hanviet.isEmpty
    ? e.hanja
    : '${e.hanja} · ${e.hanviet}';

/// One result: word, IPA, part of speech, level, meanings or a link note,
/// and the speak and add buttons. Tapping it opens the entry.
class DictResultRow extends StatelessWidget {
  final DictHit hit;
  final bool featured, american;
  final String deckName;
  final String? learningIn;
  final DictAddState addState;
  final VoidCallback onTap, onAdd, onUndo, onSpeak;

  /// The main sense in full, from the server, when it has come: its
  /// explanations in Vietnamese and English go under the meanings.
  final DictDetailSense? detail;
  const DictResultRow({
    super.key,
    required this.hit,
    required this.featured,
    required this.american,
    required this.deckName,
    required this.addState,
    required this.learningIn,
    required this.onTap,
    required this.onAdd,
    required this.onUndo,
    required this.onSpeak,
    this.detail,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final e = hit.entry;
    final d = detail;
    final note = dictNote(t, hit);
    final ipa = e.ipa(american: american);
    final hanja = dictHanja(e);
    final (defTag, _) = dictDefinitionTag(t, AppScope.read(context).language);
    final meanings = e.needsMeaning
        ? [t.dictNeedsMeaning]
        : [for (final s in e.senses.take(featured ? 3 : 1)) s.meaning];
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Surface(
        radius: 22,
        shadow: featured,
        padding: const EdgeInsets.fromLTRB(16, 12, 6, 12),
        onTap: onTap,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        e.word,
                        style: D.text(
                          featured ? 21 : 17,
                          weight: FontWeight.w800,
                        ),
                      ),
                      if (ipa.isNotEmpty)
                        Text(ipa, style: D.text(13.5, color: D.secondary)),
                      Text(
                        e.partOfSpeech,
                        style: D.text(
                          10.5,
                          weight: FontWeight.w700,
                          color: D.muted,
                          spacing: .4,
                        ),
                      ),
                      if (e.level case final level?)
                        _LevelChip(dictLevel(t, level)),
                    ],
                  ),
                  if (hanja != null)
                    Text(
                      hanja,
                      key: const ValueKey('dict-hanja'),
                      style: D.text(12.5, color: D.secondary),
                    ),
                  if (note != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        note,
                        style: D.text(
                          13,
                          weight: FontWeight.w600,
                          color: D.blue,
                        ),
                      ),
                    ),
                  const SizedBox(height: 3),
                  for (final m in meanings)
                    Text(
                      m,
                      maxLines: featured ? 2 : 1,
                      overflow: TextOverflow.ellipsis,
                      style: D.text(
                        15,
                        color: e.needsMeaning ? D.muted : D.ink,
                      ),
                    ),
                  if (e.needsMeaning && e.definition.isNotEmpty)
                    Text(
                      e.definition,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: D.text(13, color: D.secondary),
                    ),
                  if (d != null && d.explanation.isNotEmpty)
                    _Explained(
                      key: const ValueKey('dict-featured-vi'),
                      tag: 'VI',
                      color: D.green,
                      text: d.explanation,
                    ),
                  if (d != null && d.definition.isNotEmpty)
                    _Explained(
                      key: const ValueKey('dict-featured-en'),
                      tag: defTag,
                      color: D.blue,
                      text: d.definition,
                    ),
                  if (learningIn case final deck?)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        t.dictLearningIn(deck),
                        style: D.text(12.5, color: D.green),
                      ),
                    ),
                ],
              ),
            ),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _IconButton(
                  icon: CupertinoIcons.speaker_2_fill,
                  label: t.dictSpeak,
                  keyName: 'dict-speak-${e.id}',
                  onTap: onSpeak,
                ),
                _AddButton(
                  entry: e,
                  state: addState,
                  deckName: deckName,
                  onAdd: onAdd,
                  onUndo: onUndo,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// A short explanation under a result, after its language tag.
class _Explained extends StatelessWidget {
  final String tag, text;
  final Color color;
  const _Explained({
    super.key,
    required this.tag,
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 2, right: 6),
          padding: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Text(
            tag,
            style: D.text(9.5, weight: FontWeight.w800, color: Colors.white),
          ),
        ),
        Expanded(
          child: Text(
            text,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: (tag == 'VI' ? D.text : D.system)(
              13.5,
              color: D.secondary,
              height: 1.35,
            ),
          ),
        ),
      ],
    ),
  );
}

class _LevelChip extends StatelessWidget {
  final String level;
  const _LevelChip(this.level);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
    decoration: BoxDecoration(
      color: Palette.newPill,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      level,
      style: D.text(11, weight: FontWeight.w700, color: Palette.newPillInk),
    ),
  );
}

class _IconButton extends StatelessWidget {
  final IconData icon;
  final String label, keyName;
  final VoidCallback onTap;
  const _IconButton({
    required this.icon,
    required this.label,
    required this.keyName,
    required this.onTap,
  });
  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    label: label,
    child: Tooltip(
      message: label,
      triggerMode: TooltipTriggerMode.manual,
      child: PressFade(
        key: ValueKey(keyName),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, size: 19, color: D.secondary),
        ),
      ),
    ),
  );
}

class _AddButton extends StatelessWidget {
  final DictEntry entry;
  final DictAddState state;
  final String deckName;
  final VoidCallback onAdd, onUndo;
  const _AddButton({
    required this.entry,
    required this.state,
    required this.deckName,
    required this.onAdd,
    required this.onUndo,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final (icon, color, fill, label, tap) = switch (state) {
      DictAddState.add => (
        entry.needsMeaning ? CupertinoIcons.pencil : CupertinoIcons.plus,
        Colors.white,
        D.ink,
        entry.needsMeaning
            ? t.dictAddMeaning
            : t.dictAddWord(entry.word, deckName),
        onAdd,
      ),
      DictAddState.added => (
        CupertinoIcons.checkmark,
        Colors.white,
        D.green,
        t.dictUndoWord(entry.word, deckName),
        onUndo,
      ),
      DictAddState.inDeck => (
        CupertinoIcons.checkmark,
        D.muted,
        Palette.settingsPage,
        t.dictInDeck,
        null,
      ),
    };
    return Semantics(
      button: true,
      label: label,
      child: Tooltip(
        message: label,
        triggerMode: TooltipTriggerMode.manual,
        child: PressFade(
          key: ValueKey('dict-add-${entry.id}'),
          onTap: tap,
          child: SizedBox(
            width: 44,
            height: 44,
            child: Center(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: 34,
                height: 34,
                decoration: BoxDecoration(color: fill, shape: BoxShape.circle),
                child: Icon(icon, size: 17, color: color),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// "Tự nhập …": types a word and its meaning in by hand.
class DictManualRow extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const DictManualRow({super.key, required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) => PressFade(
    key: const ValueKey('dict-manual'),
    onTap: onTap,
    child: Container(
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: D.line),
      ),
      child: Row(
        children: [
          const Icon(CupertinoIcons.pencil, size: 18, color: D.ink),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: D.text(15, weight: FontWeight.w600),
            ),
          ),
        ],
      ),
    ),
  );
}
