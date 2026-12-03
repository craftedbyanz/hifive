/**
 * The provider-neutral AI layer (docs/learning-methods-plan.md, "AI
 * providers"). Features ask for a task with their own prompt and read the
 * text that comes back; which provider and model answer is configuration
 * (`registry.ts`), so Workers AI, Claude or OpenAI can change places
 * without touching a feature.
 */

/** What the AI is asked to do; each task has its models in `tasks.ts`. */
export const aiTasks = [
  "deckWords",
  "journalReview",
  "speakingFeedback",
  "sentenceCombining",
  "readingRecall",
  "sentenceTranslation",
] as const;
export type AiTask = (typeof aiTasks)[number];

export const aiProviderNames = ["workers-ai", "anthropic", "openai"] as const;
export type AiProviderName = (typeof aiProviderNames)[number];

export interface AiMessage {
  role: "system" | "user";
  content: string;
}

export interface AiRequest {
  task: AiTask;
  /** System instructions first, then the user's turn. */
  messages: AiMessage[];
  /** The longest answer the feature expects, in tokens. */
  maxTokens: number;
}

export interface AiProvider {
  readonly name: AiProviderName;
  /** The reply's text, or throws an [AiError]. */
  complete(request: AiRequest): Promise<string>;
}

/**
 * Why a provider gave no answer: `unavailable` (down, rate limited, timed
 * out: another provider may answer), `refused` (the model declined), or
 * `config` (a missing or rejected key, an unknown model).
 */
export type AiErrorKind = "unavailable" | "refused" | "config";

export class AiError extends Error {
  constructor(
    readonly kind: AiErrorKind,
    message: string,
  ) {
    super(message);
    this.name = "AiError";
  }
}

/** The system instructions of [messages], joined, and the rest. */
export function splitSystem(messages: AiMessage[]): { system: string; turns: AiMessage[] } {
  return {
    system: messages
      .filter((m) => m.role === "system")
      .map((m) => m.content)
      .join("\n\n"),
    turns: messages.filter((m) => m.role !== "system"),
  };
}
