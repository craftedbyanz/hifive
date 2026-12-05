// hifive's duotone icons on a 24 grid: a soft filled shape under a 2 px line drawing, so each
// icon reads at a glance and takes the colour of its card. Draw one per idea; never reuse a
// generic shape for different things.
export type Glyph = { line: string; fill?: string };

export const GLYPHS = {
  // the five ways to learn
  dictation: {
    fill: '<path d="M4 14h3v6H5.5A1.5 1.5 0 0 1 4 18.5zM20 14h-3v6h1.5a1.5 1.5 0 0 0 1.5-1.5z"/>',
    line: '<path d="M4 18v-6a8 8 0 0 1 16 0v6"/><path d="M4 14h3v6H5.5A1.5 1.5 0 0 1 4 18.5zM20 14h-3v6h1.5a1.5 1.5 0 0 0 1.5-1.5z"/>',
  },
  shadowing: {
    fill: '<rect x="9" y="3" width="6" height="11" rx="3"/>',
    line: '<rect x="9" y="3" width="6" height="11" rx="3"/><path d="M5 11a7 7 0 0 0 14 0M12 18v3M9 21h6"/>',
  },
  reading: {
    fill: '<path d="M2 5h6a4 4 0 0 1 4 4v11a3 3 0 0 0-3-3H2zM22 5h-6a4 4 0 0 0-4 4v11a3 3 0 0 1 3-3h7z"/>',
    line: '<path d="M2 5h6a4 4 0 0 1 4 4v11a3 3 0 0 0-3-3H2zM22 5h-6a4 4 0 0 0-4 4v11a3 3 0 0 1 3-3h7z"/>',
  },
  combining: {
    fill: '<rect x="2.5" y="5" width="12" height="6" rx="3"/><rect x="9.5" y="13" width="12" height="6" rx="3"/>',
    line: '<rect x="2.5" y="5" width="12" height="6" rx="3"/><rect x="9.5" y="13" width="12" height="6" rx="3"/><path d="M8 11v2.5a1.5 1.5 0 0 0 1.5 1.5"/>',
  },
  speaking: {
    fill: '<path d="M4 5h16v11H9l-5 4z"/>',
    line: '<path d="M4 5h16v11H9l-5 4z"/><path d="M8.5 10.5h.01M12 10.5h.01M15.5 10.5h.01"/>',
  },

  // vocabulary
  dictionary: {
    fill: '<path d="M5 3h11a2 2 0 0 1 2 2v14H7a2 2 0 0 0-2 2z"/>',
    line: '<path d="M5 21V5a2 2 0 0 1 2-2h11v14H7a2 2 0 0 0-2 2 2 2 0 0 0 2 2h11"/><circle cx="11.5" cy="9.5" r="2.5"/><path d="M13.3 11.3l1.7 1.7"/>',
  },
  save: { fill: '<path d="M6 3h12v18l-6-4-6 4z"/>', line: '<path d="M6 3h12v18l-6-4-6 4z"/><path d="M12 7v6M9 10h6"/>' },
  topics: { fill: '<path d="M12 3l9 5-9 5-9-5z"/>', line: '<path d="M12 3l9 5-9 5-9-5z"/><path d="M3 12.5l9 5 9-5M3 16.5l9 5 9-5"/>' },
  recall: {
    fill: '<rect x="2" y="6" width="20" height="12" rx="3"/>',
    line: '<rect x="2" y="6" width="20" height="12" rx="3"/><path d="M6 10h.01M10 10h.01M14 10h.01M18 10h.01M8 14h8"/>',
  },
  listen: {
    fill: '<path d="M3 9h4l5-4v14l-5-4H3z"/>',
    line: '<path d="M3 9h4l5-4v14l-5-4H3z"/><path d="M16 8.5a5 5 0 0 1 0 7M19 5.5a9 9 0 0 1 0 13"/>',
  },
  memory: {
    fill: '<rect x="3" y="13" width="4" height="8" rx="1.5"/><rect x="10" y="8" width="4" height="13" rx="1.5"/><rect x="17" y="3" width="4" height="18" rx="1.5"/>',
    line: '<rect x="3" y="13" width="4" height="8" rx="1.5"/><rect x="10" y="8" width="4" height="13" rx="1.5"/><rect x="17" y="3" width="4" height="18" rx="1.5"/>',
  },

  // small helpers
  command: {
    fill: '<rect x="9" y="9" width="6" height="6"/>',
    line: '<path d="M9 9V6a3 3 0 1 0-3 3h12a3 3 0 1 0-3-3v12a3 3 0 1 0 3-3H6a3 3 0 1 0 3 3z"/>',
  },
  cloud: {
    fill: '<path d="M7 19a5 5 0 0 1-.6-9.96A6 6 0 0 1 18 9a5 5 0 0 1 0 10z"/>',
    line: '<path d="M7 19a5 5 0 0 1-.6-9.96A6 6 0 0 1 18 9a5 5 0 0 1 0 10z"/><path d="M12 16v-5M9.5 13.5L12 11l2.5 2.5"/>',
  },
  paste: {
    fill: '<rect x="5" y="4" width="14" height="17" rx="2"/>',
    line: '<rect x="5" y="4" width="14" height="17" rx="2"/><rect x="9" y="2.5" width="6" height="3.5" rx="1"/><path d="M8.5 11h7M8.5 15h5"/>',
  },
  install: {
    fill: '<rect x="3" y="4" width="18" height="12" rx="2"/>',
    line: '<rect x="3" y="4" width="18" height="12" rx="2"/><path d="M8 20h8M12 16v4M12 7v5M9.5 9.5L12 12l2.5-2.5"/>',
  },
  keys: {
    fill: '<rect x="2.5" y="6" width="8.5" height="8.5" rx="2"/><rect x="13" y="6" width="8.5" height="8.5" rx="2"/>',
    line: '<rect x="2.5" y="6" width="8.5" height="8.5" rx="2"/><rect x="13" y="6" width="8.5" height="8.5" rx="2"/><path d="M6.8 8.5v4M16 9l1.5-.5v4M3 18.5h18"/>',
  },
  globe: {
    fill: '<circle cx="12" cy="12" r="9"/>',
    line: '<circle cx="12" cy="12" r="9"/><path d="M3 12h18M12 3c2.5 2.7 3.8 5.7 3.8 9s-1.3 6.3-3.8 9c-2.5-2.7-3.8-5.7-3.8-9S9.5 5.7 12 3z"/>',
  },
} satisfies Record<string, Glyph>;

export type GlyphName = keyof typeof GLYPHS;

/** An inline SVG of a glyph in one colour; `fillOpacity` sets the soft under-layer. */
export function glyph(name: GlyphName, color: string, size = 24, fillOpacity = 0.22, width = 2) {
  const g: Glyph = GLYPHS[name];
  const fill = g.fill ? `<g fill="${color}" fill-opacity="${fillOpacity}" stroke="none">${g.fill}</g>` : "";
  return `<svg width="${size}" height="${size}" viewBox="0 0 24 24" aria-hidden="true">${fill}<g fill="none" stroke="${color}" stroke-width="${width}" stroke-linecap="round" stroke-linejoin="round">${g.line}</g></svg>`;
}
