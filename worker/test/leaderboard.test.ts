import { env } from "cloudflare:test";
import { describe, expect, it } from "vitest";

import { periodRange, periodsOf, totals } from "../src/leaderboard";
import { handler, hlc, rec, syncAs, token } from "./helpers";

async function req(method: string, path: string, uid: string, body?: unknown) {
  const res = await handler.fetch(
    new Request(`https://api.test${path}`, {
      method,
      headers: { "content-type": "application/json", authorization: `Bearer ${await token(uid)}` },
      body: body === undefined ? undefined : JSON.stringify(body),
    }),
    env,
  );
  return { status: res.status, body: (await res.json()) as any };
}

const week = "2026-11-30";
const month = "2026-12";
let stamp = 1;

/** Syncs [uid]'s name and some study, as the app would. */
async function study(
  uid: string,
  name: string,
  o: { answers?: [string, number | null][]; heard?: [string, number][]; focus?: [string, number, string][] },
) {
  await syncAs(uid, "d", 0, [
    rec("setting", "name", { v: name }, hlc(stamp++)),
    rec("setting", "avatar", { v: "oak" }, hlc(stamp++)),
    ...(o.answers ?? []).map(([at, ms], i) =>
      rec("review", `${uid}-r${stamp}-${i}`, { wordId: "w", at, rating: 2, ...(ms === null ? {} : { ms }) }, hlc(stamp++)),
    ),
    ...(o.heard ?? []).map(([day, heard]) =>
      rec("listen", `vid@${day}`, { pos: heard, heard, done: false, at: "x" }, hlc(stamp++)),
    ),
    ...(o.focus ?? []).map(([start, minutes, outcome], i) => {
      const end = new Date(new Date(`${start}Z`).getTime() + minutes * 60000).toISOString().slice(0, 23);
      return rec("focus", `${uid}-f${stamp}-${i}`, { start, end, planned: minutes, tag: "english", species: "oak", outcome }, hlc(stamp++));
    }),
  ]);
}

describe("periods", () => {
  it("are a week from its Monday or a calendar month", () => {
    expect(periodRange(week)).toEqual(["2026-11-30", "2026-12-07"]);
    expect(periodRange("2026-12")).toEqual(["2026-12-01", "2027-01-01"]);
    expect(periodRange("2026-02-30")).toBeNull();
    expect(periodRange("2026-13")).toBeNull();
    expect(periodsOf("2026-12-02")).toEqual(["2026-11-30", "2026-12"]);
    expect(periodsOf("2026-12-06")).toEqual(["2026-11-30", "2026-12"]);
    expect(periodsOf("2026-11-30")).toEqual(["2026-11-30", "2026-11"]);
  });
});

describe("totals", () => {
  it("count study and focus the way the app's Thống kê does", async () => {
    await study("u1", "Lan", {
      // 20 s, 1 min at most, 12 s untimed; last week's doesn't count.
      answers: [
        ["2026-12-01T08:00:00.000", 20000],
        ["2026-12-01T08:01:00.000", 300000],
        ["2026-12-02T09:00:00.000", null],
        ["2026-11-29T09:00:00.000", 30000],
      ],
      // A day under ten seconds doesn't count.
      heard: [
        ["2026-12-02", 120],
        ["2026-12-03", 5],
      ],
      focus: [
        ["2026-12-01T10:00:00.000", 25, "done"],
        ["2026-12-01T11:00:00.000", 25, "withered"],
      ],
    });
    expect(await totals(env.DB, "u1", week)).toEqual({ study: 20 + 60 + 12 + 120, focus: 25 });
    expect((await totals(env.DB, "u1", "2026-11")).study).toBe(30);
  });
});

