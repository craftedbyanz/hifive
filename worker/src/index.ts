import type { JWTVerifyGetKey } from "jose";

import { deleteAccount } from "./account";
import { AuthUnavailable, googleKeys, verifyIdToken, type Caller } from "./auth";
import { serveCatalog } from "./catalog";
import { serveMedia } from "./media";
import {
  assign,
  circleCodePattern,
  createCircle,
  detail,
  invited,
  invitePage,
  joinCircle,
  leave,
  mine,
  parseCircle,
  removeMember,
  unassign,
  updateCircle,
} from "./circles";
import { lookUp, pairPattern, parseKeys, parseMisses, recordMisses, takeLookups } from "./dictionary";
import { aiFor, type AiProvider } from "./ai";
import type { Env } from "./env";
import {
  countUse,
  generateLimits,
  parseGenerate,
  parseWords,
  prompt,
  usesLeft,
} from "./generate";
import {
  blockOwner,
  codePattern,
  countAdd,
  explore,
  parseShare,
  publish,
  read,
  report,
  reportReasons,
  shareLimits,
  sharePage,
  unblockAll,
  unpublish,
} from "./shares";
import {
  journalLimits,
  journalPrompt,
  parseJournal,
  parseReview,
  returnReview,
  takeReview,
} from "./journal";
import { combiningLimits, combiningPrompt, parseCheck, parseCombining, returnCheck, takeCheck } from "./combining";
import { parseReading, parseRecall, readingLimits, readingPrompt, returnRecall, takeRecall } from "./reading";
import { parseTranslate, parseTranslation, returnTranslation, takeTranslation, translateLimits, translatePrompt } from "./translate";
import { parseFeedback, parseSpeaking, returnFeedback, speakingLimits, speakingPrompt, takeFeedback } from "./speaking";
import { afterSync, board, circleBoard, parsePlayer, setPlayer, type Board } from "./leaderboard";
import { parseSyncRequest, sync } from "./sync";

/** Larger bodies are refused before parsing: 500 records of 64 KiB, roughly. */
const maxBodyBytes = 33 * 1024 * 1024;

const json = (body: unknown, status = 200) =>
  Response.json(body, { status, headers: { "cache-control": "no-store" } });

/**
 * Builds the API; tests pass their own signing keys and their own AI
 * (`src/ai/fake.ts`).
 */
