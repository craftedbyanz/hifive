/**
 * Runs the journal review over eval/journal-cases.json with several models
 * and prints how each did (eval/README.md). It calls the real providers with
 * the production prompt and parser, so it costs money: run it on purpose,
 * `npm run eval:journal`, never from the tests.
 */
import { mkdirSync, writeFileSync } from "node:fs";
import { it } from "vitest";

import type { AiProvider } from "../src/ai/provider";
import { AnthropicProvider } from "../src/ai/providers/anthropic";
import { OpenAiProvider } from "../src/ai/providers/openai";
import { WorkersAiProvider } from "../src/ai/providers/workers-ai";
import type { Effort } from "../src/ai/tasks";
import { journalLimits, journalPrompt, parseReview, type JournalRequest } from "../src/journal";
import cases from "./journal-cases.json";
import { scoreCase, totals, type CaseScore, type JournalCase } from "./journal-score";

const env = process.env;

/** USD per million tokens, input and output (Claude's list prices, November 2026). */
const prices: Record<string, [number, number]> = {
  "claude-haiku-5-5": [0.1, 0.5],
  "claude-sonnet-5-5": [2, 10],
  "claude-opus-5-5": [4, 20],
};

interface Usage {
  input: number;
  output: number;
}

interface Config {
  label: string;
  model: string;
  /** A provider that adds each answer's token counts to [usage]. */
  make(usage: Usage[]): AiProvider;
}

/** Claude through the production provider; its fetch records token counts. */
function claude(model: string, effort: Effort): Config {
  return {
    label: `${model} ${effort}`,
    model,
    make: (usage) =>
      // Without a key the SDK finds credentials itself (`ant auth login`).
      new AnthropicProvider(env.ANTHROPIC_API_KEY as string, () => ({ model, effort }), async (input, init) => {
        const res = await fetch(input, init);
        const body = (await res.clone().json().catch(() => ({}))) as {
          usage?: { input_tokens?: number; output_tokens?: number };
        };
        if (body.usage) usage.push({ input: body.usage.input_tokens ?? 0, output: body.usage.output_tokens ?? 0 });
        return res;
      }),
  };
}

/** Workers AI over Cloudflare's REST API, standing in for the binding. */
function workersAi(model: string): Config {
  const ai = {
    async run(m: string, input: unknown) {
      const res = await fetch(
        `https://api.cloudflare.com/client/v4/accounts/${env.CLOUDFLARE_ACCOUNT_ID}/ai/run/${m}`,
        {
          method: "POST",
          headers: { authorization: `Bearer ${env.CLOUDFLARE_API_TOKEN}`, "content-type": "application/json" },
          body: JSON.stringify(input),
        },
      );
      if (!res.ok) throw new Error(`workers ai ${res.status}`);
      return ((await res.json()) as { result?: unknown }).result;
    },
  } as unknown as Ai;
  return { label: model.replace("@cf/meta/", ""), model, make: () => new WorkersAiProvider(ai, () => model) };
}

function openAi(model: string): Config {
  return { label: model, model, make: () => new OpenAiProvider(env.OPENAI_API_KEY ?? "", () => model) };
}

/**
 * The configurations to compare: `EVAL_CONFIGS` lists them
 * (`anthropic:<model>:<effort>`, `workers-ai:<model>`, `openai:<model>`),
 * else Claude's three models and whatever else has its keys.
 */
function configs(): Config[] {
  const listed = env.EVAL_CONFIGS?.split(",").map((s) => s.trim()).filter(Boolean);
  if (listed?.length) {
    return listed.map((s) => {
      const [provider, ...rest] = s.split(":");
      if (provider === "anthropic") return claude(rest[0], (rest[1] ?? "medium") as Effort);
      if (provider === "workers-ai") return workersAi(rest.join(":"));
      if (provider === "openai") return openAi(rest.join(":"));
      throw new Error(`unknown config ${s}`);
    });
  }
  const out = [
    claude("claude-haiku-5-5", "low"),
    claude("claude-haiku-5-5", "medium"),
    claude("claude-sonnet-5-5", "medium"),
    claude("claude-opus-5-5", "medium"),
  ];
  if (env.CLOUDFLARE_ACCOUNT_ID && env.CLOUDFLARE_API_TOKEN) {
    out.push(workersAi("@cf/meta/llama-3.3-70b-instruct-fp8-fast"));
  }
  if (env.OPENAI_API_KEY && env.OPENAI_MODEL) out.push(openAi(env.OPENAI_MODEL));
  return out;
}

