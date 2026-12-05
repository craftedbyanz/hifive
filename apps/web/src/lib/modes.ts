import { GLYPHS } from "./icons";

// The five ways to learn, coloured by the logo bars (docs/web-design-system.md).
export const MODES = [
  {
    id: "dictation",
    vi: "Nghe – Chép",
    en: "Dictation",
    ko: "받아쓰기",
    color: "#22C3DD",
    glyph: "dictation" as const,
    icon: GLYPHS.dictation.line,
  },
  {
    id: "shadowing",
    vi: "Nói theo",
    en: "Shadowing",
    ko: "따라 말하기",
    color: "#4C8DF6",
    glyph: "shadowing" as const,
    icon: GLYPHS.shadowing.line,
  },
  {
    id: "reading",
    vi: "Đọc hiểu",
    en: "Reading",
    ko: "읽기",
    color: "#6366F1",
    glyph: "reading" as const,
    icon: GLYPHS.reading.line,
  },
  {
    id: "combining",
    vi: "Ghép câu",
    en: "Combining",
    ko: "문장 합치기",
    color: "#8B5CF6",
    glyph: "combining" as const,
    icon: GLYPHS.combining.line,
  },
  {
    id: "speaking",
    vi: "Luyện nói",
    en: "Speaking",
    ko: "말하기",
    color: "#A855F7",
    glyph: "speaking" as const,
    icon: GLYPHS.speaking.line,
  },
] as const;

export function icon(stroke: string, paths: string, size = 24, width = 2) {
  return `<svg width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="${stroke}" stroke-width="${width}" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${paths}</svg>`;
}