export function createHandler(
  keys: JWTVerifyGetKey,
  now: () => Date = () => new Date(),
  ai: (env: Env) => AiProvider = aiFor,
) {
  /** The signed-in caller, or the response to send instead. */
  async function signedIn(request: Request, env: Env): Promise<Caller | Response> {
    const header = request.headers.get("authorization") ?? "";
    const token = header.startsWith("Bearer ") ? header.slice(7) : "";
    try {
      const caller = token ? await verifyIdToken(token, env.FIREBASE_PROJECT_ID, keys) : null;
      return caller ?? json({ error: "unauthorized" }, 401);
    } catch (e) {
      if (e instanceof AuthUnavailable) {
        console.error("auth keys unavailable", e.message);
        return json({ error: "auth_unavailable" }, 503);
      }
      throw e;
    }
  }

  /** The request's JSON body, or the response to send instead. */
  async function body(request: Request, max: number): Promise<{ value: unknown } | Response> {
    const length = Number(request.headers.get("content-length") ?? 0);
    if (length > max) return json({ error: "too_large" }, 413);
    try {
      return { value: await request.json() };
    } catch {
      return json({ error: "invalid_json" }, 400);
    }
  }

  async function shares(request: Request, env: Env, rest: string): Promise<Response> {
    if (rest === "") {
      if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
      const caller = await signedIn(request, env);
      if (caller instanceof Response) return caller;
      const b = await body(request, shareLimits.bodyBytes);
      if (b instanceof Response) return b;
      const parsed = parseShare(b.value);
      if (typeof parsed === "string") {
        return json({ error: "invalid_request", detail: parsed }, 400);
      }
      const code = await publish(env.DB, caller.uid, parsed, now());
      if (code === null) return json({ error: "too_many_shares" }, 429);
      return json({ code });
    }
    const [raw, action] = rest.split("/");
    const code = raw.toUpperCase();
    if (!codePattern.test(code)) return json({ error: "not_found" }, 404);
    if (action !== undefined) {
      if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
      const caller = await signedIn(request, env);
      if (caller instanceof Response) return caller;
      if (action === "adds") {
        const adds = await countAdd(env.DB, caller.uid, code);
        return adds === null ? json({ error: "not_found" }, 404) : json({ adds });
      }
      if (action === "reports") {
        const b = await body(request, 4096);
        if (b instanceof Response) return b;
        const reason = (b.value as { reason?: unknown } | null)?.reason;
        if (typeof reason !== "string" || !(reportReasons as readonly string[]).includes(reason)) {
          return json({ error: "invalid_request", detail: "reason" }, 400);
        }
        return (await report(env.DB, caller.uid, code, reason, now()))
          ? json({ ok: true })
          : json({ error: "not_found" }, 404);
      }
      if (action === "block") {
        return (await blockOwner(env.DB, caller.uid, code, now()))
          ? json({ ok: true })
          : json({ error: "not_found" }, 404);
      }
      return json({ error: "not_found" }, 404);
    }
    if (request.method === "GET") {
      const deck = await read(env.DB, code);
      return deck ? json({ code, ...deck }) : json({ error: "not_found" }, 404);
    }
    if (request.method === "DELETE") {
      const caller = await signedIn(request, env);
      if (caller instanceof Response) return caller;
      return (await unpublish(env.DB, caller.uid, code))
        ? json({ ok: true })
        : json({ error: "not_found" }, 404);
    }
    return json({ error: "method_not_allowed" }, 405);
  }

  /** The app-wide leaderboards, and joining them; signed in. */
  async function leaderboard(request: Request, env: Env, url: URL): Promise<Response> {
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    if (url.pathname === "/v1/leaderboard/me") {
      if (request.method !== "PUT") return json({ error: "method_not_allowed" }, 405);
      const b = await body(request, 4096);
      if (b instanceof Response) return b;
      const parsed = parsePlayer(b.value);
      if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
      await setPlayer(env.DB, caller.uid, parsed.on, parsed.periods, now());
      return json({ ok: true });
    }
    if (request.method !== "GET") return json({ error: "method_not_allowed" }, 405);
    const kind: Board = url.searchParams.get("board") === "focus" ? "focus" : "study";
    const b = await board(env.DB, caller.uid, kind, url.searchParams.get("period") ?? "");
    return b ? json(b) : json({ error: "invalid_request", detail: "period" }, 400);
  }

  /** Study groups and classes; every call needs a signed-in account. */
  async function circles(request: Request, env: Env, url: URL): Promise<Response> {
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const parts = url.pathname.split("/").slice(3); // after /v1/circles
    const m = request.method;
    const read = async () => {
      const b = await body(request, 8192);
      return b instanceof Response ? b : b.value;
    };
    if (parts.length === 0) {
      if (m === "GET") return json({ circles: await mine(env.DB, caller.uid) });
      if (m === "POST") {
        const v = await read();
        if (v instanceof Response) return v;
        const parsed = parseCircle(v);
        if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
        const made = await createCircle(env.DB, caller.uid, parsed, now());
        return made ? json({ circle: made }) : json({ error: "too_many" }, 429);
      }
      return json({ error: "method_not_allowed" }, 405);
    }
    if (parts[0] === "join" && parts.length === 1 && m === "POST") {
      const v = await read();
      if (v instanceof Response) return v;
      const code = String((v as { code?: unknown } | null)?.code ?? "").toUpperCase();
      if (!circleCodePattern.test(code)) return json({ error: "not_found" }, 404);
      const joined = await joinCircle(env.DB, caller.uid, code, now());
      if (joined === "not_found") return json({ error: "not_found" }, 404);
      if (joined === "full" || joined === "too_many") return json({ error: joined }, 429);
      return json({ circle: joined });
    }
    const id = parts[0];
    if (parts.length === 2 && parts[1] === "leaderboard" && m === "GET") {
      const kind: Board = url.searchParams.get("board") === "focus" ? "focus" : "study";
      const b = await circleBoard(env.DB, caller.uid, id, kind, url.searchParams.get("period") ?? "");
      return b ? json(b) : json({ error: "not_found" }, 404);
    }
    if (parts.length === 1) {
      if (m === "GET") {
        const d = await detail(env.DB, caller.uid, id, url.searchParams.get("from") ?? "");
        return d ? json(d) : json({ error: "not_found" }, 404);
      }
      if (m === "PUT") {
        const v = await read();
        if (v instanceof Response) return v;
        const parsed = parseCircle(v);
        if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
        return (await updateCircle(env.DB, caller.uid, id, parsed))
          ? json({ ok: true })
          : json({ error: "not_found" }, 404);
      }
      return json({ error: "method_not_allowed" }, 405);
    }
    if (parts[1] === "members" && parts.length === 3 && m === "DELETE") {
      const done =
        parts[2] === "me"
          ? await leave(env.DB, caller.uid, id)
          : await removeMember(env.DB, caller.uid, id, parts[2]);
      return done ? json({ ok: true }) : json({ error: "not_found" }, 404);
    }
    if (parts[1] === "assignments") {
      if (parts.length === 2 && m === "POST") {
        const v = await read();
        if (v instanceof Response) return v;
        const b = (v ?? {}) as { shareCode?: unknown; due?: unknown };
        const result = await assign(
          env.DB,
          caller.uid,
          id,
          String(b.shareCode ?? "").toUpperCase(),
          String(b.due ?? ""),
          now(),
        );
        if (result === "forbidden" || result === "not_found") return json({ error: "not_found" }, 404);
        if (result === "bad_due") return json({ error: "invalid_request", detail: "due" }, 400);
        if (result === "too_many") return json({ error: "too_many" }, 429);
        return json({ id: result });
      }
      if (parts.length === 3 && m === "DELETE") {
        return (await unassign(env.DB, caller.uid, id, parts[2]))
          ? json({ ok: true })
          : json({ error: "not_found" }, 404);
      }
    }
    return json({ error: "not_found" }, 404);
  }

  /**
   * Words for a deck made with AI: the caller's topic, level and count in,
   * English words out, at most [generateLimits.perDay] decks an account a
   * day. A failed or empty answer isn't counted against the day.
   */
  async function generate(request: Request, env: Env): Promise<Response> {
    if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const b = await body(request, generateLimits.bodyBytes);
    if (b instanceof Response) return b;
    const parsed = parseGenerate(b.value);
    if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
    const left = await usesLeft(env.DB, caller.uid, now());
    if (left === 0) return json({ error: "daily_limit", left: 0 }, 429);
    const max = Math.min(generateLimits.maxCount * 2, Math.ceil(parsed.count * 1.5));
    let text: string;
    try {
      text = await ai(env).complete({ task: "deckWords", messages: prompt(parsed), maxTokens: max * 8 + 32 });
    } catch (e) {
      console.error("ai failed for deck words", e instanceof Error ? e.message : String(e));
      return json({ error: "ai_unavailable" }, 503);
    }
    const words = parseWords(text, parsed.exclude, max, parsed.language);
    if (words.length === 0) return json({ error: "no_words" }, 502);
    await countUse(env.DB, caller.uid, now());
    return json({ words, left: left - 1 });
  }

  /** AI feedback on a journal entry, signed in and within the day's allowance. */
  async function journalReview(request: Request, env: Env): Promise<Response> {
    if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const b = await body(request, journalLimits.bodyBytes);
    if (b instanceof Response) return b;
    const parsed = parseJournal(b.value);
    if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
    const left = await takeReview(env.DB, caller.uid, now());
    if (left < 0) return json({ error: "daily_limit", left: 0 }, 429);
    let reply: string;
    try {
      reply = await ai(env).complete({
        task: "journalReview",
        messages: journalPrompt(parsed),
        maxTokens: journalLimits.maxTokens,
      });
    } catch (e) {
      console.error("ai failed for journal review", e instanceof Error ? e.message : String(e));
      await returnReview(env.DB, caller.uid, now());
      return json({ error: "ai_unavailable" }, 503);
    }
    let review: ReturnType<typeof parseReview>;
    try {
      review = parseReview(reply, parsed.text);
    } catch (e) {
      console.error("journal review unreadable", e instanceof Error ? e.message : String(e));
      review = null;
    }
    if (review === null) {
      await returnReview(env.DB, caller.uid, now());
      return json({ error: "no_review" }, 502);
    }
    return json({ review, left });
  }

  /** AI feedback on a 4-3-2 talk's transcripts, signed in and within the day's allowance. */
  async function speakingFeedback(request: Request, env: Env): Promise<Response> {
    if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const b = await body(request, speakingLimits.bodyBytes);
    if (b instanceof Response) return b;
    const parsed = parseSpeaking(b.value);
    if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
    const left = await takeFeedback(env.DB, caller.uid, now());
    if (left < 0) return json({ error: "daily_limit", left: 0 }, 429);
    let reply: string;
    try {
      reply = await ai(env).complete({
        task: "speakingFeedback",
        messages: speakingPrompt(parsed),
        maxTokens: speakingLimits.maxTokens,
      });
    } catch (e) {
      console.error("ai failed for speaking feedback", e instanceof Error ? e.message : String(e));
      await returnFeedback(env.DB, caller.uid, now());
      return json({ error: "ai_unavailable" }, 503);
    }
    const feedback = parseFeedback(reply, parsed);
    if (feedback === null) {
      await returnFeedback(env.DB, caller.uid, now());
      return json({ error: "no_feedback" }, 502);
    }
    return json({ feedback, left });
  }

  /** An AI check of a combined sentence, signed in and within the day's allowance. */
  async function combiningCheck(request: Request, env: Env): Promise<Response> {
    if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const b = await body(request, combiningLimits.bodyBytes);
    if (b instanceof Response) return b;
    const parsed = parseCombining(b.value);
    if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
    const left = await takeCheck(env.DB, caller.uid, now());
    if (left < 0) return json({ error: "daily_limit", left: 0 }, 429);
    let reply: string;
    try {
      reply = await ai(env).complete({
        task: "sentenceCombining",
        messages: combiningPrompt(parsed),
        maxTokens: combiningLimits.maxTokens,
      });
    } catch (e) {
      console.error("ai failed for combining check", e instanceof Error ? e.message : String(e));
      await returnCheck(env.DB, caller.uid, now());
      return json({ error: "ai_unavailable" }, 503);
    }
    const check = parseCheck(reply, parsed);
    if (check === null) {
      await returnCheck(env.DB, caller.uid, now());
      return json({ error: "no_check" }, 502);
    }
    return json({ check, left });
  }

  /** An AI check of a summary recited from memory, signed in and within the day's allowance. */
  async function readingRecall(request: Request, env: Env): Promise<Response> {
    if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const b = await body(request, readingLimits.bodyBytes);
    if (b instanceof Response) return b;
    const parsed = parseReading(b.value);
    if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
    const left = await takeRecall(env.DB, caller.uid, now());
    if (left < 0) return json({ error: "daily_limit", left: 0 }, 429);
    let reply: string;
    try {
      reply = await ai(env).complete({
        task: "readingRecall",
        messages: readingPrompt(parsed),
        maxTokens: readingLimits.maxTokens,
      });
    } catch (e) {
      console.error("ai failed for reading recall", e instanceof Error ? e.message : String(e));
      await returnRecall(env.DB, caller.uid, now());
      return json({ error: "ai_unavailable" }, 503);
    }
    const recall = parseRecall(reply, parsed);
    if (recall === null) {
      await returnRecall(env.DB, caller.uid, now());
      return json({ error: "no_recall" }, 502);
    }
    return json({ recall, left });
  }

  /** A sentence put into Vietnamese by AI, signed in and within the day's allowance. */
  async function translate(request: Request, env: Env): Promise<Response> {
    if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const b = await body(request, translateLimits.bodyBytes);
    if (b instanceof Response) return b;
    const parsed = parseTranslate(b.value);
    if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
    const left = await takeTranslation(env.DB, caller.uid, now());
    if (left < 0) return json({ error: "daily_limit", left: 0 }, 429);
    let reply: string;
    try {
      reply = await ai(env).complete({
        task: "sentenceTranslation",
        messages: translatePrompt(parsed),
        maxTokens: translateLimits.maxTokens,
      });
    } catch (e) {
      console.error("ai failed for translation", e instanceof Error ? e.message : String(e));
      await returnTranslation(env.DB, caller.uid, now());
      return json({ error: "ai_unavailable" }, 503);
    }
    const text = parseTranslation(reply);
    if (text === null) {
      await returnTranslation(env.DB, caller.uid, now());
      return json({ error: "no_translation" }, 502);
    }
    return json({ text, left });
  }

  /** Full entries for the keys asked, signed in and within the day's allowance. */
  async function dictionary(request: Request, env: Env, url: URL): Promise<Response> {
    const path = url.pathname.slice("/v1/dictionary/".length);
    if (path.endsWith("/misses")) return misses(request, env, path.slice(0, -"/misses".length));
    if (request.method !== "GET") return json({ error: "method_not_allowed" }, 405);
    const pair = path;
    if (!pairPattern.test(pair)) return json({ error: "not_found" }, 404);
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const keys = parseKeys(url.searchParams);
    if (typeof keys === "string") return json({ error: "invalid_request", detail: keys }, 400);
    if (!(await takeLookups(env.DB, caller.uid, keys.length, now()))) {
      return json({ error: "daily_limit" }, 429);
    }
    return json({ words: await lookUp(env.DB, pair, keys) });
  }

  /** Words the caller looked up that the pack didn't have. */
  async function misses(request: Request, env: Env, pair: string): Promise<Response> {
    if (!pairPattern.test(pair)) return json({ error: "not_found" }, 404);
    if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);
    const caller = await signedIn(request, env);
    if (caller instanceof Response) return caller;
    const b = await body(request, 8 * 1024);
    if (b instanceof Response) return b;
    const parsed = parseMisses(b.value);
    if (typeof parsed === "string") return json({ error: "invalid_request", detail: parsed }, 400);
    const kept = await recordMisses(env.DB, caller.uid, pair, parsed.version, parsed.queries, now());
    return json({ kept });
  }

  return {
    async fetch(request: Request, env: Env): Promise<Response> {
      const url = new URL(request.url);
      if (url.pathname.startsWith("/v1/dictionary/")) return dictionary(request, env, url);
      if (request.method === "GET" && url.pathname.startsWith("/v1/media/")) {
        const caller = await signedIn(request, env);
        if (caller instanceof Response) return caller;
        return (await serveMedia(request, url, env.CATALOG)) ?? json({ error: "not_found" }, 404);
      }
      if (url.pathname === "/v1/leaderboard" || url.pathname === "/v1/leaderboard/me") {
        return leaderboard(request, env, url);
      }
      if (url.pathname === "/v1/decks/generate") return generate(request, env);
      if (url.pathname === "/v1/journal/review") return journalReview(request, env);
      if (url.pathname === "/v1/speaking/feedback") return speakingFeedback(request, env);
      if (url.pathname === "/v1/combining/check") return combiningCheck(request, env);
      if (url.pathname === "/v1/reading/recall") return readingRecall(request, env);
      if (url.pathname === "/v1/translate") return translate(request, env);
      if (url.pathname === "/v1/account") {
        // Deletes the caller's account data; the app then deletes the
        // Firebase account (docs/backend-plan.md, account deletion).
        if (request.method !== "DELETE") return json({ error: "method_not_allowed" }, 405);
        const caller = await signedIn(request, env);
        if (caller instanceof Response) return caller;
        await deleteAccount(env.DB, caller.uid);
        return json({ ok: true });
      }
      if (url.pathname === "/v1/circles" || url.pathname.startsWith("/v1/circles/")) {
        return circles(request, env, url);
      }
      if (request.method === "GET" && url.pathname.startsWith("/v1/catalog/")) {
        return (await serveCatalog(url, env.CATALOG)) ?? json({ error: "not_found" }, 404);
      }
      if (url.pathname === "/v1/shares" || url.pathname.startsWith("/v1/shares/")) {
        return shares(request, env, url.pathname.slice("/v1/shares/".length));
      }
      if (url.pathname === "/v1/explore" && request.method === "GET") {
        // Anyone may look; a signed-in viewer's blocks and reports apply.
        const caller = request.headers.has("authorization") ? await signedIn(request, env) : null;
        const p = url.searchParams;
        const offset = Math.max(0, Math.min(10_000, Number(p.get("offset") ?? 0) || 0));
        return json(
          await explore(env.DB, {
            language: (p.get("lang") ?? "en").slice(0, 8),
            sort: p.get("sort") === "new" ? "new" : "popular",
            query: (p.get("q") ?? "").trim().slice(0, 60),
            offset,
            viewer: caller && !(caller instanceof Response) ? caller.uid : null,
          }),
        );
      }
      if (url.pathname === "/v1/blocks" && request.method === "DELETE") {
        const caller = await signedIn(request, env);
        if (caller instanceof Response) return caller;
        return json({ unblocked: await unblockAll(env.DB, caller.uid) });
      }
      if (request.method === "GET" && url.pathname.startsWith("/s/")) {
        const code = url.pathname.slice(3).toUpperCase();
        const deck = codePattern.test(code) ? await read(env.DB, code) : null;
        return new Response(sharePage(code, deck), {
          status: deck ? 200 : 404,
          headers: {
            "content-type": "text/html; charset=utf-8",
            "cache-control": "public, max-age=60",
          },
        });
      }
      if (request.method === "GET" && url.pathname.startsWith("/c/")) {
        const code = url.pathname.slice(3).toUpperCase();
        const circle = circleCodePattern.test(code) ? await invited(env.DB, code) : null;
        return new Response(invitePage(code, circle), {
          status: circle ? 200 : 404,
          headers: {
            "content-type": "text/html; charset=utf-8",
            "cache-control": "public, max-age=60",
          },
        });
      }
      if (url.pathname !== "/v1/sync") return json({ error: "not_found" }, 404);
      if (request.method !== "POST") return json({ error: "method_not_allowed" }, 405);

      const caller = await signedIn(request, env);
      if (caller instanceof Response) return caller;
      const b = await body(request, maxBodyBytes);
      if (b instanceof Response) return b;
      const parsed = parseSyncRequest(b.value);
      if (typeof parsed === "string") {
        return json({ error: "invalid_request", detail: parsed }, 400);
      }
      const synced = await sync(env.DB, caller.uid, caller.email, parsed, now());
      await afterSync(env.DB, caller.uid, parsed.records);
      return json(synced);
    },
  };
}

export default createHandler(googleKeys) satisfies ExportedHandler<Env>;
