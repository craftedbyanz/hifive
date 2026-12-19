import { describe, expect, it } from "vitest";

import cases from "./journal-cases.json";
import { fixMatches, normalize, scoreCase, totals, type JournalCase } from "./journal-score";

const entry: JournalCase = {
  id: "t",
  level: "A2",
  text: "Yesterday I eated pho. The restaurant is very crowd. We waited long.",
  errors: [
    { wrong: "eated", fix: "ate" },
    { wrong: "is very crowd", fix: ["was very crowded", "very crowded"] },
    { wrong: "waited long", fix: "waited a long time", optional: true },
  ],
};

describe("the case file", () => {
  it("quotes every mistake once, exactly as the entry has it", () => {
    for (const c of cases as JournalCase[]) {
      for (const e of c.errors) {
        const first = c.text.indexOf(e.wrong);
        expect(first, `${c.id}: "${e.wrong}"`).toBeGreaterThanOrEqual(0);
        expect(c.text.indexOf(e.wrong, first + 1), `${c.id}: "${e.wrong}" twice`).toBe(-1);
      }
    }
  });

  it("has unique ids and entries both with and without mistakes", () => {
    const all = cases as JournalCase[];
    expect(new Set(all.map((c) => c.id)).size).toBe(all.length);
    expect(all.some((c) => c.errors.length === 0)).toBe(true);
    expect(all.some((c) => c.errors.length > 0)).toBe(true);
  });
});

describe("scoreCase", () => {
  it("counts a listed mistake that overlaps a known one, and whether it was fixed", () => {
    const s = scoreCase(entry, [
      { original: "I eated", fix: "I ate" },
      { original: "very crowd", fix: "very crowded" },
    ]);
    expect(s).toMatchObject({ found: 2, fixed: 2, expected: 2, falseFlags: [], missed: [] });
  });

  it("finds but doesn't count as fixed a wrong fix", () => {
    const s = scoreCase(entry, [{ original: "eated", fix: "eaten" }]);
    expect(s.found).toBe(1);
    expect(s.fixed).toBe(0);
    expect(s.missed.map((m) => m.wrong)).toEqual(["is very crowd"]);
  });

  it("flags a change to words with no mistake, and ignores optional ones", () => {
    const s = scoreCase(entry, [
      { original: "Yesterday", fix: "Last night" },
      { original: "waited long", fix: "waited a long time" },
    ]);
    expect(s.falseFlags).toEqual([{ original: "Yesterday", fix: "Last night" }]);
    expect(s.found).toBe(0);
    expect(s.expected).toBe(2);
  });

  it("lets one listed mistake cover two neighbouring known ones", () => {
    const c: JournalCase = {
      id: "t2",
      level: "B1",
      text: "She work and we goes home.",
      errors: [
        { wrong: "She work", fix: "She works" },
        { wrong: "we goes", fix: "we go" },
      ],
    };
    expect(scoreCase(c, [{ original: "She work and we goes", fix: "She works and we go" }])).toMatchObject({
      found: 2,
      fixed: 2,
      falseFlags: [],
    });
  });
});

describe("fixMatches", () => {
  it("accepts a fix of a larger or smaller span, as whole words", () => {
    const e = { wrong: "We eats", fix: "We ate" };
    expect(fixMatches({ original: "eats", fix: "ate" }, e)).toBe(true);
    expect(fixMatches({ original: "We eats lunch", fix: "We ate lunch" }, e)).toBe(true);
    expect(fixMatches({ original: "We eats", fix: "We eat" }, e)).toBe(false);
    expect(fixMatches({ original: "We eats", fix: "Wee ate" }, { wrong: "We eats", fix: "ate" })).toBe(true);
    expect(fixMatches({ original: "x", fix: "gate" }, { wrong: "x", fix: "ate" })).toBe(false);
  });

  it("ignores case, punctuation and curly apostrophes", () => {
    expect(normalize("Grandmother’s  House.")).toBe("grandmother's house");
  });
});

describe("totals", () => {
  it("weights precision over recall and counts flags on clean entries", () => {
    const clean: JournalCase = { id: "c", level: "A2", text: "I like tea.", errors: [] };
    const all = [entry, clean];
    const t = totals(all, [
      scoreCase(entry, [{ original: "eated", fix: "ate" }]),
      scoreCase(clean, [{ original: "I like tea", fix: "I love tea" }]),
    ]);
    expect(t.precision).toBeCloseTo(0.5);
    expect(t.recall).toBeCloseTo(0.5);
    expect(t.f05).toBeCloseTo(0.5);
    expect(t.cleanFlags).toBe(1);
    expect(t.fixRate).toBe(1);
  });
});
