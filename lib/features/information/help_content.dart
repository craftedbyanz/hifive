import '../../l10n/l10n.dart';

/// The help articles on Home and in Help: app UI copy, the same for every
/// course, in the interface language.
const helpCount = 13;

/// The order articles show in: hifive's story, the study modes and the
/// methods behind them (listening, speaking, reading, writing), then
/// vocabulary, AI, games, progress, the garden and community. Article
/// numbers stay fixed, so links to them keep working.
const helpOrder = [0, 1, 9, 11, 12, 6, 4, 3, 2, 7, 5, 8, 10];

/// The first explains the logo, the garden and the promise; the rest are
/// the features.
String helpTitle(AppLocalizations t, int index) => [
  t.helpTitle0,
  t.helpTitle1,
  t.helpTitle2,
  t.helpTitle3,
  t.helpTitle4,
  t.helpTitle5,
  t.helpTitle6,
  t.helpTitle7,
  t.helpTitle8,
  t.helpTitle9,
  t.helpTitle10,
  t.helpTitle11,
  t.helpTitle12,
][index];

/// After hifive's own first article, the reference's own Vietnamese text
/// (survey 93, 100–105), translated.
String helpBody(AppLocalizations t, int index) => [
  t.helpBody0,
  t.helpBody1,
  t.helpBody2,
  t.helpBody3,
  t.helpBody4,
  t.helpBody5,
  t.helpBody6,
  t.helpBody7,
  t.helpBody8,
  t.helpBody9,
  t.helpBody10,
  t.helpBody11,
  t.helpBody12,
][index];
