import { env } from "cloudflare:test";
import { beforeEach, describe, expect, it } from "vitest";

import { deleteAccount } from "../src/account";
import { fakeAi } from "../src/ai/fake";
import { createHandler } from "../src/index";
import { parseReading, parseRecall, readingLimits } from "../src/reading";
import { keys, token } from "./helpers";

let reply: string | Error = "";
let clock = new Date("2026-12-03T09:00:00Z");
const ai = fakeAi(() => reply);
const asked = ai.asked;
const api = createHandler(keys, () => clock, () => ai);

const text =
  "Today is November 26th. It snowed all day today. The snow is beautiful. My mom doesn't like the snow. " +
  "My mom has to shovel the driveway. My sister and I get to play.";
const item = {
  language: "en",
  level: "A1",
  title: "First snowfall",
  text,
  questions: ["Who likes the snow?", "  "],
  summary: "It snowed all day. My dad shovels the driveway and the kids play.",
};
const good = {
  coverage: 64.4,
  accuracy: 120,
  missed: ["The mother doesn't like the snow.", "", "The date is November 26th."],
  mistakes: [
    { said: "My dad shovels the driveway", fix: "The mom shovels the driveway." },
    { said: "not in the summary", fix: "x" },
  ],
  answers: ["The sister and the narrator.", "extra"],
  note: "Bạn nhớ ý chính khá tốt.",
};

beforeEach(() => {
  reply = JSON.stringify(good);
  asked.length = 0;
  clock = new Date("2026-12-03T09:00:00Z");
});

async function recall(uid: string | null, body: unknown, method = "POST") {
  const res = await api.fetch(
    new Request("https://api.test/v1/reading/recall", {
      method,
      headers: {
        "content-type": "application/json",
        ...(uid ? { authorization: `Bearer ${await token(uid)}` } : {}),
      },
      body: method === "POST" ? JSON.stringify(body) : undefined,
    }),
    env,
  );
  return { status: res.status, body: (await res.json()) as any };
}

describe("reading recall", () => {
  it("needs a signed-in caller, POST and a fair summary", async () => {
    expect((await recall(null, item)).status).toBe(401);
    expect((await recall("u1", item, "GET")).status).toBe(405);
    for (const [bad, detail] of [
      [{ ...item, summary: "short" }, "too_short"],
      [{ ...item, summary: "x".repeat(readingLimits.maxSummary + 1) }, "too_long"],
      [{ ...item, text: "Too short." }, "text"],
      [{ ...item, title: "" }, "title"],
      [{ ...item, questions: ["a", "b", "c", "d"] }, "questions"],
      [{ ...item, language: "fr" }, "language"],
    ] as const) {
      const r = await recall("u1", bad);
      expect(r.status, detail).toBe(400);
      expect(r.body.detail).toBe(detail);
    }
    expect(asked).toHaveLength(0);
  });

  it("asks the readingRecall task and keeps only what the summary supports", async () => {
    const r = await recall("u1", item);
    expect(r.status).toBe(200);
    expect(r.body.left).toBe(readingLimits.perDay - 1);
    expect(asked[0].task).toBe("readingRecall");
    const prompt = asked[0].messages.map((m) => m.content).join("\n");
    expect(prompt).toContain("Title: First snowfall");
    expect(prompt).toContain("1. Who likes the snow?");
    expect(prompt).not.toContain("2. ");
    expect(r.body.recall).toEqual({
      coverage: 64,
      accuracy: 100,
      missed: ["The mother doesn't like the snow.", "The date is November 26th."],
      mistakes: [good.mistakes[0]],
      answers: ["The sister and the narrator."],
      note: good.note,
    });
  });

  it("gives back checks the AI couldn't give, and stops at the day's limit", async () => {
    reply = new Error("down");
    expect((await recall("u2", item)).status).toBe(503);
    reply = "not json";
    expect((await recall("u2", item)).status).toBe(502);
    reply = JSON.stringify(good);
    for (let i = 0; i < readingLimits.perDay; i++) expect((await recall("u2", item)).status).toBe(200);
    expect((await recall("u2", item)).status).toBe(429);
    clock = new Date("2026-12-04T00:00:01Z");
    expect((await recall("u2", item)).status).toBe(200);
    await deleteAccount(env.DB, "u2");
    const row = await env.DB.prepare("SELECT count(*) AS n FROM reading_usage WHERE uid = 'u2'").first<{ n: number }>();
    expect(row?.n).toBe(0);
  });

  it("refuses a reply without scores", () => {
    expect(parseRecall('{"coverage": 50}', parseReading(item) as any)).toBeNull();
  });
});
