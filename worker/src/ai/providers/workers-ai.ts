import { AiError, type AiProvider, type AiRequest } from "../provider";

/**
 * The text of a Workers AI answer. Some models (Llama 3.3 70B) hand back
 * `response` already parsed when it is JSON, so an object is turned back
 * into its JSON text; an OpenAI-style answer gives its first message.
 */
export function replyText(out: unknown): string {
  if (typeof out !== "object" || out === null) return typeof out === "string" ? out : "";
  const o = out as { response?: unknown; choices?: { message?: { content?: unknown } }[] };
  if (typeof o.response === "string") return o.response;
  if (o.response !== undefined && o.response !== null) return JSON.stringify(o.response);
  const content = o.choices?.[0]?.message?.content;
  return typeof content === "string" ? content : "";
}

/** Cloudflare Workers AI through the Worker's `AI` binding. */
export class WorkersAiProvider implements AiProvider {
  readonly name = "workers-ai";
  constructor(
    private readonly ai: Ai,
    private readonly modelFor: (r: AiRequest) => string,
  ) {}

  async complete(r: AiRequest): Promise<string> {
    let out: unknown;
    try {
      out = await this.ai.run(this.modelFor(r) as "@cf/meta/llama-3.1-8b-instruct-fp8-fast", {
        messages: r.messages,
        max_tokens: r.maxTokens,
      });
    } catch (e) {
      throw new AiError("unavailable", e instanceof Error ? e.message : String(e));
    }
    return replyText(out);
  }
}
