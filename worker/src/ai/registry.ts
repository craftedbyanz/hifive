import type { Env } from "../env";
import { AiError, aiProviderNames, type AiProvider, type AiProviderName, type AiRequest } from "./provider";
import { AnthropicProvider } from "./providers/anthropic";
import { OpenAiProvider } from "./providers/openai";
import { WorkersAiProvider } from "./providers/workers-ai";
import { modelOverrideKey, taskModels } from "./tasks";

/** A task's model override from the environment, if set. */
function override(env: Env, r: AiRequest): string | undefined {
  const v = (env as unknown as Record<string, unknown>)[modelOverrideKey(r.task)];
  return typeof v === "string" && v.trim() !== "" ? v.trim() : undefined;
}

/** The provider `AI_PROVIDER` names, Workers AI when unset or unknown. */
export function configuredProvider(env: Env): AiProviderName {
  const v = env.AI_PROVIDER?.trim().toLowerCase();
  return (aiProviderNames as readonly string[]).includes(v ?? "") ? (v as AiProviderName) : "workers-ai";
}

function workersAi(env: Env): AiProvider {
  return new WorkersAiProvider(env.AI, (r) => override(env, r) ?? taskModels[r.task].workersAi);
}

/**
 * Answers with [primary], and with [backup] when [primary] is unavailable
 * (down, rate limited, misconfigured). A refusal stands.
 */
export function withBackup(primary: AiProvider, backup: AiProvider): AiProvider {
  return {
    name: primary.name,
    async complete(r) {
      try {
        return await primary.complete(r);
      } catch (e) {
        if (e instanceof AiError && e.kind === "refused") throw e;
        console.error(`ai ${primary.name} failed for ${r.task}; using ${backup.name}`, e instanceof Error ? e.message : e);
        return backup.complete(r);
      }
    },
  };
}

/**
 * The AI the Worker answers with: `AI_PROVIDER` (`workers-ai` by default,
 * `anthropic`, `openai`), each task on its model from `tasks.ts` unless
 * `AI_MODEL_<TASK>` says otherwise. A provider without its key, or OpenAI
 * without a model, is skipped for Workers AI, which also stands in when the
 * chosen provider fails.
 */
export function aiFor(env: Env): AiProvider {
  const backup = workersAi(env);
  switch (configuredProvider(env)) {
    case "anthropic": {
      const key = env.ANTHROPIC_API_KEY;
      if (!key) return backup;
      const claude = new AnthropicProvider(key, (r) => {
        const m = taskModels[r.task].anthropic;
        return { model: override(env, r) ?? m.model, effort: m.effort };
      });
      return withBackup(claude, backup);
    }
    case "openai": {
      const key = env.OPENAI_API_KEY;
      const model = env.OPENAI_MODEL?.trim();
      if (!key || !model) return backup;
      return withBackup(new OpenAiProvider(key, (r) => override(env, r) ?? model), backup);
    }
    case "workers-ai":
      return backup;
  }
}