describe("the app-wide boards", () => {
  it("list only learners who joined, best first, and the caller's place", async () => {
    await req("PUT", "/v1/leaderboard/me", "u1", { on: true, periods: [week, month] });
    await req("PUT", "/v1/leaderboard/me", "u2", { on: true, periods: [week, month] });
    await study("u1", "Lan", { heard: [["2026-12-01", 600]], focus: [["2026-12-01T10:00:00.000", 50, "done"]] });
    await study("u2", "Minh", { heard: [["2026-12-02", 900]], focus: [["2026-12-02T10:00:00.000", 25, "done"]] });
    // Not joined: studies more, but isn't listed.
    await study("u3", "Hà", { heard: [["2026-12-02", 3000]] });

    const s = await req("GET", `/v1/leaderboard?board=study&period=${week}`, "u1");
    expect(s.status).toBe(200);
    expect(s.body.entries.map((e: any) => [e.rank, e.name, e.value, e.me])).toEqual([
      [1, "Minh", 900, false],
      [2, "Lan", 600, true],
    ]);
    expect(s.body.entries[0].avatar).toBe("oak");
    expect(s.body.me).toEqual({ value: 600, rank: 2, joined: true });

    const f = await req("GET", `/v1/leaderboard?board=focus&period=${month}`, "u2");
    expect(f.body.entries.map((e: any) => [e.name, e.value])).toEqual([
      ["Lan", 50],
      ["Minh", 25],
    ]);
    expect(f.body.me.rank).toBe(2);

    // Someone not on the board sees their own total, without a rank.
    const h = await req("GET", `/v1/leaderboard?board=study&period=${week}`, "u3");
    expect(h.body.entries).toHaveLength(2);
    expect(h.body.me).toEqual({ value: 3000, rank: null, joined: false });

    // Leaving takes them off.
    await req("PUT", "/v1/leaderboard/me", "u2", { on: false });
    const after = await req("GET", `/v1/leaderboard?board=study&period=${week}`, "u1");
    expect(after.body.entries.map((e: any) => e.name)).toEqual(["Lan"]);
  });

  it("refuse a period that isn't a week or a month", async () => {
    expect((await req("GET", "/v1/leaderboard?board=study&period=soon", "u1")).status).toBe(400);
    expect((await req("PUT", "/v1/leaderboard/me", "u1", { periods: [] })).status).toBe(400);
  });

  it("forget a deleted account", async () => {
    await req("PUT", "/v1/leaderboard/me", "u1", { on: true, periods: [week] });
    await study("u1", "Lan", { heard: [["2026-12-01", 600]] });
    expect((await req("DELETE", "/v1/account", "u1")).status).toBe(200);
    const left = await env.DB.prepare("SELECT COUNT(*) AS n FROM leaderboard_totals").first<{ n: number }>();
    expect(left?.n).toBe(0);
  });
});

describe("a circle's board", () => {
  it("ranks every member of a group, and only themselves and the teacher for a student", async () => {
    const group = (await req("POST", "/v1/circles", "u1", { name: "Nhóm", goal: 3 })).body.circle;
    await req("POST", "/v1/circles/join", "u2", { code: group.code });
    await study("u1", "Lan", { heard: [["2026-12-01", 100]] });
    await study("u2", "Minh", { heard: [["2026-12-01", 200]] });
    const g = await req("GET", `/v1/circles/${group.id}/leaderboard?board=study&period=${week}`, "u1");
    expect(g.body.entries.map((e: any) => [e.rank, e.name, e.value, e.me])).toEqual([
      [1, "Minh", 200, false],
      [2, "Lan", 100, true],
    ]);

    const cls = (await req("POST", "/v1/circles", "u1", { kind: "class", name: "Lớp", goal: 3 })).body.circle;
    await req("POST", "/v1/circles/join", "u2", { code: cls.code });
    await req("POST", "/v1/circles/join", "u3", { code: cls.code });
    const student = await req("GET", `/v1/circles/${cls.id}/leaderboard?board=study&period=${week}`, "u2");
    expect(student.body.entries.map((e: any) => e.name).sort()).toEqual(["Lan", "Minh"]);
    const teacher = await req("GET", `/v1/circles/${cls.id}/leaderboard?board=study&period=${week}`, "u1");
    expect(teacher.body.entries).toHaveLength(3);

    expect((await req("GET", `/v1/circles/${group.id}/leaderboard?period=${week}`, "u9")).status).toBe(404);
  });
});
