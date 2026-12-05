# Web design system

The component kit (tokens, components, motion, page templates) is in `docs/web-design-kit.md`; where sizes differ, the kit wins.

The look of the hifive website, where learners study in the browser and sync with the app. Approved on 4 December 2026: the **modern** direction. A warmer, serif "editorial" direction was designed and dropped. The code is in `apps/web` (`docs/web-plan.md`). The screens are designed on the canvas https://claude.ai/artifact/Ew7gWr31TBFyhwGakNiddM (boards "Design system" and "Hôm nay"). When a value here changes, update the canvas and this file together.

The approach (white paper, tight heavy type, pill controls, soft grey blocks, short looping demos) was studied from a modern product site. Only the method is borrowed. The colours, logo, mascot, copy and every demo are hifive's own. Don't copy another product's name, artwork, handwriting font or illustrations (CLAUDE.md).

## Principles

1. **White and ink, one accent.** Almost everything is white, a soft grey and near-black ink. Indigo is the only colour for actions. The five logo colours appear only as the dots of the five ways to learn.
2. **Blocks, not borders.** Layers are told apart by soft grey fills and 6–9 % ink hairlines. Shadows are kept for things that float: menus, popovers and the cards inside demo viewports.
3. **Show, don't tell.** A feature is explained by a short looping demo of the real thing (a cursor selects a word, a card flips), not by a paragraph.
4. **One curve.** Motion uses one easing, rises gently and never bounces text. With reduced motion, every demo rests on its final frame and still reads.

## Brand

- **Logo:** five rounded bars on an ink tile, refined on 4 December 2026 (canvas board "Logo"). The bars are a hand raised for a high five after each lesson and a voice's sound wave.
  - Grid 100: the tile radius is 22.5, and the fill is a radial gradient from `#2A2B33` (top centre) to `#111211`.
  - The bars are 9.6 wide with fully round ends, centred at 25.8 / 37.9 / 50 / 62.1 / 74.2 and standing on y 76.5. Heights are 28 / 41 / 50 / 38 / 27.
  - Colours, left to right: `#22C3DD`, `#4C8DF6`, `#6E72F5`, `#8B5CF6`, `#A855F7`. They are more even in lightness than the app's current `Palette.logoBars`, which hasn't been updated yet.
  - One drawing serves every size down to 16 px.
  - The wordmark **hifive** is Hanken Grotesk 750, −0.025em, about 0.7× the tile's height and 0.35× the tile away from it.
  - Don't stretch or tilt the tile, recolour bars, add outlines or shadows, or show the bars without their tile.
  - While audio plays, sync runs or something loads, the bars may move like a voice (scaleY 1 → 0.55, staggered). At rest the logo is still.
- **Mầm**, the study buddy, appears inside product moments (the island, suggestions), never as decoration.

## Colour

| Token | Value | Use |
|---|---|---|
| `paper` | `#FFFFFF` | Page background |
| `soft` | `#F4F4F2` | Inputs, secondary buttons, chips; cards at 72 % (`rgba(244,244,242,.72)`), hover `rgba(238,241,245,.86)` |
| `ink` | `#111211` | Text, primary buttons (hover `#2A2B28`), the island |
| `muted` | `#696A68` | Secondary text; body copy `#656663`, card copy `#747572`, captions `#858683` |
| `line` | `rgba(17,18,17,.09)` | Hairlines and the segmented-tab outline; `.06`–`.08` on floating surfaces |
| `accent` | `#6366F1` | Kicker dots, focus rings, progress |
| `accent-deep` | `#4338CA` | Accent text and links on white |
| `accent-tint` | `rgba(99,102,241,.09)` | Tinted buttons, avatar, FAQ toggles; `#EEF0FF` when opaque |

**Five ways to learn.** These are the logo's colours, used only as 26 px dots and orbit icons, white glyph inside.

**Icons.** One duotone set in `apps/web/src/lib/icons.ts`: a soft filled shape (22 % of the colour) under a 2 px round line, on a 24 grid. Each idea has its own drawing (dictionary, save, topics, recall, listen, memory, ⌘K, offline, paste, install, keys, interface language, and the five ways), and a generic shape never stands in for different things. On a colour card the icon is white in a translucent 40 px tile; on white it takes its colour on a 12 % tint of it. A tile tilts −8° and grows 8 % with a spring when its card is hovered. Languages show their own script on the tile (Aa, 한 글, 中 あ) instead of a flag.

