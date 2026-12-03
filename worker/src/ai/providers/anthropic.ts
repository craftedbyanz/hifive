import Anthropic from "@anthropic-ai/sdk";

import { AiError, splitSystem, type AiProvider, type AiRequest } from "../provider";
import type { Effort } from "../tasks";

/**
 * Claude through the Anthropic SDK. The key is a Worker secret
 * (`npx wrangler secret put ANTHROPIC_API_KEY`). A refusal by safety
 * classifiers is retried by the API on its default fallback model; one that
 * still refuses is an [AiError] `refused`.
 */
export class AnthropicProvider implements AiProvider {
  readonly name = "anthropic";
  private readonly client: Anthropic;

  constructor(
    apiKey: string,
    private readonly modelFor: (r: AiRequest) => { model: string; effort: Effort },
    /** Tests pass their own, so no request leaves the Worker. */
    fetch?: typeof globalThis.fetch,
  ) {
    this.client = new Anthropic({ apiKey, maxRetries: 1, ...(fetch ? { fetch } : {}) });
  }

  async complete(r: AiRequest): Promise<string> {
    const { model, effort } = this.modelFor(r);
    const { system, turns } = splitSystem(r.messages);
    let message: Anthropic.Beta.BetaMessage;
    try {
      message = await this.client.beta.messages.create({
        model,
        // Thinking counts toward the limit, so the feature's own estimate
        // of its answer is a floor, not the cap.
        max_tokens: Math.max(16000, r.maxTokens),
        output_config: { effort },
        betas: ["server-side-fallback-2026-07-01"],
        fallbacks: "default",
        ...(system ? { system } : {}),
        messages: turns.map((m) => ({ role: "user" as const, content: m.content })),
      });
    } catch (e) {
      if (e instanceof Anthropic.AuthenticationError || e instanceof Anthropic.PermissionDeniedError) {
        throw new AiError("config", e.message);
      }
      if (e instanceof Anthropic.NotFoundError || e instanceof Anthropic.BadRequestError) {
        throw new AiError("config", e.message);
      }
      throw new AiError("unavailable", e instanceof Error ? e.message : String(e));
    }
    if (message.stop_reason === "refusal") {
      throw new AiError("refused", message.stop_details?.category ?? "refusal");
    }
    return message.content
      .filter((b): b is Anthropic.Beta.BetaTextBlock => b.type === "text")
      .map((b) => b.text)
      .join("");
  }
}
