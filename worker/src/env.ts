export interface Env {
  DB: D1Database;
  /** Workers AI: the default AI provider, and the backup of the others (`src/ai/`). */
  AI: Ai;
  /** The word catalog's files: `manifest.json` and `<lang>/<version>.json`. */
  CATALOG: Fetcher;
  /** The Firebase project whose ID tokens are accepted. */
  FIREBASE_PROJECT_ID: string;
  /** Which AI answers: `workers-ai` (default), `anthropic` or `openai`. */
  AI_PROVIDER?: string;
  /** Secrets, set with `npx wrangler secret put`. */
  ANTHROPIC_API_KEY?: string;
  OPENAI_API_KEY?: string;
  /** OpenAI's model for every task, unless `AI_MODEL_<TASK>` names another. */
  OPENAI_MODEL?: string;
}