| Mode | Colour |
|---|---|
| Nghe – Chép (listening) | `#22C3DD` |
| Nói theo (shadowing) | `#4C8DF6` |
| Đọc hiểu (reading) | `#6366F1` (the accent, close to the logo's `#6E72F5`) |
| Ghép câu (combining) | `#8B5CF6` |
| Luyện nói (speaking) | `#A855F7` |

**State colours.**

| State | Text | Tint |
|---|---|---|
| Correct, synced, saved | `#067647` | `rgba(8,185,120,.14)`; solid `#08B978` |
| Hard, warning | `#B54708` | `rgba(245,184,46,.3)` |
| Wrong, again | `#B42318` | `rgba(240,95,117,.16)` |

Review ratings use these colours on white pills, and "Tốt" is the ink button.

**Demo viewports.** Gradients run 160° from a saturated tint to almost white, one per kind of moment.

| Moment | Gradient |
|---|---|
| Review | `#C9CCFB → #E4E6FE → #F1F2FF` |
| Listening, capture | `#B4E6F1 → #DDF4F9 → #F0FAFC` |
| Journal, Mầm | `#DCCDFB → #EDE5FE → #F7F3FF` |

## Typography

One family: **Hanken Grotesk** (Google Fonts, full Vietnamese), weights 400–800, falling back to the system sans.

| Role | Size / weight | Tracking | Line height |
|---|---|---|---|
| Display (page hero) | 62 / 760 | −0.058em | 0.98 |
| Section title | 52 / 760 (46 beside a demo) | −0.048em | 1.02 |
| Title | 38 / 650 | −0.04em | 1.08 |
| Card word (flashcard) | 52 / 760 | −0.05em | 1 |
| Heading | 19 / 720 | −0.02em | 1.3 |
| Lede | 17 / 400, muted | 0 | 1.52 |
| Body | 15 / 400, `#656663` | 0 | 1.65 |
| Card title | 14 / 750 | −0.02em | 1.2 |
| Small | 12–13 / 500–650 | 0 | 1.5 |
| Caption label | 10–11 / 750, uppercase | +0.08em | 1 |
| Section kicker | 13 / 650 with a 17 px coloured dot | −0.015em | 1 |

Headings use sentence case. Lesson content (English words, example sentences) uses the same family. A phonetic line is plain muted text.

### Decorated type

A large heading usually runs over two lines, and only one short phrase in it is decorated, usually on the second line. Both decorative fonts include Vietnamese.

| Style | How | Example |
|---|---|---|
| Script word | Dancing Script 700, 1.16em, `#6366F1`, line-height 0 so the line keeps its height | "Năm cách học, *một* trí nhớ." |
| Pill word | Ink pill with white text, radius 999, padding .02em .3em .1em | "Thành một **thẻ**." |
| Marker | A tint block behind the phrase (mint `#B8F2D6`, lilac `#DDD6FE` or sun `#FDE68A`), .62em tall, rotated −2.5°, drawn left to right in 0.7 s | "38 từ mới đã bén rễ." |
| Five-colour text | The logo gradient `#22C3DD → #6E72F5 → #A855F7` clipped to the text; short phrases only | "Nở ra khi cần." |
| Rotating word | Three versions of a word (pill, gradient, script) take turns every 2.5 s with a blur | "Ôn tiếp trên iPhone / Android / mọi nơi" |
| Hand note | Pangolin, `#4338CA`, rotated −4°, with a hand-drawn arrow that draws itself; at most one per screen | "chưa thu phí đâu!" |

## Shape and depth

- **Pills (999)** for every button, tab, chip, input and the nav capsule.
- **Radii:**

  | Radius | Use |
  |---|---|
  | 8 | Key caps, small rows |
  | 14 | Menus |
  | 17 | Cards |
  | 19 | FAQ items |
  | 24 | Inner panels |
  | 28 | Demo cards |
  | 32 | Demo viewports |

- **Shadows:**

  | Shadow | Value |
  |---|---|
  | Menu or popover | `0 12px 32px -12px rgba(17,18,17,.18)` |
  | Demo card | `0 24px 56px -20px` in the viewport's hue at about .3 |
  | Floating icon | `0 8px 24px rgba(28,58,96,.16)` |

  Nothing else has a shadow.
- **Glass:** only the nav capsule, `rgba(255,255,255,.82)` with a 16 px backdrop blur, and an 90 px white fade above the page so content slides under it.

## Layout

- Content max width 1180; hero copy 820; section intros 650 centred; feature grids 900.
- The hero starts 128 px from the top, under the floating nav. Sections are 130 px apart, and the closing section has 140 / 120.
- Grids have 12 px gaps for cards and 20 px between large blocks. Practice cards sit in 5 columns on desktop.

## Components

- **Nav capsule:** fixed 14 px from the top, a three-column grid: logo, links, controls. Links are 13 / 500, and hovering one fades its siblings to 50 %. On the right are the sync dot with a ping ("Đã đồng bộ"), a small ink pill for the next action ("Ôn 24 thẻ") and a tinted avatar.
- **Buttons:**

  | Button | Look | Use |
  |---|---|---|
  | Primary | Ink, white 14 / 650, height 44 (48 large, 32 small) | |
  | Secondary | `soft` | |
  | Ghost | Inset 1 px line | |
  | Tinted | `accent-tint` with `accent-deep` text | Save, add |

  Hover lifts 2 px.
- **Search:** a 54 px `soft` pill with a ⌘K key cap. Results drop into a white menu with radius 14 and the menu shadow.
- **Segmented tabs:** a pill track with a line outline. The active tab is `#EFEFED`, and its 1.5 px underline fills over the tab's time (`progress`).
- **Demo viewport:** a 32 px radius gradient block, 430–500 px tall, holding one white demo card. Below it sits a caption grid: a 150 px uppercase step label beside a heading and a muted line.
- **Feature card:** a `soft` card, radius 17, with a mode dot, a 14 / 750 title and 12 px copy. It lifts 2 px on hover and its dot bounces.
- **Chip:** 38 px `soft` pill, the word at 600 and its meaning in small muted text.
- **Key cap:** white, 1 px line, radius 8, 12 / 700, with a 2 px bottom shadow that disappears when "pressed".
- **Island:** a black capsule (210 × 40) at the top of a viewport or page. It expands to a Mầm panel (about 560 × 170, radius 38) for a suggestion or a running focus session, mirroring the iOS Live Activity.
- **FAQ item:** radius 19 with a near-invisible line. The + turns 45° when open, and the answer opens by animating `grid-template-rows` from 0fr to 1fr.
- **Toast card:** a white card that slides in from the right with a thumbnail, a title, one muted line and "Hoàn tác".

## Motion

| Name | What | Timing |
|---|---|---|
| `rise` | Page and section entrance, translateY 18 → 0, fade in | 0.9 s, `cubic-bezier(.2,.72,.22,1)`; grid items staggered 70 ms |
| `page-in` | Content swap in a viewport: scale 1.035 → 1, blur 4 → 0, opacity .25 → 1 | 0.7 s |
| `copy-in` | Captions and suggestions, translateY 8 → 0 | 0.5 s |
| `drop` | Menus, translateY −8 and scale .97 → none | 0.22 s |
| `progress` | Tab underline scaleX 0 → 1 | Linear, the tab's time (5.2 s) |
| Hover | Lift 2 px; nav siblings to 50 % | 0.2–0.24 s |

The main easing is `cubic-bezier(.16,1,.3,1)`. Spring pops (a popover opening, a badge) use `cubic-bezier(.3,1.35,.5,1)` on shape only, never on text.

**Choreographed demos** loop with keyframe percentages on a shared duration.

- **Capture (8 s):** a cursor selects a word, its meaning popover opens from 30 % × 14 %, the cursor presses "Lưu thẻ", the button turns green, a toast card slides in and the saved-word badge bounces.
- **Review (5.2 s):** the `Space` key cap presses, the card flips in 3D, "Tốt" taps, its tick draws, and the counter slides 15 → 16.
- **Dictation:** the sentence types out with a caret, then right words tint green and wrong ones red.
- **Island (7 s):** grows, shows the Mầm suggestion with a blur-in, then shrinks.
- **Today tabs** advance every 5.6 s until the learner picks one.

**Ambient motion:**
- The sync dot pings.
- A scroll cue sits under the hero.
- Two marquee rows of learned words drift in opposite directions (40 s and 46 s) under an edge-fade mask.
- The five mode icons orbit the logo (40 s) and counter-rotate to stay upright.

**Reduced motion:** `prefers-reduced-motion: reduce` turns every animation and transition off. Choreographies must therefore read correctly in their resting state.

## Footer

"Home" means the landing page, the product showcase a visitor sees before signing in. Only it ends on a footer, a light one (see the design kit). Once signed in, hifive is the study app: the signed-in pages, the public pages and every study screen end without a footer.

## Patterns learned, and what makes them hifive

The modern direction was learned from a product site whose structure works well. These are the patterns we keep, each written the way hifive uses it. Reuse them so every page feels like one site.

| Pattern | How it works | hifive's version |
|---|---|---|
| Floating nav capsule | Fixed pill, logo left, links centre, one action right; hovering a link fades the others | The action is the next study step ("Ôn 24 thẻ"); a sync dot pings beside it |
| Centred hero | Small label, tight display heading, one muted line, actions, a small requirement line | The greeting uses the learner's name in script, and the hero holds the dictionary search |
| Demo viewport | A large rounded gradient block showing the product, with tabs above and a caption grid below | Real study moments: a flashcard flipping, a sentence being typed, a journal being marked |
| Auto-advancing tabs | Each tab's underline fills over its time, then the next tab opens | Today's three steps |
| Choreographed loops | A fake cursor and key presses act out a feature on a loop | Selecting a word and saving it as a card; Space and 1–4 in review |
| Expanding capsule | A small black pill grows into a panel | The Mầm island, which mirrors the iOS Live Activity |
| Feature grid | Soft grey cards with a coloured dot and a short title | Five ways to learn, coloured by the logo bars |
| Decorated heading words | One script word, a pill word or a marker in a two-line heading | Dancing Script in indigo, mint, lilac or sun markers, the five-colour gradient |
| Hand notes | A tilted handwritten line with an arrow | Mầm's voice: short, warm, at most one per screen |
| Marquee | Rows of items drifting under an edge-fade mask | The words learned this week, with their Vietnamese meaning |
| FAQ | A two-column section with a big title left and soft accordions right | Questions about sync, offline and cost |

**hifive's own marks.** These belong only to hifive and appear on every page:

1. **Five bars that talk.** The logo's bars move like a voice whenever something plays, syncs or loads.
2. **Mầm.** The study buddy appears in the island, in hand notes and in suggestions, and speaks Vietnamese.
3. **Five colours, five ways to learn.** The logo colours appear only as mode dots and the gradient text.
4. **The garden.** Finishing something grows a tree: the finish screen, the "bén rễ" heading and the garden page.
5. **Study content as decoration.** Real words with their meanings fill marquees, demos and examples, never lorem ipsum.

Don't take the source site's name, logo, handwriting font, illustrations, copy or demos.

## Public pages

The site has four public pages beside the landing page. Signed out, the nav lists them: Tính năng, Có gì mới (with a "Mới" badge), Hướng dẫn and Góp ý, with "Đăng nhập" on the right. The landing's footer links to them too.

Each of the first three opens the same way:
1. A 76 px colour disc with a white line icon pops in, then floats.
2. The page title is written in Dancing Script at 108 px in the page's colour, revealed left to right over 1.6 s.
3. One muted line under it.

Every page has its own colour:

| Page | Colour | Body |
|---|---|---|
| Tính năng | `#22C3DD` | A search pill and category chips filter a three-column grid of soft cards. Wide cards carry two floating study chips, such as "resilient" and "kiên cường", that spread apart on hover. Each card ends in "Xem cách dùng →". |
| Có gì mới | `#6366F1` | Builds as rows: build, date, title and summary sit in a sticky left column, and the right column has Mới, Cải tiến and Sửa lỗi lists. A segmented Tất cả / iPhone / Web filter is at the top. |
| Hướng dẫn | `#A855F7` | An "ask Mầm" field with two suggested questions answers in a black card. Topic sections alternate white and soft grey. Each one pairs a script title, an article list and "Xem cả N bài" with an artwork of tall rounded bars in the topic's colour that grow from the bottom. |
| Góp ý | ink | A split page. The left side has a large heading with rose and sun markers and a hand note. The right side has three round pickers (Lỗi `#F97066`, Góp ý `#6366F1`, Ý tưởng `#F5B82E`), a text box with a counter, optional email, attachment and device-info pills, and a send button that turns ink once there is text. Sending draws a green ring and tick. |

## Scroll and interaction effects

These were found by scrolling, hovering and clicking through the reference site in a browser.

- **Nav band.** A white fade sits behind the fixed capsule, so content blurs out under it instead of cutting off.
- **Scroll reveal.** Sections and cards rise 40 px from a 6 px blur as they enter the viewport. Use CSS `animation-timeline: view()`, with `entry 0%` to `cover 14%` (the kit has the details), and stagger siblings by later ranges.
- **Scroll progress.** A 3 px bar of the logo gradient across the top fills as the page scrolls.
- **Growing art.** Tall rounded bars scale up from their base when their section comes into view.
- **Script label and grey sentence.** A coloured script word is followed by a grey sentence of the same size, for example "*Nghe – Chép.* Nghe từng câu, gõ lại từng chữ." Use it for section openers inside long pages.
- **Card rail.** A row of coloured cards that runs off the right edge, each with a title, a short line and a small pill button. It scrolls sideways.
- **Hover lift.** Cards rise 4 px and gain a soft shadow. Arrows in links slide 4 px.
- **Selection pop.** A chosen option scales to 1.06 and gains a ring 7 px out in its colour, while the others shrink to 0.94.

Scroll-driven effects only run when the page is shorter than 1300 px of viewport. Design boards rendered at full height therefore show the finished state.
