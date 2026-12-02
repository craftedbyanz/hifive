import '../community/community.dart';

/// The leaderboards on the server (`/v1/leaderboard`, a circle's
/// `/leaderboard`). Every call needs the learner's ID token; failures throw
/// `ShareException`, as the rest of Community does.
abstract interface class LeaderboardRepository {
  /// The app-wide [board] for [period] (`leaderPeriodKey`).
  Future<Leaderboard> board(String idToken, LeaderBoard board, String period);

  /// Joins the app-wide boards ([on]) or leaves them; [periods] are the
  /// current week and month, worked out at once when joining.
  Future<void> setJoined(String idToken, bool on, List<String> periods);

  /// Circle [id]'s [board] for [period].
  Future<Leaderboard> circleBoard(
    String idToken,
    String id,
    LeaderBoard board,
    String period,
  );
}
