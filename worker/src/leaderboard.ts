/**
 * Leaderboards (docs/leaderboard-plan.md): time spent studying (reviews,
 * listening, lessons) and minutes of finished focus sessions, for a week or
 * a month. Totals are worked out from the records the app already syncs,
 * the way its Thống kê counts them, so there is one record of progress.
 *
 * - The app-wide boards list only learners who joined them, by the name
 *   they gave their profile; joining or leaving is theirs to do.
 * - A circle's board lists its members, with the circle's own rule of who
 *   sees whom: a class's student sees only themselves and the teacher.
 */

import { addDays, memberId, membership, nameOf } from "./circles";

export type Board = "study" | "focus";

export const leaderboardLimits = { top: 50 } as const;

const weekPattern = /^\d{4}-\d{2}-\d{2}$/;
const monthPattern = /^\d{4}-(0[1-9]|1[0-2])$/;

/** The dates [period] covers, from inclusive to exclusive, or null. */
export function periodRange(period: string): [string, string] | null {
  if (weekPattern.test(period)) {
    const d = new Date(`${period}T00:00:00Z`);
    if (Number.isNaN(d.getTime()) || d.toISOString().slice(0, 10) !== period) return null;
    return [period, addDays(period, 7)];
  }
  if (monthPattern.test(period)) {
    const [y, m] = period.split("-").map(Number);
    const next = m === 12 ? `${y + 1}-01` : `${y}-${String(m + 1).padStart(2, "0")}`;
    return [`${period}-01`, `${next}-01`];
  }
  return null;
}

/** The week (its Monday) and month [date] (yyyy-mm-dd) falls in. */
export function periodsOf(date: string): [string, string] {
  const day = new Date(`${date}T00:00:00Z`).getUTCDay();
  return [addDays(date, -((day + 6) % 7)), date.slice(0, 7)];
}

/** Seconds of study and minutes of focus [uid] spent in [period]. */
export async function totals(
  db: D1Database,
  uid: string,
  period: string,
): Promise<{ study: number; focus: number }> {
  const range = periodRange(period);
  if (!range) return { study: 0, focus: 0 };
  // Answers count their time up to a minute, 12 s when untimed; listening
  // a day under ten seconds and unfinished focus sessions don't count.
  const row = await db
    .prepare(
      `SELECT
         (SELECT COALESCE(SUM(MIN(COALESCE(json_extract(data, '$.ms'), 12000), 60000)), 0) / 1000
            FROM records WHERE uid = ?1 AND kind = 'review' AND data IS NOT NULL
             AND json_extract(data, '$.rating') >= 0
             AND substr(json_extract(data, '$.at'), 1, 10) >= ?2
             AND substr(json_extract(data, '$.at'), 1, 10) < ?3)
       + (SELECT COALESCE(SUM(json_extract(data, '$.heard')), 0)
            FROM records WHERE uid = ?1 AND kind = 'listen' AND data IS NOT NULL
             AND json_extract(data, '$.heard') >= 10
             AND substr(id, -10) >= ?2 AND substr(id, -10) < ?3)
       + (SELECT COALESCE(SUM(json_extract(data, '$.seconds')), 0)
            FROM records WHERE uid = ?1 AND kind = 'session' AND data IS NOT NULL
             AND substr(json_extract(data, '$.date'), 1, 10) >= ?2
             AND substr(json_extract(data, '$.date'), 1, 10) < ?3) AS study,
         (SELECT COALESCE(SUM(CAST(ROUND((julianday(json_extract(data, '$.end'))
                   - julianday(json_extract(data, '$.start'))) * 86400) AS INTEGER) / 60), 0)
            FROM records WHERE uid = ?1 AND kind = 'focus' AND data IS NOT NULL
             AND json_extract(data, '$.outcome') = 'done'
             AND substr(json_extract(data, '$.end'), 1, 10) >= ?2
             AND substr(json_extract(data, '$.end'), 1, 10) < ?3) AS focus`,
    )
    .bind(uid, range[0], range[1])
    .first<{ study: number; focus: number }>();
  return { study: row?.study ?? 0, focus: row?.focus ?? 0 };
}

async function joined(db: D1Database, uid: string): Promise<boolean> {
  return (await db.prepare("SELECT 1 FROM leaderboard_players WHERE uid = ?1").bind(uid).first()) !== null;
}

/** Works out and keeps [uid]'s totals for [periods]. */
async function store(db: D1Database, uid: string, periods: Iterable<string>): Promise<void> {
  const put = db.prepare(
    `INSERT INTO leaderboard_totals (uid, period, study, focus) VALUES (?1, ?2, ?3, ?4)
     ON CONFLICT (uid, period) DO UPDATE SET study = excluded.study, focus = excluded.focus`,
  );
  const statements = [];
  for (const p of periods) {
    const t = await totals(db, uid, p);
    statements.push(put.bind(uid, p, t.study, t.focus));
  }
  if (statements.length > 0) await db.batch(statements);
}

/** The date a synced record of study happened on, if it is one. */
function studyDate(kind: string, id: string, data: Record<string, unknown> | null): string | null {
  if (data === null) return null;
  const field = { review: "at", session: "date", focus: "end" }[kind];
  const value = kind === "listen" ? id.slice(-10) : field ? data[field] : null;
  return typeof value === "string" && /^\d{4}-\d{2}-\d{2}/.test(value) ? value.slice(0, 10) : null;
}

