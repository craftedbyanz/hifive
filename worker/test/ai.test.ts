import { env } from "cloudflare:test";
import { describe, expect, it } from "vitest";

import { AiError, aiFor, configuredProvider, modelOverrideKey, taskModels, withBackup, type AiRequest } from "../src/ai";
import { fakeAi } from "../src/ai/fake";
import { AnthropicProvider } from "../src/ai/providers/anthropic";
import { OpenAiProvider } from "../src/ai/providers/openai";
import { WorkersAiProvider } from "../src/ai/providers/workers-ai";
import type { Env } from "../src/env";

const ask: AiRequest = {
  task: "journalReview",
  messages: [
    { role: "system", content: "You review diaries." },
    { role: "user", content: "Today I go to school." },
  ],
  maxTokens: 1400,
};

/** A Workers AI binding that records the model asked and answers [text]. */
function binding(text: unknown = { response: "from llama" }) {
  const models: string[] = [];
  const ai = {
    run: async (model: string) => {
      models.push(model);
      return text;
    },
  } as unknown as Ai;
  return { ai, models };
}

function envWith(vars: Partial<Env>, ai: Ai): Env {
  return { ...(env as unknown as Env), AI: ai, ...vars };
}

/** A fetch that records each request body and answers with [status] and [body]. */
function recorder(status: number, body: unknown) {
  const sent: { url: string; headers: Headers; body: any }[] = [];
  const fetch = (async (input: RequestInfo | URL, init?: RequestInit) => {
    const req = new Request(input, init);
    sent.push({ url: req.url, headers: req.headers, body: await req.json() });
    return Response.json(body, { status, headers: { "request-id": "req_test" } });
  }) as typeof globalThis.fetch;
  return { fetch, sent };
}

describe("choosing the AI", () => {
  it("answers with Workers AI by default, each task on its own model", async () => {
    const { ai, models } = binding();
    const provider = aiFor(envWith({}, ai));
    expect(provider.name).toBe("workers-ai");
    expect(await provider.complete(ask)).toBe("from llama");
    await provider.complete({ ...ask, task: "deckWords" });
    expect(models).toEqual([taskModels.journalReview.workersAi, taskModels.deckWords.workersAi]);
  });

  it("lets one task use another model", async () => {
    const { ai, models } = binding();
    expect(modelOverrideKey("deckWords")).toBe("AI_MODEL_DECK_WORDS");
    const e = envWith({ AI_MODEL_DECK_WORDS: "@cf/other" } as Partial<Env>, ai);
    await aiFor(e).complete({ ...ask, task: "deckWords" });
    await aiFor(e).complete(ask);
    expect(models).toEqual(["@cf/other", taskModels.journalReview.workersAi]);
  });

  it("reads the provider's name loosely and keeps Workers AI for anything else", () => {
    const { ai } = binding();
    expect(configuredProvider(envWith({ AI_PROVIDER: " Anthropic " }, ai))).toBe("anthropic");
    expect(configuredProvider(envWith({ AI_PROVIDER: "gemini" }, ai))).toBe("workers-ai");
  });

  it("stays on Workers AI when the chosen provider has no key or no model", async () => {
    const { ai } = binding();
    expect(aiFor(envWith({ AI_PROVIDER: "anthropic" }, ai)).name).toBe("workers-ai");
    expect(aiFor(envWith({ AI_PROVIDER: "openai", OPENAI_API_KEY: "k" }, ai)).name).toBe("workers-ai");
    expect(aiFor(envWith({ AI_PROVIDER: "anthropic", ANTHROPIC_API_KEY: "k" }, ai)).name).toBe("anthropic");
    expect(aiFor(envWith({ AI_PROVIDER: "openai", OPENAI_API_KEY: "k", OPENAI_MODEL: "m" }, ai)).name).toBe("openai");
  });

  it("falls back when the provider is down, but a refusal stands", async () => {
    const backup = fakeAi(() => "backup");
    const down = withBackup(fakeAi(() => new AiError("unavailable", "503")), backup);
    expect(await down.complete(ask)).toBe("backup");
    const refusing = withBackup(fakeAi(() => new AiError("refused", "cyber")), backup);
    await expect(refusing.complete(ask)).rejects.toMatchObject({ kind: "refused" });
    expect(backup.asked).toHaveLength(1);
  });

  it("turns a failing Workers AI call into an unavailable error", async () => {
    const ai = { run: async () => Promise.reject(new Error("capacity")) } as unknown as Ai;
    const provider = new WorkersAiProvider(ai, () => "@cf/x");
    await expect(provider.complete(ask)).rejects.toMatchObject({ kind: "unavailable" });
  });
});

