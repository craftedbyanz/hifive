import { env } from "cloudflare:test";
import { beforeEach, describe, expect, it } from "vitest";

import { deleteAccount } from "../src/account";
import { dictionaryLimits, missLimits } from "../src/dictionary";
import { createHandler } from "../src/index";
import { keys, token } from "./helpers";

let clock = new Date("2026-11-29T09:00:00Z");
const api = createHandler(keys, () => clock);

const run = [{ id: "en:run:verb:1", word: "run", pos: "VERB", senses: [{ vi: ["chạy"], def: "To move fast." }] }];

beforeEach(async () => {
  clock = new Date("2026-11-29T09:00:00Z");
  await env.DB.batch([
    env.DB.prepare("INSERT INTO dictionary_entry (pair, norm, version, body) VALUES ('en-vi', 'run', 3, ?1)").bind(
      JSON.stringify(run),
    ),
    env.DB.prepare("INSERT INTO dictionary_entry (pair, norm, version, body) VALUES ('en-vi', 'go', 3, '[]')"),
  ]);
});

async function look(uid: string | null, query: string, pair = "en-vi", method = "GET") {
  const res = await api.fetch(
    new Request(`https://api.test/v1/dictionary/${pair}?${query}`, {
      method,
      headers: uid ? { authorization: `Bearer ${await token(uid)}` } : {},
    }),
    env,
  );
  return { status: res.status, body: (await res.json()) as any, cache: res.headers.get("cache-control") };
}

describe("full dictionary entries", () => {
  it("needs a signed-in caller, GET, a known pair shape and keys", async () => {
    expect((await look(null, "key=run")).status).toBe(401);
    expect((await look("u1", "key=run", "en-vi", "POST")).status).toBe(405);
    expect((await look("u1", "key=run", "english")).status).toBe(404);
    expect((await look("u1", "")).status).toBe(400);
    expect((await look("u1", "key=" + "x".repeat(81))).status).toBe(400);
    const many = Array.from({ length: dictionaryLimits.keysPerCall + 1 }, (_, i) => `key=w${i}`).join("&");
    expect((await look("u1", many)).body).toEqual({ error: "invalid_request", detail: "too_many_keys" });
  });

  it("gives the entries it has, by key, never cached", async () => {
    const res = await look("u1", "key=run&key=go&key=nothing&key=run");
    expect(res.status).toBe(200);
    expect(res.cache).toBe("no-store");
    expect(res.body).toEqual({ words: { run: { version: 3, entries: run }, go: { version: 3, entries: [] } } });
    expect((await look("u1", "key=run", "en-ko")).body).toEqual({ words: {} });
  });

  it("stops an account at the day's allowance, and starts again the next day", async () => {
    const batch = Array.from({ length: dictionaryLimits.keysPerCall }, (_, i) => `key=w${i}`).join("&");
    for (let i = 0; i < dictionaryLimits.perDay / dictionaryLimits.keysPerCall; i++) {
      expect((await look("u1", batch)).status).toBe(200);
    }
    expect(await look("u1", "key=run")).toMatchObject({ status: 429, body: { error: "daily_limit" } });
    // Other accounts aren't affected; the refused call didn't count.
    expect((await look("u2", "key=run")).status).toBe(200);
    clock = new Date("2026-11-30T00:00:01Z");
    expect((await look("u1", "key=run")).status).toBe(200);
  });
});

async function miss(uid: string | null, body: unknown, pair = "en-vi", method = "POST") {
  const res = await api.fetch(
    new Request(`https://api.test/v1/dictionary/${pair}/misses`, {
      method,
      headers: { "content-type": "application/json", ...(uid ? { authorization: `Bearer ${await token(uid)}` } : {}) },
      body: method === "POST" ? JSON.stringify(body) : undefined,
    }),
    env,
  );
  return { status: res.status, body: (await res.json()) as any };
}

async function missed() {
  const { results } = await env.DB.prepare(
    "SELECT pair, query, uid, version, first_day, last_day, days FROM dictionary_miss ORDER BY uid, query",
  ).all();
  return results;
}

describe("missing words", () => {
  it("needs a signed-in caller, POST, a known pair shape and a valid body", async () => {
    expect((await miss(null, { version: 3, queries: ["zorb"] })).status).toBe(401);
    expect((await miss("u1", null, "en-vi", "GET")).status).toBe(405);
    expect((await miss("u1", { version: 3, queries: ["zorb"] }, "english")).status).toBe(404);
    expect((await miss("u1", { queries: ["zorb"] })).body).toEqual({ error: "invalid_request", detail: "version" });
    expect((await miss("u1", { version: 3, queries: "zorb" })).body).toEqual({
      error: "invalid_request",
      detail: "queries",
    });
    const many = Array.from({ length: missLimits.perCall + 1 }, (_, i) => `w${i}`);
    expect((await miss("u1", { version: 3, queries: many })).body).toEqual({
      error: "invalid_request",
      detail: "too_many_queries",
    });
  });

  it("keeps each query once per learner, however it was typed, counting the days", async () => {
    // Digits only, one letter and sentences are not words to add.
    const sent = { version: 3, queries: ["  Zorbing ", "zorbing", "ZORB  ball", "123", "x", "a".repeat(41)] };
    expect(await miss("u1", sent)).toEqual({ status: 200, body: { kept: 2 } });
    await miss("u1", { version: 3, queries: ["zorbing"] });
    clock = new Date("2026-12-01T08:00:00Z");
    await miss("u1", { version: 4, queries: ["zorbing"] });
    await miss("u2", { version: 3, queries: ["zorbing"] });
    expect(await missed()).toEqual([
      { pair: "en-vi", query: "zorb ball", uid: "u1", version: 3, first_day: "2026-11-29", last_day: "2026-11-29", days: 1 },
      { pair: "en-vi", query: "zorbing", uid: "u1", version: 4, first_day: "2026-11-29", last_day: "2026-12-01", days: 2 },
      { pair: "en-vi", query: "zorbing", uid: "u2", version: 3, first_day: "2026-12-01", last_day: "2026-12-01", days: 1 },
    ]);
  });

  it("keeps at most the day's allowance an account, and goes with the account", async () => {
    for (let i = 0; i < missLimits.perDay / missLimits.perCall; i++) {
      const queries = Array.from({ length: missLimits.perCall }, (_, j) => `word${i}x${j}`.replace(/\d/g, (d) => "abcdefghij"[+d]));
      expect((await miss("u1", { version: 3, queries })).body).toEqual({ kept: missLimits.perCall });
    }
    expect((await miss("u1", { version: 3, queries: ["zorbing"] })).body).toEqual({ kept: 0 });
    expect((await miss("u2", { version: 3, queries: ["zorbing"] })).body).toEqual({ kept: 1 });
    await deleteAccount(env.DB, "u1");
    expect((await missed()).map((r: any) => r.uid)).toEqual(["u2"]);
  });
});
