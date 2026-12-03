import type { AiTask } from "./provider";

/** Workers AI models: a small fast one for naming words, a larger one for judging. */
const llamaSmall = "@cf/meta/llama-3.1-8b-instruct-fp8-fast";
const llamaLarge = "@cf/meta/llama-3.3-70b-instruct-fp8-fast";

/** Claude's default model; a task can be moved to another with `AI_MODEL_<TASK>`. */
const claude = "claude-opus-5-5";

export type Effort = "low" | "medium" | "high";

export interface TaskModels {
  workersAi: string;
  anthropic: { model: string; effort: Effort };
  /**
   * OpenAI has no default here: its model is configuration
   * (`OPENAI_MODEL`, or `AI_MODEL_<TASK>`), so a model name is never guessed.
   */
}

/** Each task's models per provider. */
export const taskModels: Record<AiTask, TaskModels> = {
  deckWords: { workersAi: llamaSmall, anthropic: { model: claude, effort: "low" } },
  journalReview: { workersAi: llamaLarge, anthropic: { model: claude, effort: "medium" } },
  speakingFeedback: { workersAi: llamaLarge, anthropic: { model: claude, effort: "medium" } },
  sentenceCombining: { workersAi: llamaLarge, anthropic: { model: claude, effort: "medium" } },
  readingRecall: { workersAi: llamaLarge, anthropic: { model: claude, effort: "medium" } },
  sentenceTranslation: { workersAi: llamaLarge, anthropic: { model: claude, effort: "low" } },
};

/** The variable that overrides [task]'s model: `deckWords` → `AI_MODEL_DECK_WORDS`. */
export const modelOverrideKey = (task: AiTask) =>
  `AI_MODEL_${task.replace(/[A-Z]/g, (c) => `_${c}`).toUpperCase()}`;
