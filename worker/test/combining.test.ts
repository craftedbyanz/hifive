import { env } from "cloudflare:test";
import { beforeEach, describe, expect, it } from "vitest";

import { deleteAccount } from "../src/account";
import { fakeAi } from "../src/ai/fake";
import { combiningLimits, parseCheck, parseCombining } from "../src/combining";
import { createHandler } from "../src/index";
import { keys, token } from "./helpers";

let reply: string | Error = "";
let clock = new Date("2026-12-03T09:00:00Z");
const ai = fakeAi(() => reply);
const asked = ai.asked;
const api = createHandler(keys, () => clock, () => ai);

const item = {
  language: "en",
  level: "A2",
  pattern: "because",
  parts: ["I stayed home.", "It was raining."],
  models: ["I stayed home because it was raining."],
  answer: "Because it rain, I stayed home.",
};
const good = {
  score: 74.6,
  correct: false,
  note: "Đúng mẫu because, nhưng cần thì quá khứ: it was raining.",
  better: "Because it was raining, I stayed home.",
  alternatives: ["I stayed home because it was raining.", "It was raining, so I stayed home.", "It was raining, so I stayed home."],
};

beforeEach(() => {
  reply = JSON.stringify(good);
  asked.length = 0;
  clock = new Date("2026-12-03T09:00:00Z");
});

async function check(uid: string | null, body: unknown, method = "POST") {
  const res = await api.fetch(
    new Request("https://api.test/v1/combining/check", {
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

describe("combining checks", () => {
  it("needs a signed-in caller, POST and a fair item", async () => {
    expect((await check(null, item)).status).toBe(401);
    expect((await check("u1", item, "GET")).status).toBe(405);
    for (const [bad, detail] of [
      [{ ...item, parts: ["One."] }, "parts"],
      [{ ...item, parts: ["a", "b", "c", "d", "e"] }, "parts"],
      [{ ...item, answer: "ok" }, "too_short"],
      [{ ...item, answer: "x".repeat(combiningLimits.maxSentence + 1) }, "too_long"],
      [{ ...item, language: "fr" }, "language"],
      [{ ...item, models: [1] }, "models"],
    ] as const) {
      const r = await check("u1", bad);
      expect(r.status, detail).toBe(400);
      expect(r.body.detail).toBe(detail);
    }
    expect(asked).toHaveLength(0);
  });

  it("asks the sentenceCombining task and drops repeated alternatives", async () => {
    const r = await check("u1", item);
    expect(r.status).toBe(200);
    expect(r.body.left).toBe(combiningLimits.perDay - 1);
    expect(asked[0].task).toBe("sentenceCombining");
    const prompt = asked[0].messages.map((m) => m.content).join("\n");
    expect(prompt).toContain("Pattern to practise: because");
    expect(prompt).toContain("2. It was raining.");
    expect(r.body.check).toEqual({
      score: 75,
      correct: false,
      note: good.note,
      better: good.better,
      alternatives: ["It was raining, so I stayed home."],
    });
  });

  it("gives back checks the AI couldn't give, and stops at the day's limit", async () => {
    reply = new Error("down");
    expect((await check("u2", item)).status).toBe(503);
    reply = "{}";
    expect((await check("u2", item)).status).toBe(502);
    reply = JSON.stringify(good);
    for (let i = 0; i < combiningLimits.perDay; i++) expect((await check("u2", item)).status).toBe(200);
    expect((await check("u2", item)).status).toBe(429);
    await deleteAccount(env.DB, "u2");
    expect((await check("u2", item)).status).toBe(200);
  });

  it("reads a reply without a verdict from its score", () => {
    const r = parseCombining(item) as any;
    expect(parseCheck('{"score": 90}', r)?.correct).toBe(true);
    expect(parseCheck('{"score": 90}', r)?.better).toBe(item.answer);
    expect(parseCheck("nothing", r)).toBeNull();
  });
});