interface CaseRun {
  id: string;
  ms: number;
  /** Null when the reply wasn't a review (production answers 502). */
  score: CaseScore | null;
  error?: string;
}

/** [run] over [items], [limit] at a time, results in order. */
async function pool<T, R>(items: T[], limit: number, run: (t: T) => Promise<R>): Promise<R[]> {
  const out: R[] = new Array(items.length);
  let next = 0;
  await Promise.all(
    Array.from({ length: Math.min(limit, items.length) }, async () => {
      while (next < items.length) {
        const i = next++;
        out[i] = await run(items[i]);
      }
    }),
  );
  return out;
}

async function runConfig(config: Config, all: JournalCase[]) {
  const usage: Usage[] = [];
  const provider = config.make(usage);
  const runs = await pool(all, 4, async (c): Promise<CaseRun> => {
    const request: JournalRequest = { language: "en", level: c.level as JournalRequest["level"], text: c.text };
    const started = Date.now();
    try {
      const reply = await provider.complete({
        task: "journalReview",
        messages: journalPrompt(request),
        maxTokens: journalLimits.maxTokens,
      });
      const review = parseReview(reply, c.text);
      return { id: c.id, ms: Date.now() - started, score: review && scoreCase(c, review.issues) };
    } catch (e) {
      return { id: c.id, ms: Date.now() - started, score: null, error: e instanceof Error ? e.message : String(e) };
    }
  });
  const answered = runs.filter((r) => r.score !== null);
  const t = totals(
    all.filter((_, i) => runs[i].score !== null),
    answered.map((r) => r.score!),
  );
  const tokens = usage.reduce((a, u) => ({ input: a.input + u.input, output: a.output + u.output }), { input: 0, output: 0 });
  const price = prices[config.model];
  const perReview = price && usage.length
    ? (tokens.input * price[0] + tokens.output * price[1]) / 1e6 / usage.length
    : null;
  const ms = runs.map((r) => r.ms).sort((a, b) => a - b);
  return { config: config.label, runs, totals: t, failed: runs.length - answered.length, tokens, perReview, medianMs: ms[ms.length >> 1] };
}

const pct = (v: number) => `${(v * 100).toFixed(1)}%`;

function report(results: Awaited<ReturnType<typeof runConfig>>[], all: JournalCase[]): string {
  const lines = [
    `# Journal review eval, ${new Date().toISOString()}`,
    "",
    `${all.length} cases, ${all.filter((c) => c.errors.length === 0).length} without mistakes.`,
    "",
    "| Config | F0.5 | Precision | Recall | Fixed as expected | Flags on clean entries | Failed | Median time | USD per review |",
    "|---|---|---|---|---|---|---|---|---|",
    ...results.map((r) =>
      r.failed === r.runs.length
        ? `| ${r.config} | - | - | - | - | - | ${r.failed} | - | - |`
        : `| ${r.config} | ${pct(r.totals.f05)} | ${pct(r.totals.precision)} | ${pct(r.totals.recall)} | ` +
        `${pct(r.totals.fixRate)} | ${r.totals.cleanFlags} | ${r.failed} | ${(r.medianMs / 1000).toFixed(1)} s | ` +
        `${r.perReview === null ? "-" : r.perReview.toFixed(5)} |`,
    ),
    "",
    "## To check by hand",
    "",
    "False flags are either over-corrections or real mistakes the case lacks; add the latter to journal-cases.json.",
  ];
  for (const r of results) {
    lines.push("", `### ${r.config}`, "");
    for (const run of r.runs) {
      if (run.score === null) {
        lines.push(`- **${run.id}**: no review (${run.error ?? "reply was not the JSON asked for"})`);
        continue;
      }
      for (const f of run.score.falseFlags) lines.push(`- **${run.id}** flagged "${f.original}" → "${f.fix}"`);
      for (const m of run.score.missed) lines.push(`- **${run.id}** missed "${m.wrong}"`);
    }
  }
  return lines.join("\n") + "\n";
}

it("compares models on the journal cases", { timeout: 60 * 60 * 1000 }, async () => {
  const all = cases as JournalCase[];
  const results = [];
  for (const config of configs()) {
    console.log(`running ${config.label}…`);
    results.push(await runConfig(config, all));
  }
  const text = report(results, all);
  mkdirSync("eval/results", { recursive: true });
  const file = `eval/results/journal-${new Date().toISOString().replace(/[:.]/g, "-")}`;
  writeFileSync(`${file}.md`, text);
  writeFileSync(`${file}.json`, JSON.stringify(results, null, 2));
  console.log(text.split("## To check by hand")[0]);
  console.log(`Full report: ${file}.md`);
});
