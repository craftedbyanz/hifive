import { AiError, type AiProvider, type AiRequest } from "./provider";

/** What a fake answers: text, or an error to throw. */
export type FakeAnswer = string | Error | ((r: AiRequest) => string | Error);

/** A scripted provider for tests: records each request and answers from [answer]. */
export function fakeAi(answer: () => FakeAnswer): AiProvider & { asked: AiRequest[] } {
  const asked: AiRequest[] = [];
  return {
    name: "workers-ai",
    asked,
    async complete(r) {
      asked.push(r);
      const a = answer();
      const out = typeof a === "function" ? a(r) : a;
      if (out instanceof AiError) throw out;
      if (out instanceof Error) throw new AiError("unavailable", out.message);
      return out;
    },
  };
}
