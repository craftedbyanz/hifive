import { env } from "cloudflare:test";
import { beforeEach, describe, expect, it } from "vitest";

import { deleteAccount } from "../src/account";
import { fakeAi } from "../src/ai/fake";
import { createHandler } from "../src/index";
import { parseFeedback, parseSpeaking, speakingLimits } from "../src/speaking";
import { keys, token } from "./helpers";

let reply: string | Error = "";
let clock = new Date("2026-12-03T09:00:00Z");
const ai = fakeAi(() => reply);
const asked = ai.asked;
const api = createHandler(keys, () => clock, () => ai);

const rounds = [
  { seconds: 240, transcript: "um my hometown is a small city it have many tree and um the people is friendly" },
  { seconds: 180, transcript: "my hometown is a small city it has many trees and the people are friendly" },
  { seconds: 120, transcript: "my hometown is small and green and people there are really friendly" },
];
const talk = { language: "en", level: "A2", topic: "Your hometown", rounds };
const good = {
  fluency: 72.6,
  vocabulary: 140,
  grammar: 61,
  progress: "Vòng 3 trôi chảy hơn hẳn.",
  tips: [
    { original: "it have many tree", better: "it has many trees", note: "Chủ ngữ số ít." },
    { original: "not said at all", better: "x", note: "" },
    { original: "small city", better: "small city", note: "" },
  ],
  summary: "Tốt lắm! Luyện thêm thì hiện tại đơn.",
};

beforeEach(() => {
  reply = "```json\n" + JSON.stringify(good) + "\n```";
  asked.length = 0;
  clock = new Date("2026-12-03T09:00:00Z");
});

async function feedback(uid: string | null, body: unknown, method = "POST") {
  const res = await api.fetch(
    new Request("https://api.test/v1/speaking/feedback", {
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

describe("speaking feedback", () => {
  it("needs a signed-in caller, POST and a fair talk", async () => {
    expect((await feedback(null, talk)).status).toBe(401);
    expect((await feedback("u1", talk, "GET")).status).toBe(405);
    for (const [bad, detail] of [
      [{ ...talk, rounds: [] }, "rounds"],
      [{ ...talk, rounds: [...rounds, ...rounds] }, "rounds"],
      [{ ...talk, rounds: [{ seconds: 10, transcript: "hi" }] }, "too_short"],
      [{ ...talk, rounds: [{ seconds: 10, transcript: "x".repeat(speakingLimits.maxChars + 1) }] }, "too_long"],
      [{ ...talk, topic: "" }, "topic"],
      [{ ...talk, language: "fr" }, "language"],
      [{ ...talk, rounds: [{ seconds: -1, transcript: rounds[0].transcript }] }, "seconds"],
    ] as const) {
      const r = await feedback("u1", bad);
      expect(r.status, detail).toBe(400);
      expect(r.body.detail).toBe(detail);
    }
    expect(asked).toHaveLength(0);
  });

  it("asks the speakingFeedback task and keeps only what the talk supports", async () => {
    const r = await feedback("u1", talk);
    expect(r.status).toBe(200);
    expect(r.body.left).toBe(speakingLimits.perDay - 1);
    expect(asked[0].task).toBe("speakingFeedback");
    const prompt = asked[0].messages.map((m) => m.content).join("\n");
    expect(prompt).toContain("Round 3 (120 seconds)");
    expect(prompt).toContain("Your hometown");
    const f = r.body.feedback;
    expect([f.fluency, f.vocabulary, f.grammar]).toEqual([73, 100, 61]);
    expect(f.tips).toEqual([good.tips[0]]);
    expect(f.progress).toBe(good.progress);
  });

  it("allows a few a day and gives back what the AI couldn't give", async () => {
    reply = new Error("down");
    expect((await feedback("u2", talk)).status).toBe(503);
    reply = "no json here";
    expect((await feedback("u2", talk)).status).toBe(502);
    reply = JSON.stringify(good);
    for (let i = speakingLimits.perDay - 1; i >= 0; i--) {
      expect((await feedback("u2", talk)).body.left).toBe(i);
    }
    expect((await feedback("u2", talk)).status).toBe(429);
    clock = new Date("2026-12-04T00:00:01Z");
    expect((await feedback("u2", talk)).status).toBe(200);
  });

  it("forgets the account's usage when it is deleted", async () => {
    await feedback("u3", talk);
    await deleteAccount(env.DB, "u3");
    const row = await env.DB.prepare("SELECT count(*) AS n FROM speaking_usage WHERE uid = 'u3'").first<{ n: number }>();
    expect(row?.n).toBe(0);
  });

  it("parses a request and refuses a reply without scores", () => {
    expect(typeof parseSpeaking(talk)).toBe("object");
    expect(parseFeedback('{"fluency": 50}', parseSpeaking(talk) as any)).toBeNull();
  });
});
