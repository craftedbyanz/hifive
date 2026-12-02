import '../../domain/community/community.dart';
import '../../domain/repositories/repositories.dart';

/// [LeaderboardRepository] in memory, for tests and offline builds,
/// following the server's rules. An ID token stands for its account; tests
/// give each one a [name] and their [totals] by board and period, and a
/// circle its [members].
class MemoryLeaderboardRepository implements LeaderboardRepository {
  final names = <String, String>{};
  final totals = <String, Map<(LeaderBoard, String), int>>{};
  final joined = <String>{};
  final members = <String, List<String>>{};

  int _value(String who, LeaderBoard board, String period) =>
      totals[who]?[(board, period)] ?? 0;

  List<LeaderEntry> _ranked(
    Iterable<String> who,
    LeaderBoard board,
    String period,
    String me,
  ) {
    final rows = [for (final w in who) (w, _value(w, board, period))]
      ..sort((a, b) => b.$2.compareTo(a.$2));
    return [
      for (final (w, v) in rows)
        LeaderEntry(
          rank: 1 + rows.where((o) => o.$2 > v).length,
          name: names[w] ?? '',
          value: v,
          me: w == me,
        ),
    ];
  }

  @override
  Future<Leaderboard> board(
    String idToken,
    LeaderBoard board,
    String period,
  ) async {
    final entries = _ranked(
      joined.where((w) => _value(w, board, period) > 0),
      board,
      period,
      idToken,
    );
    final mine = entries.where((e) => e.me).firstOrNull;
    return Leaderboard(
      entries: entries,
      myValue: _value(idToken, board, period),
      myRank: mine?.rank,
      joined: joined.contains(idToken),
    );
  }

  @override
  Future<void> setJoined(String idToken, bool on, List<String> periods) async {
    on ? joined.add(idToken) : joined.remove(idToken);
  }

  @override
  Future<Leaderboard> circleBoard(
    String idToken,
    String id,
    LeaderBoard board,
    String period,
  ) async {
    final who = members[id];
    if (who == null || !who.contains(idToken)) {
      throw const ShareException(ShareError.notFound);
    }
    final entries = _ranked(who, board, period, idToken);
    final mine = entries.where((e) => e.me).firstOrNull;
    return Leaderboard(
      entries: entries,
      myValue: mine?.value ?? 0,
      myRank: mine?.rank,
    );
  }
}
