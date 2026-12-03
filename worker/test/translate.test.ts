import { env } from "cloudflare:test";
import { beforeEach, describe, expect, it } from "vitest";

import { deleteAccount } from "../src/account";
import { fakeAi } from "../src/ai/fake";
import { createHandler } from "../src/index";
import { parseTranslation, translateLimits } from "../src/translate";
import { keys, token } from "./helpers";

let reply: string | Error = "";
let clock = new Date("2026-12-03T09:00:00Z");
const ai = fakeAi(() => reply);
const asked = ai.asked;
const api = createHandler(
  keys,
  () => clock,
  () => ai,
);

const item = {
  language: "en",
  text: "The snow is   beautiful,\nbut my mom doesn't like it.",
};

beforeEach(() => {
  reply = "Tuyết rất đẹp, nhưng mẹ tôi không thích nó.";
  asked.length = 0;
  clock = new Date("2026-12-03T09:00:00Z");
});

async function translate(uid: string | null, body: unknown, method = "POST") {
  const res = await api.fetch(
    new Request("https://api.test/v1/translate", {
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

describe("sentence translation", () => {
  it("needs a signed-in caller, POST and a sentence of fair length", async () => {
    expect((await translate(null, item)).status).toBe(401);
    expect((await translate("u1", item, "GET")).status).toBe(405);
    for (const [bad, detail] of [
      [{ ...item, text: "   " }, "text"],
      [{ ...item, text: "x".repeat(translateLimits.maxText + 1) }, "too_long"],
      [{ ...item, language: "fr" }, "language"],
    ] as const) {
      const r = await translate("u1", bad);
      expect(r.status, detail).toBe(400);
      expect(r.body.detail).toBe(detail);
    }
    expect(asked).toHaveLength(0);
  });

  it("asks the sentenceTranslation task with the sentence on one line", async () => {
    const r = await translate("u1", item);
    expect(r.status).toBe(200);
    expect(r.body).toEqual({ text: reply, left: translateLimits.perDay - 1 });
    expect(asked[0].task).toBe("sentenceTranslation");
    expect(asked[0].messages[0].content).toContain("Vietnamese");
    expect(asked[0].messages[1].content).toBe(
      "The snow is beautiful, but my mom doesn't like it.",
    );
  });

  it("gives back translations the AI couldn't give, and stops at the day's limit", async () => {
    reply = new Error("down");
    expect((await translate("u2", item)).status).toBe(503);
    reply = "  ";
    expect((await translate("u2", item)).status).toBe(502);
    reply = "Xin chào.";
    for (let i = 0; i < translateLimits.perDay; i++)
      expect((await translate("u2", item)).status).toBe(200);
    expect((await translate("u2", item)).status).toBe(429);
    clock = new Date("2026-12-04T00:00:01Z");
    expect((await translate("u2", item)).status).toBe(200);
    await deleteAccount(env.DB, "u2");
    const row = await env.DB.prepare(
      "SELECT count(*) AS n FROM translate_usage WHERE uid = 'u2'",
    ).first<{ n: number }>();
    expect(row?.n).toBe(0);
  });

  it("drops a label or quotes the model added", () => {
    expect(parseTranslation('Vietnamese: "Tuyết rất đẹp."')).toBe(
      "Tuyết rất đẹp.",
    );
    expect(parseTranslation("“Xin chào”")).toBe("Xin chào");
    expect(parseTranslation(' "" ')).toBeNull();
  });
});
