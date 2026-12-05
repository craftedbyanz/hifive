// Interface languages of the website (docs/web-design-kit.md §6). Vietnamese lives at `/`,
// the others under their code. Strings are written in place as (vi, en, ko) triplets for now.
export const LANGS = ["vi", "en", "ko"] as const;
export type Lang = (typeof LANGS)[number];

export const LANG_NAMES: Record<Lang, string> = { vi: "Tiếng Việt", en: "English", ko: "한국어" };

export function langOf(url: URL): Lang {
  const first = url.pathname.split("/")[1];
  return first === "en" || first === "ko" ? first : "vi";
}

/** Returns a picker for the page's language: `t("Xin chào", "Hello", "안녕")`. */
export function tr(lang: Lang) {
  return (vi: string, en: string, ko: string) => (lang === "en" ? en : lang === "ko" ? ko : vi);
}

/** A site path in the given language: `href("en", "/features")` → `/en/features`. */
export function href(lang: Lang, path = "/") {
  const p = path.startsWith("/") ? path : `/${path}`;
  return lang === "vi" ? p : `/${lang}${p === "/" ? "/" : p}`;
}

/** The same page in another language. */
export function switchLang(url: URL, to: Lang) {
  const rest = url.pathname.replace(/^\/(en|ko)(?=\/|$)/, "") || "/";
  return href(to, rest);
}
