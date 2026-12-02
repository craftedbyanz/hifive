/// Leaderboards (docs/leaderboard-plan.md): time studying, and minutes of
/// finished focus sessions, for this week or this month. The server works
/// the totals out from synced records, as Thống kê counts them.
library;

/// What a board ranks.
enum LeaderBoard {
  /// Seconds studying: answering cards, listening (and Nghe – Chép), lessons.
  study,

  /// Minutes of finished focus sessions in the garden.
  focus,
}

/// The time a board covers.
enum LeaderPeriod { week, month }

/// The server's key for [period] containing [now]: the week's Monday
/// (`yyyy-mm-dd`) or the month (`yyyy-mm`), in the learner's own days.
String leaderPeriodKey(LeaderPeriod period, DateTime now) {
  String two(int n) => n.toString().padLeft(2, '0');
  if (period == LeaderPeriod.month) return '${now.year}-${two(now.month)}';
  final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
  return '${monday.year}-${two(monday.month)}-${two(monday.day)}';
}

/// One place on a board.
class LeaderEntry {
  final int rank;
  final String name, avatar;

  /// Seconds for [LeaderBoard.study], minutes for [LeaderBoard.focus].
  final int value;
  final bool me;
  const LeaderEntry({
    required this.rank,
    required this.name,
    this.avatar = '',
    required this.value,
    this.me = false,
  });

  factory LeaderEntry.fromJson(Map<String, dynamic> j) => LeaderEntry(
    rank: j['rank'] as int,
    name: j['name'] as String? ?? '',
    avatar: j['avatar'] as String? ?? '',
    value: j['value'] as int? ?? 0,
    me: j['me'] as bool? ?? false,
  );
}

/// A board: its places, best first, and the learner's own total, with
/// their rank when they are on it ([joined] for the app-wide boards).
class Leaderboard {
  final List<LeaderEntry> entries;
  final int myValue;
  final int? myRank;
  final bool joined;
  const Leaderboard({
    required this.entries,
    this.myValue = 0,
    this.myRank,
    this.joined = true,
  });

  factory Leaderboard.fromJson(Map<String, dynamic> j) {
    final entries = [
      for (final e in (j['entries'] as List).cast<Map<String, dynamic>>())
        LeaderEntry.fromJson(e),
    ];
    final me = j['me'] as Map<String, dynamic>?;
    final mine = entries.where((e) => e.me).firstOrNull;
    return Leaderboard(
      entries: entries,
      myValue: me?['value'] as int? ?? mine?.value ?? 0,
      myRank: me == null ? mine?.rank : me['rank'] as int?,
      joined: me?['joined'] as bool? ?? true,
    );
  }
}
