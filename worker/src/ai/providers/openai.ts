import { AiError, type AiProvider, type AiRequest } from "../provider";

/**
 * OpenAI's Chat Completions API over fetch. The key is a Worker secret
 * (`npx wrangler secret put OPENAI_API_KEY`) and the model is configuration
 * (`OPENAI_MODEL`, or `AI_MODEL_<TASK>`).
 */
export class OpenAiProvider implements AiProvider {
  readonly name = "openai";
  constructor(
    private readonly apiKey: string,
    private readonly modelFor: (r: AiRequest) => string,
    private readonly fetch: typeof globalThis.fetch = (...a) => globalThis.fetch(...a),
  ) {}

  async complete(r: AiRequest): Promise<string> {
    let res: Response;
    try {
      res = await this.fetch("https://api.openai.com/v1/chat/completions", {
        method: "POST",
        headers: { authorization: `Bearer ${this.apiKey}`, "content-type": "application/json" },
        body: JSON.stringify({
          model: this.modelFor(r),
          messages: r.messages,
          max_completion_tokens: Math.max(4000, r.maxTokens),
        }),
      });
    } catch (e) {
      throw new AiError("unavailable", e instanceof Error ? e.message : String(e));
    }
    if (res.status === 401 || res.status === 403 || res.status === 404 || res.status === 400) {
      throw new AiError("config", `openai ${res.status}`);
    }
    if (!res.ok) throw new AiError("unavailable", `openai ${res.status}`);
    const body = (await res.json()) as {
      choices?: { finish_reason?: string; message?: { content?: unknown; refusal?: unknown } }[];
    };
    const choice = body.choices?.[0];
    if (choice?.finish_reason === "content_filter" || typeof choice?.message?.refusal === "string") {
      throw new AiError("refused", "openai refusal");
    }
    const content = choice?.message?.content;
    return typeof content === "string" ? content : "";
  }
}
