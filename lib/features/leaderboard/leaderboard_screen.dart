import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../core/design/design.dart';
import '../../domain/community/community.dart';
import '../../l10n/l10n.dart';
import '../../state/state.dart';
import '../../widgets/common.dart';

part 'leaderboard_parts.dart';

/// The leaderboards (docs/leaderboard-plan.md): time studying or minutes of
/// focus, this week or this month. App-wide by default, listing learners who
/// chose to show their name; or a circle's, listing its members. The top
/// three stand on a podium that rises in; the learner's own place is always
/// shown.
class LeaderboardScreen extends StatefulWidget {
  final LeaderBoard board;

  /// A study group or class's board; null for the app-wide one.
  final String? circleId;
  final String? circleName;
  const LeaderboardScreen({
    super.key,
    this.board = LeaderBoard.study,
    this.circleId,
    this.circleName,
  });

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  late final AppState _app = AppScope.read(context);
  late LeaderBoard _board = widget.board;
  var _period = LeaderPeriod.week;
  Future<Leaderboard>? _future;
  var _joining = false;

  bool get _signedIn => _app.user != null;

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    if (!_signedIn) return;
    final id = widget.circleId;
    _future =
        (id == null
              ? _app.leaderboard(_board, _period)
              : _app.circleLeaderboard(id, _board, _period))
          ..ignore();
  }

  void _pick({LeaderBoard? board, LeaderPeriod? period}) {
    _app.feedback.tap();
    setState(() {
      _board = board ?? _board;
      _period = period ?? _period;
      _load();
    });
  }

  Future<void> _setJoined(bool on) async {
    setState(() => _joining = true);
    try {
      await _app.setLeaderboardJoined(on);
      if (on) _app.feedback.success();
    } on Object {
      if (mounted) toast(context, context.t.leaderFailed);
    }
    if (!mounted) return;
    setState(() {
      _joining = false;
      _load();
    });
  }

  /// [value] of the current board as time: seconds studying, or minutes.
  String _time(AppLocalizations t, int value) =>
      leaderTime(t, _board == LeaderBoard.study ? value ~/ 60 : value);

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final state = AppScope.of(context);
    final circle = widget.circleId != null;
    final own = state.myTotals(_period);
    final ownValue = _board == LeaderBoard.study ? own.study : own.focus;
    return AppPage(
      title: circle ? (widget.circleName ?? t.leaderCircle) : t.leaderTitle,
      background: Palette.settingsPage,
      child: ListView(
        key: const ValueKey('leaderboard'),
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          _Tabs<LeaderBoard>(
            keyPrefix: 'leader-board',
            values: LeaderBoard.values,
            selected: _board,
            labels: [t.leaderStudy, t.leaderFocus],
            icons: const [CupertinoIcons.book_fill, CupertinoIcons.tree],
            onPick: (b) => _pick(board: b),
          ),
          const SizedBox(height: 8),
          _Tabs<LeaderPeriod>(
            keyPrefix: 'leader-period',
            values: LeaderPeriod.values,
            selected: _period,
            labels: [t.leaderWeek, t.leaderMonth],
            onPick: (p) => _pick(period: p),
            small: true,
          ),
          const SizedBox(height: 10),
          Text(
            _board == LeaderBoard.study ? t.leaderStudyHint : t.leaderFocusHint,
            textAlign: TextAlign.center,
            style: D.text(12.5, color: D.secondary),
          ),
          const SizedBox(height: 14),
          if (!_signedIn)
            _Note(
              key: const ValueKey('leader-sign-in'),
              icon: CupertinoIcons.person_crop_circle_badge_checkmark,
              text: t.leaderSignIn,
            )
          else
            FutureBuilder<Leaderboard>(
              key: ValueKey('leader-${_board.name}-${_period.name}'),
              future: _future,
              builder: (context, snap) {
                if (snap.hasError) {
                  return _Note(
                    key: const ValueKey('leader-failed'),
                    icon: CupertinoIcons.wifi_exclamationmark,
                    text: t.leaderFailed,
                    action: ActionButton(t.retry, onTap: () => setState(_load)),
                  );
                }
                final b = snap.data;
                if (b == null) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: CupertinoActivityIndicator(),
                  );
                }
                return _BoardView(
                  board: b,
                  time: (v) => _time(t, v),
                  join: circle || b.joined
                      ? null
                      : _JoinCard(
                          named: state.name.trim().isNotEmpty,
                          busy: _joining,
                          onJoin: () => _setJoined(true),
                        ),
                );
              },
            ),
          if (_signedIn && !circle && state.leaderboardJoined) ...[
            const SizedBox(height: 18),
            Center(
              child: TextButton(
                key: const ValueKey('leader-leave'),
                onPressed: _joining ? null : () => _setJoined(false),
                child: Text(
                  t.leaderLeave,
                  style: D.text(13.5, weight: FontWeight.w600, color: D.muted),
                ),
              ),
            ),
          ],
          if (!_signedIn) ...[
            const SizedBox(height: 14),
            _MeBar(rank: null, value: _time(t, ownValue)),
          ],
        ],
      ),
    );
  }
}

/// [minutes] as "45 phút" or "2g 15p".
String leaderTime(AppLocalizations t, int minutes) => minutes < 60
    ? t.activityMinutes(minutes)
    : t.gardenHoursMinutes(minutes ~/ 60, minutes % 60);

/// A card that opens [board]'s leaderboard, as on the garden and Thống kê,
/// or a circle's ([circleId]) on its page.
class LeaderboardLink extends StatelessWidget {
  final LeaderBoard board;
  final String? circleId, circleName;
  const LeaderboardLink({
    super.key,
    this.board = LeaderBoard.study,
    this.circleId,
    this.circleName,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Surface(
      key: ValueKey(
        circleId == null ? 'leader-open-${board.name}' : 'leader-open-circle',
      ),
      onTap: () => go<void>(
        context,
        LeaderboardScreen(
          board: board,
          circleId: circleId,
          circleName: circleName,
        ),
      ),
      radius: 20,
      padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Palette.podiumGold, Palette.podiumGoldDeep],
              ),
            ),
            child: const Icon(
              CupertinoIcons.rosette,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  circleId != null
                      ? t.leaderCircle
                      : board == LeaderBoard.study
                      ? t.leaderOpenStudy
                      : t.leaderOpenFocus,
                  style: D.text(15, weight: FontWeight.w700),
                ),
                Text(t.leaderOpenHint, style: D.text(12.5, color: D.secondary)),
              ],
            ),
          ),
          const Icon(CupertinoIcons.chevron_right, size: 16, color: D.muted),
        ],
      ),
    );
  }
}