describe("Claude", () => {
  const claude = (fetch: typeof globalThis.fetch) =>
    new AnthropicProvider("sk-test", (r) => ({ ...taskModels[r.task].anthropic }), fetch);

  it("sends the system text apart, the task's model and effort, and the default fallback", async () => {
    const { fetch, sent } = recorder(200, {
      id: "msg_1",
      type: "message",
      role: "assistant",
      model: "claude-opus-5-5",
      content: [
        { type: "thinking", thinking: "", signature: "s" },
        { type: "text", text: '{"grammar": 80}' },
      ],
      stop_reason: "end_turn",
      stop_sequence: null,
      usage: { input_tokens: 10, output_tokens: 5 },
    });
    expect(await claude(fetch).complete(ask)).toBe('{"grammar": 80}');
    const [req] = sent;
    expect(req.url).toContain("/v1/messages");
    expect(req.headers.get("authorization")).toBe("Bearer sk-test");
    expect(req.headers.get("anthropic-beta")).toContain("server-side-fallback-2026-07-01");
    expect(req.body).toMatchObject({
      model: taskModels.journalReview.anthropic.model,
      system: "You review diaries.",
      messages: [{ role: "user", content: "Today I go to school." }],
      output_config: { effort: "medium" },
      fallbacks: "default",
    });
    expect(req.body.max_tokens).toBeGreaterThanOrEqual(ask.maxTokens);
  });

  it("names a refusal, a bad key and an outage apart", async () => {
    const refused = recorder(200, {
      id: "msg_2",
      type: "message",
      role: "assistant",
      model: "claude-opus-5-5",
      content: [],
      stop_reason: "refusal",
      stop_details: { type: "refusal", category: "cyber", explanation: null },
      stop_sequence: null,
      usage: { input_tokens: 10, output_tokens: 0 },
    });
    await expect(claude(refused.fetch).complete(ask)).rejects.toMatchObject({ kind: "refused" });
    const badKey = recorder(401, { type: "error", error: { type: "authentication_error", message: "bad key" } });
    await expect(claude(badKey.fetch).complete(ask)).rejects.toMatchObject({ kind: "config" });
    const down = recorder(529, { type: "error", error: { type: "overloaded_error", message: "busy" } });
    await expect(claude(down.fetch).complete(ask)).rejects.toMatchObject({ kind: "unavailable" });
  });
});

describe("OpenAI", () => {
  it("sends the messages to the configured model and reads the first choice", async () => {
    const { fetch, sent } = recorder(200, {
      choices: [{ finish_reason: "stop", message: { role: "assistant", content: "airport" } }],
    });
    const provider = new OpenAiProvider("sk-o", () => "my-model", fetch);
    expect(await provider.complete(ask)).toBe("airport");
    expect(sent[0].url).toBe("https://api.openai.com/v1/chat/completions");
    expect(sent[0].headers.get("authorization")).toBe("Bearer sk-o");
    expect(sent[0].body).toMatchObject({ model: "my-model", messages: ask.messages });
  });

  it("names a refusal, a bad key and an outage apart", async () => {
    const refusal = recorder(200, { choices: [{ finish_reason: "stop", message: { content: null, refusal: "no" } }] });
    await expect(new OpenAiProvider("k", () => "m", refusal.fetch).complete(ask)).rejects.toMatchObject({ kind: "refused" });
    const badKey = recorder(401, {});
    await expect(new OpenAiProvider("k", () => "m", badKey.fetch).complete(ask)).rejects.toMatchObject({ kind: "config" });
    const down = recorder(503, {});
    await expect(new OpenAiProvider("k", () => "m", down.fetch).complete(ask)).rejects.toMatchObject({ kind: "unavailable" });
  });
});
