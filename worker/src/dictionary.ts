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
