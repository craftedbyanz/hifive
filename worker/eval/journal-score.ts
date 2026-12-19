/**
 * Scores a journal review against a case's known mistakes (eval/README.md).
 *
 * A mistake the model lists is a hit when its quoted words overlap a known
 * mistake in the entry; it fixed it when its fix contains the expected fix
 * (or the other way round, for a fix of a larger or smaller span). A listed
 * mistake that overlaps none is a false flag: either over-correction, or a
 * real mistake the case lacks, which the report lists for a person to judge.
 * `optional` mistakes (debatable style) count neither way.
 */

export interface CaseError {
  /** The words as written, exactly as they appear once in the entry. */
  wrong: string;
  /** The expected fix, or its accepted alternatives. */
  fix: string | string[];
  optional?: boolean;
}

export interface JournalCase {
  id: string;
  level: string;
  text: string;
  errors: CaseError[];
}

export interface ListedIssue {
  original: string;
  fix: string;
}

export interface CaseScore {
  /** Known mistakes found, of those that count. */
  found: number;
  /** Of [found], the ones fixed as expected. */
  fixed: number;
  expected: number;
  /** Listed mistakes that overlap no known mistake. */
  falseFlags: ListedIssue[];
  missed: CaseError[];
}

/** Lowercase, curly quotes straightened, punctuation but apostrophes dropped. */
export function normalize(s: string): string {
  return s
    .toLowerCase()
    .replace(/[‘’]/g, "'")
    .replace(/[.,!?;:"“”()]/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}

/** Whether [inner] is in [outer] as whole words. */
function containsWords(outer: string, inner: string): boolean {
  const o = ` ${normalize(outer)} `, i = normalize(inner);
  return i !== "" && o.includes(` ${i} `);
}

/** Where [part] first appears in [text], ignoring case, or null. */
function span(text: string, part: string): [number, number] | null {
  const at = text.toLowerCase().indexOf(part.toLowerCase());
  return at < 0 || part === "" ? null : [at, at + part.length];
}

const overlaps = (a: [number, number], b: [number, number]) => a[0] < b[1] && b[0] < a[1];

const fixes = (e: CaseError) => (Array.isArray(e.fix) ? e.fix : [e.fix]);

/** Whether [issue]'s fix agrees with one of [e]'s fixes. */
export function fixMatches(issue: ListedIssue, e: CaseError): boolean {
  return fixes(e).some((f) => containsWords(issue.fix, f) || containsWords(f, issue.fix));
}

export function scoreCase(c: JournalCase, issues: ListedIssue[]): CaseScore {
  const known = c.errors.map((e) => ({ e, at: span(c.text, e.wrong) }));
  const foundBy = new Map<CaseError, ListedIssue[]>();
  const falseFlags: ListedIssue[] = [];
  for (const issue of issues) {
    const at = span(c.text, issue.original);
    const hits = at === null ? [] : known.filter((k) => k.at !== null && overlaps(k.at, at));
    if (hits.length === 0) {
      falseFlags.push(issue);
      continue;
    }
    for (const h of hits) foundBy.set(h.e, [...(foundBy.get(h.e) ?? []), issue]);
  }
  const counted = c.errors.filter((e) => !e.optional);
  const found = counted.filter((e) => foundBy.has(e));
  return {
    found: found.length,
    fixed: found.filter((e) => foundBy.get(e)!.some((i) => fixMatches(i, e))).length,
    expected: counted.length,
    falseFlags,
    missed: counted.filter((e) => !foundBy.has(e)),
  };
}

export interface Totals {
  precision: number;
  recall: number;
  /** Precision weighted twice as much as recall, as GEC research scores. */
  f05: number;
  /** Of the mistakes found, the share fixed as expected. */
  fixRate: number;
  /** False flags on entries that have no mistakes at all. */
  cleanFlags: number;
}

export function totals(cases: JournalCase[], scores: CaseScore[]): Totals {
  let found = 0, fixed = 0, expected = 0, flags = 0, cleanFlags = 0;
  scores.forEach((s, i) => {
    found += s.found;
    fixed += s.fixed;
    expected += s.expected;
    flags += s.falseFlags.length;
    if (cases[i].errors.length === 0) cleanFlags += s.falseFlags.length;
  });
  const precision = found + flags === 0 ? 1 : found / (found + flags);
  const recall = expected === 0 ? 1 : found / expected;
  const f05 = precision + recall === 0 ? 0 : (1.25 * precision * recall) / (0.25 * precision + recall);
  return { precision, recall, f05, fixRate: found === 0 ? 0 : fixed / found, cleanFlags };
}
