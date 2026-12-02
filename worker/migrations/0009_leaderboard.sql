-- Leaderboards (docs/leaderboard-plan.md). A learner joins the app-wide
-- boards by turning "Hiện tên trên bảng xếp hạng" on; their totals for a
-- week (keyed by its Monday, yyyy-mm-dd) or month (yyyy-mm) are worked out
-- from their synced records whenever those sync, so a board is one read.
-- study is seconds of study, focus minutes of finished focus sessions.
CREATE TABLE leaderboard_players (
  uid TEXT PRIMARY KEY,
  joined_at TEXT NOT NULL
);

CREATE TABLE leaderboard_totals (
  uid TEXT NOT NULL,
  period TEXT NOT NULL,
  study INTEGER NOT NULL DEFAULT 0,
  focus INTEGER NOT NULL DEFAULT 0,
  PRIMARY KEY (uid, period)
);

CREATE INDEX leaderboard_by_study ON leaderboard_totals (period, study);
CREATE INDEX leaderboard_by_focus ON leaderboard_totals (period, focus);
