/**
 * Full dictionary entries for signed-in learners (docs/dictionary-plan.md).
 *
 * The app searches a lite pack on the device (`/v1/catalog/dictionary/…`):
 * headwords, IPA and short meanings. Definitions, Vietnamese explanations,
 * examples, synonyms and topics live only here, in D1 (`dictionary_entry`,
 * loaded from vilex's `export`), and come one word at a time:
 *
 * - `GET /v1/dictionary/<pair>?key=<key>&key=<key>…` gives
 *   `{ words: { <key>: { version, entries } } }` for the keys it has, at most
 *   [dictionaryLimits.keysPerCall] keys a call. Keys are the pack's `norm`.
 *
 * Every key asked counts towards [dictionaryLimits.perDay] an account a UTC
 * day; past it the answer is 429, so the data can't be copied through the API.
 */
import { usageDay } from "./generate";

export const dictionaryLimits = {
  /** A learner opens tens of words a day; prefetching a deck asks more. */
  perDay: 2000,
  keysPerCall: 50,
  keyLength: 80,
};

export const pairPattern = /^[a-z]{2,3}-[a-z]{2,3}$/;

/** The keys asked for, or a reason they can't be. */
export function parseKeys(params: URLSearchParams): string[] | string {
  const keys = [...new Set(params.getAll("key").map((k) => k.trim()).filter((k) => k !== ""))];
  if (keys.length === 0) return "key";
  if (keys.length > dictionaryLimits.keysPerCall) return "too_many_keys";
  if (keys.some((k) => k.length > dictionaryLimits.keyLength)) return "key";
  return keys;
}

/**
 * Counts [asked] lookups for [uid] today and says whether they fit in the
 * day's allowance. A call that doesn't fit isn't counted.
 */
export async function takeLookups(
  db: D1Database,
  uid: string,
  asked: number,
  now: Date,
): Promise<boolean> {
  const row = await db
    .prepare(
      "INSERT INTO dictionary_usage (uid, day, count) VALUES (?1, ?2, ?3) " +
        "ON CONFLICT (uid, day) DO UPDATE SET count = count + ?3 WHERE count + ?3 <= ?4 " +
        "RETURNING count",
    )
    .bind(uid, usageDay(now), asked, dictionaryLimits.perDay)
    .first<{ count: number }>();
  return row !== null && row.count <= dictionaryLimits.perDay;
}

export interface DictionaryWord {
  version: number;
  entries: unknown[];
}

/** The rows D1 has for [keys] in [pair], by key. */
export async function lookUp(
  db: D1Database,
  pair: string,
  keys: string[],
): Promise<Record<string, DictionaryWord>> {
  const marks = keys.map((_, i) => `?${i + 2}`).join(", ");
  const { results } = await db
    .prepare(`SELECT norm, version, body FROM dictionary_entry WHERE pair = ?1 AND norm IN (${marks})`)
    .bind(pair, ...keys)
    .all<{ norm: string; version: number; body: string }>();
  const out: Record<string, DictionaryWord> = {};
  for (const r of results) {
    out[r.norm] = { version: r.version, entries: JSON.parse(r.body) as unknown[] };
  }
  return out;
}

/**
 * Words learners looked up that the pack didn't have (docs/dictionary-plan.md,
 * "Missing words"). The app sends them in batches:
 *
 * - `POST /v1/dictionary/<pair>/misses` with `{ version, queries: [...] }`,
 *   signed in, at most [missLimits.perCall] queries. Each is kept once per
 *   account (`dictionary_miss`), so one learner searching a word every day
 *   counts as one learner; past [missLimits.perDay] new or renewed queries a
 *   day the rest are dropped without an error.
 *
 * Read them with `npm run misses` (most learners first).
 */
export const missLimits = { perCall: 20, perDay: 100, length: 40 };

/** The same query however it was typed: trimmed, lower-case, single spaces. */
export function missKey(query: string): string {
  return query.normalize("NFC").trim().toLowerCase().replace(/\s+/g, " ");
}

/** The pack version and queries of a misses body, or a reason they can't be. */
export function parseMisses(body: unknown): { version: number; queries: string[] } | string {
  if (typeof body !== "object" || body === null) return "body";
  const { version, queries } = body as { version?: unknown; queries?: unknown };
  if (typeof version !== "number" || !Number.isInteger(version) || version < 0) return "version";
  if (!Array.isArray(queries) || queries.some((q) => typeof q !== "string")) return "queries";
  if (queries.length > missLimits.perCall) return "too_many_queries";
  const kept = [
    ...new Set(
      (queries as string[])
        .map(missKey)
        // A word or a short phrase: a letter in it, nothing long enough to be a sentence.
        .filter((q) => q.length >= 2 && q.length <= missLimits.length && /\p{L}/u.test(q)),
    ),
  ];
  return { version, queries: kept };
}

/** Records [queries] [uid] missed today, within the day's allowance. */
export async function recordMisses(
  db: D1Database,
  uid: string,
  pair: string,
  version: number,
  queries: string[],
  now: Date,
): Promise<number> {
  const day = usageDay(now);
  const used = await db
    .prepare("SELECT count(*) AS n FROM dictionary_miss WHERE uid = ?1 AND last_day = ?2")
    .bind(uid, day)
    .first<{ n: number }>();
  const room = Math.max(0, missLimits.perDay - (used?.n ?? 0));
  const take = queries.slice(0, room);
  if (take.length === 0) return 0;
  await db.batch(
    take.map((q) =>
      db
        .prepare(
          "INSERT INTO dictionary_miss (pair, query, uid, version, first_day, last_day) " +
            "VALUES (?1, ?2, ?3, ?4, ?5, ?5) ON CONFLICT (pair, query, uid) DO UPDATE SET " +
            "days = days + (last_day <> ?5), last_day = ?5, version = max(version, ?4)",
        )
        .bind(pair, q, uid, version, day),
    ),
  );
  return take.length;
}
