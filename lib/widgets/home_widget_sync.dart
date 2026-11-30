import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';

import '../core/services/home_widget.dart';
import '../domain/garden/garden.dart';
import '../domain/vocab/vocab.dart';
import '../l10n/l10n.dart';
import '../state/state.dart';
import 'garden/garden_art.dart';

/// What the home screen widget shows, as the JSON the extension reads:
/// words due now and at each of the next [hours] hours (so it stays right
/// while the app is closed), today's new words until the study day ends,
/// the streak, the study tree's waterings, and its words in the app's
/// language.
Map<String, Object?> todayWidgetData(
  AppState state,
  AppLocalizations t, {
  int hours = 24,
}) {
  final now = state.now();
  final hour = DateTime(now.year, now.month, now.day, now.hour);
  final stats = state.gardenStats;
  final dayEnds = studyDayStart(now).add(const Duration(days: 1));
  return {
    'points': [
      {'at': now.millisecondsSinceEpoch, 'due': state.dueBy(now)},
      for (var i = 1; i <= hours; i++)
        {
          'at': hour.add(Duration(hours: i)).millisecondsSinceEpoch,
          'due': state.dueBy(hour.add(Duration(hours: i))),
        },
    ],
    'fresh': state.today.fresh.length,
    'freshUntil': dayEnds.millisecondsSinceEpoch,
    'streak': state.streak,
    'growing': stats.growing,
    'needed': reviewsPerTree,
    'labels': {
      'title': t.widgetTitle,
      'due': t.widgetDue,
      'done': t.widgetDone,
      'fresh': t.widgetNew(state.today.fresh.length),
      'tree': t.widgetTree(stats.growing, reviewsPerTree),
      'streak': t.widgetStreak(state.streak),
    },
  };
}

/// Keeps the home screen widget in step with the learner's words: after a
/// change (once things settle) and when the app goes to the background. The
/// study tree's picture is drawn again only when it grew or changed kind.
class HomeWidgetSync extends StatefulWidget {
  final Widget child;
  const HomeWidgetSync({super.key, required this.child});

  @override
  State<HomeWidgetSync> createState() => _HomeWidgetSyncState();
}

class _HomeWidgetSyncState extends State<HomeWidgetSync>
    with WidgetsBindingObserver {
  AppState? _state;
  Timer? _debounce;
  String? _sentJson, _sentTree;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final state = AppScope.read(context);
    if (!identical(state, _state)) {
      _state?.removeListener(_changed);
      _state = state..addListener(_changed);
      _changed();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState s) {
    if (s == AppLifecycleState.paused) unawaited(_sync());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _state?.removeListener(_changed);
    _debounce?.cancel();
    super.dispose();
  }

  void _changed() {
    _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 3), _sync);
  }

  Future<void> _sync() async {
    final state = _state;
    if (state == null || !mounted || state.user == null) return;
    final json = jsonEncode(todayWidgetData(state, context.t));
    final stats = state.gardenStats;
    final tree = '${state.studySpecies}:${stats.growing}';
    final picture = tree == _sentTree
        ? null
        : await plantPicture(
            state.studySpecies,
            .05 + .95 * stats.growing / reviewsPerTree,
          );
    if (json == _sentJson && picture == null) return;
    _sentJson = json;
    if (picture != null) _sentTree = tree;
    await HomeWidget.update(json, tree: picture);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