/** After a sync: a player's totals for the weeks and months it touched. */
export async function afterSync(
  db: D1Database,
  uid: string,
  records: { kind: string; id: string; data: Record<string, unknown> | null }[],
): Promise<void> {
  const periods = new Set<string>();
  for (const r of records) {
    const date = studyDate(r.kind, r.id, r.data);
    if (date) for (const p of periodsOf(date)) periods.add(p);
  }
  if (periods.size === 0 || !(await joined(db, uid))) return;
  await store(db, uid, periods);
}

/**
 * Joins or leaves the app-wide boards. Joining works out the totals of
 * [periods] (the app's current week and month) at once.
 */
export async function setPlayer(
  db: D1Database,
  uid: string,
  on: boolean,
  periods: string[],
  now: Date,
): Promise<void> {
  if (!on) {
    await db.batch([
      db.prepare("DELETE FROM leaderboard_players WHERE uid = ?1").bind(uid),
      db.prepare("DELETE FROM leaderboard_totals WHERE uid = ?1").bind(uid),
    ]);
    return;
  }
  await db
    .prepare("INSERT INTO leaderboard_players (uid, joined_at) VALUES (?1, ?2) ON CONFLICT (uid) DO NOTHING")
    .bind(uid, now.toISOString())
    .run();
  await store(db, uid, periods.filter((p) => periodRange(p) !== null).slice(0, 4));
}

/** Checks a join request: `{ on, periods }`. */
export function parsePlayer(body: unknown): { on: boolean; periods: string[] } | string {
  if (typeof body !== "object" || body === null) return "body";
  const b = body as Record<string, unknown>;
  if (typeof b.on !== "boolean") return "on";
  const periods = Array.isArray(b.periods) ? b.periods.filter((p): p is string => typeof p === "string") : [];
  return { on: b.on, periods };
}

export interface Entry {
  rank: number;
  name: string;
  avatar: string;
  value: number;
  me: boolean;
}

async function avatarOf(db: D1Database, uid: string): Promise<string> {
  const row = await db
    .prepare("SELECT json_extract(data, '$.v') AS v FROM records WHERE uid = ?1 AND kind = 'setting' AND id = 'avatar'")
    .bind(uid)
    .first<{ v: string | null }>();
  return typeof row?.v === "string" ? row.v.slice(0, 40) : "";
}

/** Ranks [rows], best first; ties share a rank (1, 2, 2, 4). */
function ranked<T extends { value: number }>(rows: T[]): (T & { rank: number })[] {
  const sorted = [...rows].sort((a, b) => b.value - a.value);
  return sorted.map((r) => ({ ...r, rank: 1 + sorted.filter((o) => o.value > r.value).length }));
}

/**
 * The app-wide [board] for [period]: its top players with any time, and
 * the caller's own total, with their rank when they joined.
 */
export async function board(db: D1Database, uid: string, kind: Board, period: string) {
  if (!periodRange(period)) return null;
  const mine = await joined(db, uid);
  // The caller's own total is worked out fresh; others' are kept from sync.
  if (mine) await store(db, uid, [period]);
  const own = mine ? null : await totals(db, uid, period);
  const column = kind === "study" ? "study" : "focus";
  const { results } = await db
    .prepare(
      `SELECT t.uid, t.${column} AS value FROM leaderboard_totals t
         JOIN leaderboard_players p ON p.uid = t.uid
        WHERE t.period = ?1 AND t.${column} > 0
        ORDER BY t.${column} DESC, t.uid LIMIT ?2`,
    )
    .bind(period, leaderboardLimits.top)
    .all<{ uid: string; value: number }>();
  const entries: Entry[] = [];
  for (const r of ranked(results)) {
    entries.push({
      rank: r.rank,
      name: await nameOf(db, r.uid),
      avatar: await avatarOf(db, r.uid),
      value: r.value,
      me: r.uid === uid,
    });
  }
  let me: { value: number; rank: number | null; joined: boolean };
  if (mine) {
    const row = await db
      .prepare(`SELECT ${column} AS value FROM leaderboard_totals WHERE uid = ?1 AND period = ?2`)
      .bind(uid, period)
      .first<{ value: number }>();
    const value = row?.value ?? 0;
    const above = await db
      .prepare(
        `SELECT COUNT(*) AS n FROM leaderboard_totals t JOIN leaderboard_players p ON p.uid = t.uid
          WHERE t.period = ?1 AND t.${column} > ?2`,
      )
      .bind(period, value)
      .first<{ n: number }>();
    me = { value, rank: value > 0 ? 1 + (above?.n ?? 0) : null, joined: true };
  } else {
    me = { value: own![kind], rank: null, joined: false };
  }
  return { period, entries, me };
}

/** [circle]'s [board] for [period], as the caller may see its members. */
export async function circleBoard(db: D1Database, uid: string, circle: string, kind: Board, period: string) {
  if (!periodRange(period)) return null;
  const c = await membership(db, uid, circle);
  if (!c) return null;
  const uids = (
    await db
      .prepare("SELECT uid FROM circle_members WHERE circle_id = ?1 ORDER BY joined_at")
      .bind(circle)
      .all<{ uid: string }>()
  ).results.map((r) => r.uid);
  const teacher = c.kind === "class" && c.owner === uid;
  const visible = c.kind === "class" && !teacher ? uids.filter((u) => u === uid || u === c.owner) : uids;
  const rows = [];
  for (const u of visible) {
    rows.push({
      id: await memberId(circle, u),
      name: await nameOf(db, u),
      avatar: await avatarOf(db, u),
      value: (await totals(db, u, period))[kind],
      me: u === uid,
    });
  }
  return { period, entries: ranked(rows) };
}
