# Leaderboards

Two boards, each for this week (from Monday) or this month, in the learner's own days:

- **Học tập**: seconds studying: answering cards (each answer counts its time up to a minute, 12 s when untimed), listening including Nghe – Chép (days of ten seconds or more), and lessons. This is Thống kê's study time (`summarizeActivity`).
- **Tập trung**: minutes of focus sessions that ran to the end (the garden's sun).

Games and the journal don't count time yet.

## Who is on a board

- **App-wide.** Only learners who chose "Hiện tên bạn trên bảng xếp hạng" (`AppState.setLeaderboardJoined`, the synced `leaderboardJoined` setting), shown by their profile name and avatar, never their email. The top 50 with any time are listed. A learner who hasn't joined still sees their own total, without a rank. Leaving deletes their totals.
- **A study group or class** (Community): its members, with the circle's own rule of who sees whom: a class's student sees only themselves and the teacher, the teacher sees everyone.

## How totals are made

There is one record of progress, the app's synced records; nobody submits a score.

- The Worker (`worker/src/leaderboard.ts`) works a learner's totals out from their `review`, `listen`, `session` and `focus` records with SQL that follows `summarizeActivity`.
- For joined learners the totals are kept in `leaderboard_totals` (migration `0009_leaderboard.sql`), keyed by period: a week by its Monday (`yyyy-mm-dd`), a month as `yyyy-mm`. Each sync refreshes the weeks and months its records fall in; reading a board refreshes the caller's own. So an app-wide board is one indexed read.
- A circle's board is worked out on reading, for at most 60 members.

API, signed in: `GET /v1/leaderboard?board=study|focus&period=<key>`, `PUT /v1/leaderboard/me {on, periods}`, `GET /v1/circles/<id>/leaderboard?board=&period=`. Deleting the account deletes both tables' rows.

## In the app

`LeaderboardScreen` (`lib/features/leaderboard/`) opens from the garden (Tập trung), Thống kê (Học tập) and each group or class. Tabs choose the board and the period. The top three stand on a podium whose steps grow in turn and whose learners pop onto them; the other places slide in one after another; with reduced motion all of it is still. The learner's own place is highlighted, or shown in a bar below when the list doesn't reach it. Signed out, the screen asks to sign in from Profile and shows only the learner's own time, as the device counts it (`AppState.myTotals`).
