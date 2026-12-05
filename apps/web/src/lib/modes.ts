// The five ways to learn, coloured by the logo bars (docs/web-design-system.md).
export const MODES = [
  { id: "dictation", vi: "Nghe – Chép", en: "Dictation", ko: "받아쓰기", color: "#22C3DD", icon: '<path d="M3 12h2l3-7 4 14 3-7h6"/>' },
  {
    id: "shadowing",
    vi: "Nói theo",
    en: "Shadowing",
    ko: "따라 말하기",
    color: "#4C8DF6",
    icon: '<path d="M12 3a4 4 0 0 1 4 4v4a4 4 0 0 1-8 0V7a4 4 0 0 1 4-4zM5 11a7 7 0 0 0 14 0M12 18v3"/>',
  },
  {
    id: "reading",
    vi: "Đọc hiểu",
    en: "Reading",
    ko: "읽기",
    color: "#6366F1",
    icon: '<path d="M4 19V5a2 2 0 0 1 2-2h13v16H6a2 2 0 0 0-2 2z"/>',
  },
  {
    id: "combining",
    vi: "Ghép câu",
    en: "Combining",
    ko: "문장 합치기",
    color: "#8B5CF6",
    icon: '<path d="M8 7h8M8 12h8M8 17h5"/><path d="M4 7h.01M4 12h.01M4 17h.01"/>',
  },
  { id: "speaking", vi: "Luyện nói", en: "Speaking", ko: "말하기", color: "#A855F7", icon: '<path d="M4 5h16v11H9l-5 4z"/>' },
] as const;

export function icon(stroke: string, paths: string, size = 24, width = 2) {
  return `<svg width="${size}" height="${size}" viewBox="0 0 24 24" fill="none" stroke="${stroke}" stroke-width="${width}" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">${paths}</svg>`;
}
