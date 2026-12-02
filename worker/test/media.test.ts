import { env } from "cloudflare:test";
import { describe, expect, it } from "vitest";

import { serveMedia } from "../src/media";
import { handler, token } from "./helpers";

const audio = "/v1/media/dictation/en/847.0123456789ab.m4a";
const get = (path: string, auth?: string) =>
  handler.fetch(
    new Request(`https://api.test${path}`, { headers: auth ? { authorization: `Bearer ${auth}` } : {} }),
    env,
  );

/** Static assets holding one audio file, answering ranges like Cloudflare's. */
const files = {
  async fetch(request: Request) {
    const path = new URL(request.url).pathname;
    if (path !== "/dictation/en/audio/847.0123456789ab.m4a") return new Response("nope", { status: 404 });
    if (request.headers.get("range") === "bytes=0-1") {
      return new Response("ab", { status: 206, headers: { "content-range": "bytes 0-1/4", "content-length": "2" } });
    }
    return new Response("abcd", { headers: { "content-length": "4" } });
  },
} as unknown as Fetcher;

describe("media", () => {
  it("serves audio only to a signed-in learner", async () => {
    expect((await get(audio)).status).toBe(401);
    expect((await get(audio, "not-a-token")).status).toBe(401);
  });

  it("answers 404 for a name that isn't a lesson's audio", async () => {
    const auth = await token("u1");
    expect((await get("/v1/media/dictation/en/847.m4a", auth)).status).toBe(404);
    expect((await get("/v1/media/dictation/en/../../manifest.json", auth)).status).toBe(404);
    expect((await get("/v1/media/dictation/en/1.000000000000.m4a", auth)).status).toBe(404);
  });

  it("serves a lesson's audio as AAC, cached for good, ranges passed on", async () => {
    const whole = await serveMedia(new Request(`https://api.test${audio}`), new URL(`https://api.test${audio}`), files);
    expect(whole?.status).toBe(200);
    expect(whole?.headers.get("content-type")).toBe("audio/mp4");
    expect(whole?.headers.get("cache-control")).toContain("immutable");
    expect(new TextDecoder().decode(await whole?.arrayBuffer())).toBe("abcd");
    const part = await serveMedia(
      new Request(`https://api.test${audio}`, { headers: { range: "bytes=0-1" } }),
      new URL(`https://api.test${audio}`),
      files,
    );
    expect(part?.status).toBe(206);
    expect(part?.headers.get("content-range")).toBe("bytes 0-1/4");
    expect(new TextDecoder().decode(await part?.arrayBuffer())).toBe("ab");
  });
});
