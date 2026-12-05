# hifive web design kit

This kit lists the building blocks of the hifive website: tokens, components, motion and page templates. Each entry says what it is, the values to build it with, and how hifive uses it. `docs/web-design-system.md` holds the brand (logo, colours, decorated type, the public pages). Where a size or timing here differs from that file, this kit wins.

The kit was put together on 2026-12-05 by browsing a reference product site in Chrome. We scrolled every section, hovered and pressed controls, used the search, the guide's question box and the feedback form, and read the computed styles. Only proportions, timings and patterns were taken. The colours, fonts for decoration, copy, artwork and demos are hifive's own. The kit board on the canvas (`Kit`) shows each component live.

## 1. Tokens

### Neutrals

| Token | Value | Use |
|---|---|---|
| `paper` | `#FFFFFF` | Page |
| `soft` | `#F4F4F2` | Cards, alternating sections, chips |
| `soft-2` | `#ECECEA` | Hovered chip, pressed row |
| `line` | `rgba(17,18,17,.09)` | Hairlines, card borders |
| `ink` | `#111211` | Text, primary buttons, dark bands |
| `ink-hover` | `#2A2B2A` | Primary button hover |
| `muted` | `#696A68` | Secondary text |
| `faint` | `#9A9A97` | Captions, disabled text |
| `night` | `#000000` | Full-bleed dark band (one per page at most) |

Grey continuation text (the second half of a lead sentence) is `#86868B`.

### Accents

The accent is indigo `#6366F1` (`deep` `#4338CA`, `tint` `rgba(99,102,241,.09)`).

Each section of a long page may take one of these colours for its script kicker and its accent phrase:

| Colour | Hex | Typical section |
|---|---|---|
| Cyan | `#22C3DD` | Nghe |
| Blue | `#4C8DF6` | Từ vựng |
| Indigo | `#6366F1` | Ôn, Tính năng, Có gì mới |
| Violet | `#8B5CF6` | Đọc, viết |
| Purple | `#A855F7` | Hướng dẫn, đồng bộ |
| Coral | `#F97066` | Lỗi, warnings |
| Sun | `#F5B82E` | Ý tưởng, garden highlights |
| Green | `#08B978` | Success, sync, garden |

### Type: Hanken Grotesk

| Role | Size / weight | Tracking | Line height |
|---|---|---|---|
| Hero | 80 / 650 | −0.03em | 1.05 |
| Section | 56 / 650 | −0.035em | 1.07 |
| Lead heading | 44–48 / 650 | −0.02em | 1.1 |
| Card title | 26–28 / 650 | −0.01em | 1.15 |
| Lead text | 19 / 400 | 0 | 1.55 |
| Body | 16 / 400 | 0 | 1.6 |
| Small | 14 / 500 | 0 | 1.5 |
| Caption | 12–13 / 500 | 0 | 1.45 |
| Kicker caps | 11 / 700 | 0.14em | 1 |

A **lead heading** has a coloured script word followed by a grey sentence of the same size, for example "*Nghe – Chép.* Nghe từng câu, gõ lại từng chữ." In **lead text**, the first clause is ink and semibold and the rest is muted.

### Decorative fonts

- **Dancing Script 700:** kickers, page titles and one word in a heading.
- **Pangolin:** hand notes.
- **SF Mono / ui-monospace:** codes and shortcuts.

### Radius

| Value | Use |
|---|---|
| 999 | Pills, buttons, chips, segmented controls |
| 50% | Icon discs, round buttons |
| 32 | Demo viewports |
| 28 | Feature and bento cards |
| 24 | Inputs, text areas, modals |
| 13 | Small cards inside demos |
| 8–10 | Keys, tags |

### Shadow

| Name | Value |
|---|---|
| Rest | none (cards are flat soft grey) |
| Card hover | `0 16px 34px rgba(28,35,48,.06)` with background changing to white |
| Popover | `0 12px 32px -12px rgba(17,18,17,.18)` |
| Dark float | `0 18px 36px rgba(0,0,0,.55), inset 0 1px 0 rgba(255,255,255,.1)` |
| Colour glow | `0 10px 26px <accent at 32%>`, for coloured buttons and discs |
| Focus | `0 0 0 3px #fff, 0 0 0 5px #6366F1`. Outline elsewhere: `2px solid #6366F1`, offset 2. |

### Layout

- Content is 1180 px wide with 24 px gutters. Wide grids and rails can reach 1320 px.
- Section padding is 110–140 px top and bottom, and the hero has 150 px above it.
- Alternate `paper` and `soft` full-bleed sections. Use at most one `night` band per page.

## 2. Motion

| Token | Value | Use |
|---|---|---|
| `fast` | 0.14–0.2 s ease | Hover colours and backgrounds |
| `out` | `cubic-bezier(.16,1,.3,1)` | Entrances, card lifts |
| `out-soft` | `cubic-bezier(.22,1,.36,1)` | Captions, tab panels |
| `spring-open` | `cubic-bezier(.26,1.12,.32,1)` | Panels, the island, the ask box opening |
| `spring-close` | `cubic-bezier(.3,.9,.32,1)` | Closing them |
| `in-out` | `cubic-bezier(.65,0,.35,1)` | Width changes, progress |

**Press and hover:**

| Element | Hover | Press |
|---|---|---|
| Button | rises 2 px | scales to 0.97 |
| Header "Ôn" button | scales to 1.03 | scales to 0.97 |
| Icon button | — | scales to 0.92–0.95 |
| Card | rises 4 px and gains the hover shadow | — |
| Link arrow | slides 4 px | — |

**Entrances:**
- `page-in`: from `translateY(8px) scale(.985)` with blur 4 px, over 0.5 s with `out`.
- `surface-in`: from `translateY(10px) scale(.975)` with blur 5 px.
- `popover-in`: from `translateY(-5px) scale(.97)`.
- `caption-in`: from `translateY(10px)`.
- `ping`: scale 2.5 while fading, for live dots.

**Scroll:**
- Sections rise from blur as they enter (CSS `view()` timeline) and are fully shown about a fifth of the way up the screen (`entry 0%` to `cover 14%`; the second block `entry 8%` to `cover 20%`), so tall screens never show a half-faded block. Sections that clip their content use `overflow: clip`, not `hidden`, which would make them the timeline's scroller.
- Sticky side columns sit at `top: 112px`.
- Rails scroll sideways with round previous and next buttons.

Everything respects `prefers-reduced-motion`: loops stop and entrances become fades.

## 3. Components

| Component | Build | hifive use |
|---|---|---|
| **Nav capsule** | Fixed, 1180 wide, white at 82 % with 16 px blur and a hairline. A white fade band sits under it. Hovering a link dims the other links. | Signed out: Tính năng · Có gì mới (Mới badge) · Hướng dẫn · Góp ý, with "Đăng nhập". Signed in: Hôm nay · Ôn tập · Luyện nghe · Đọc, viết · Từ của tôi · Vườn, then ⌘K, the language switch, the sync dot, "Ôn 24 thẻ" and the avatar (account). "Đăng nhập" opens the sign-in page. |
| **Promo pill** | A white pill with a hairline: coloured label chip, short text, an optional mono code and an arrow. Hover darkens the border, adds a shadow and darkens the arrow. | "Mới · Đọc hiểu 5 bước →" above the landing hero. |
| **Primary button** | Ink pill 48–56 px tall with weight-600 text; hover `ink-hover` and 2 px rise; press 0.97. | "Đăng nhập", "Bắt đầu ôn". |
| **Secondary button** | A white or `soft` pill with a hairline. | "Tìm hiểu thêm". |
| **Accent link** | Accent text with a › that slides on hover. | "Xem cả 9 bài ›". |
| **Kicker** | A small script word in the section colour, above the heading. Alternatively, caps at 11 px with 0.14em tracking. | "*Mỗi ngày*", "TRƯỚC KHI BẮT ĐẦU". |
| **Two-line heading** | The first line is plain. The second carries one decoration: an accent colour, a pill, a marker, or the selection frame. | "Năm cách học, *một* trí nhớ." |
| **Selection frame** | An italic accent phrase inside a tinted box with a 1 px border and four square handles, like text being selected. | Reads as "select a word to look it up": "Bôi *một từ*. Thành một thẻ." |
| **Segmented tabs** | A `soft` pill track with a white active pill and a soft shadow; the pill slides. | Choosing a demo; the changelog's Tất cả / iPhone / Web filter. |
| **Underline tabs** | Muted labels; the active one is ink with a 2 px underline, and a caption under the row changes with the tab. | Steps of a demo (Survey · Question · Read · Recite · Review). |
| **Auto chips** | A row of chips that light up one by one as a demo plays, with a coloured dot, a bold name and a muted description. | Steps of the review demo (Lật · Chấm · Lịch ôn). |
| **Feature card (colour)** | 28 radius, a full colour or gradient fill, an icon and white title, two lines of text, a small white "Tìm hiểu thêm" pill, a demo inside, and a "Phím tắt" footer label. Laid out in a rail. | The five ways to learn, each in its mode colour. |
| **Mini card** | White, 28 radius. An icon in the accent colour, then a sentence whose second half is in the accent colour. A black round + at the bottom right opens a modal. | "Bôi đen một từ, *thấy ngay nghĩa tiếng Việt*." |
| **Bento card** | `soft`, 28 radius, in a 3–5 column grid with some cards spanning two. An icon disc, title, text and "Xem cách dùng →". Hover turns it white with a hairline and the hover shadow. Wide cards hold a small demo. | The Tính năng page. |
| **Modal** | The backdrop dims to 40 % ink with an 8 px blur; a white card (24 radius) holds the icon, a small label, the title and the text; × or Esc closes it. | Card details, ⌘K. |
| **Rail controls** | Two round buttons (36 px, `soft`) under the rail's right edge; the disabled one fades. | Every sideways rail. |
| **Curved carousel** | The centre slide is flat and the side slides bend away, with round arrows on the far edges and segmented tabs above. | Today's three steps on the landing page. |
| **Icon dock** | Square dark tiles 64 px wide; the centre one is larger, has a coloured edge glow and shows its label below. Moves every 2.5 s. | The five modes on a night band. |
| **FAQ** | Two columns: a caps kicker with a large title on the left; on the right, cards with a hairline and a round + that turns into × when open. | Landing FAQ. |
| **Story end** | Logo, a script wordmark, three lines of who makes it and why, and a softly tilted card showing a demo. | "hifive, made in Vietnam for Vietnamese learners." |
| **Icon field CTA** | The last call to action, surrounded by floating mode icons at different depths. The far ones are blurred and slow, and they drift. | "Học một chút, mỗi ngày." with Apple / Google sign-in. |
| **Page hero** | A 76 px colour disc with a white icon that pops in and floats, a Dancing Script title at 108 px written left to right, one muted line, then a search or ask field. | Tính năng, Có gì mới, Hướng dẫn. |
| **Ask box** | An 18-radius field with a round send button that turns ink once there is text. Asking opens it into a panel: the question in bold, then the answer written in with bullets and "Đọc bài: …" links, with the field moved to the bottom. | Hướng dẫn: "Hỏi Mầm". |
| **Changelog row** | A sticky meta column on the left (`top:112px`: version, date, title, summary) and grouped lists on the right (Mới ✦ green, Cải tiến ↑ indigo, Sửa lỗi blue/amber), each with a fading hairline after its label. | Có gì mới. |
| **Kind picker** | Three round 76 px badges. The chosen one is saturated, scales to 1.06 and gets a ring 7 px out; the others go pale and shrink to 0.94. | Góp ý: Lỗi · Góp ý · Ý tưởng. |
| **Text area** | 24–26 radius, padding 24, a live counter at the bottom right, and the focus ring. | Góp ý, Nhật ký. |
| **Footer** | The landing ends with a light footer: logo, a two-line description, a "Học ngay trên web" button and "made in Vietnam" on the left; columns Khám phá, Bắt đầu với hifive and Thông tin pháp lý; a bottom row with ©, the three languages and the tagline. Signed-in pages have no footer. | Landing only. |

## 4. Page templates

| Page | Order |
|---|---|
| Landing | The product showcase in §5, ending with the light footer. |
| Tính năng | Page hero with search → filter chips → bento grid → modal details. |
| Có gì mới | Page hero → segmented filter → changelog rows. |
| Hướng dẫn | Page hero with the ask box and suggestions → "Mới dùng?" links → alternating topic sections with drawn bar art. |
| Góp ý | A split page: heading with markers and a hand note on the left; kind picker and form on the right; a drawn tick when sent. |
| Signed-in Hôm nay | App nav → greeting and search → today's steps → practice → garden. No footer: after sign-in the site is the study app. |
| Đăng nhập | Script lockup, two-line heading. Left panel: Apple and Google. Right panel: a QR (scan line, 60 s countdown) and three numbered steps; once the phone confirms, a drawn tick and "Vào học". |
| Luyện nghe | Kicker and heading left, segmented Nghe hiểu · Nghe – Chép · Nói theo right. Main: a tinted player (sentence progress, waveform, speed, shortcuts), the typing field, then word-by-word results (green right, red wrong, dashed missing), one explanation and actions. Side: today's minutes, next lessons, a Mầm note. |
| Đọc, viết | One page with three tabs. Nhật ký: the editor card (date, prompt, word count, "Nhờ Mầm chữa") with corrections inline (struck red, added green), and correction cards in the side. Đọc hiểu: a five-step stepper, the article card and the learner's questions. Ghép câu: sentence chips, the answer field, the verdict card. |
| Từ của tôi | A big count of remembered words, deck tiles in their colours (the chosen one ringed), then the chosen deck's word table: word, meaning, five memory bars, next review. "Tạo bộ mới" opens a sheet with topic chips, "Mầm chọn 20 từ" or "Dán danh sách". |
| Vườn | An illustrated garden of trees in the mode colours that grow in one by one, three stat tiles and a dark focus card with a 25-minute ring. |
| Tài khoản | Sync panel (status, "Đồng bộ ngay", devices) beside settings rows: interface language, study language, daily goal, voice, review shortcuts (toggle), browser extension, reminders (on the phone). A quiet row for data export, sign-out and deleting the account. |
| ⌘K | A centred glass palette over the blurred page: search field, grouped results (Từ điển, Từ của tôi, Đi tới with G-key shortcuts, Hành động), a hint bar. |
| Tiện ích trình duyệt | On any article a selected word gets the dark bubble (meaning, save, translate sentence, which deck has it). The toolbar icon shows the due count and opens a popup: due cards, "Ôn ngay", words saved from the page. |

## 5. Landing as a product showcase

The landing sells the product by showing it working, one idea per section, alternating white and tinted bands. Each section is a two-line heading (statement, then promise), one lead line, then a live demo. Demos are CSS and SVG loops built from real study content, never screenshots or video files, so they stay sharp, translate with the page and weigh nothing.

| # | Section | Layout | Demo and effect |
|---|---|---|---|
| 1 | Hero | Promo pill, device trio (iPad, laptop, iPhone), script lockup "hifive", 80 px heading with a rotating last word, lead, Apple and Google buttons, hand note, scroll cue. | Each screen greets in one language, in turn over a 9 s cycle: the laptop writes "hello" as one pen stroke, the iPad 你好 (Ma Shan Zheng), the iPhone 안녕 / 하세요 (Nanum Pen Script). The two greetings are revealed as an outline behind a soft moving edge, then inked; their faces are cut to these glyphs (`apps/web/scripts/hello-fonts.sh`, about 6 KB, inlined). |
| 2 | One memory | Heading left, lead right, then a full-width rail of 880 × 500 demo viewports, 32 radius, with a pause pill and a caption on a dark gradient. The active demo is centred with its neighbours cut by both screen edges; the strip repeats (C A B C A B) so it never shows an empty edge and loops without a jump. | Rail steps every 6 s: a card flips and "Tốt" is pressed; a dictation line types itself and words tick green; a grade on the laptop flies to the phone and its count goes 15 → 16. |
| 3 | Vocabulary | Script kicker in the section colour plus a grey lead, rail of 300 × 460 colour cards with prev/next. | Each card holds a small working mock: a dictionary entry, a "saved" toast, topic chips, a recall field with a caret. |
| 4 | Select a word | Faded feature tabs with a hand note, heading with the selection frame, an app window (traffic lights, address bar) holding an article. | The word is highlighted, then the dark popover springs in; four auto chips light up one after another. |
| 5 | Read and write | Script lead left, a button right, then a bento grid: the journal as a large card (two columns, two rows), reading and combining beside it, speaking, dictation and shadowing below. Each card is tinted in its mode colour with a white demo panel. | Each card loops its own demo: Mầm strikes and corrects three mistakes in a journal entry while fix cards slide in; the five reading steps light up in turn; two sentences merge into one with a tick; the 4 – 3 – 2 bars fill with rising words a minute; dictation marks words right, wrong and missing; the learner's waveform lights up a beat behind the voice. |
| 6 | Five ways | Black band with the logo, heading, a masked icon dock and two actions. | The dock slides one tile at a time. |
| 7 | Only in the app | Grey band, script kicker "Chỉ có trên app", heading with a pill phrase, then feature cards on both sides of one large iPhone (300 × 620), a row of extras (offline, reminders, recordings stay on the phone) and a download card: app icon, App Store and Google Play badges and a QR code, all pointing at `https://hifive.app/get`. | The iPhone shows what only the phone does, one feature every 5 s while on screen (the card's underline fills) until the visitor picks one: a focus timer with a growing tree and blocked apps, the focus Live Activity on the lock screen with the Dynamic Island opened, three words arriving as lock-screen notifications, the camera scanning a book page where a word is picked and its meaning pops up. |
| 8 | Every day | Script kicker, segmented tabs, a full-bleed curved carousel of five slides (centre 960 × 600; the side slides sit 20 px away at ±16° rotateY, bend towards the viewer and run off both screen edges; round ‹ › buttons on the edges; each slide a mesh gradient with the five bars as wallpaper), a floating "all features" pill. Every slide holds a real screen: today's three steps with progress rings, the garden with trees in the mode colours, the class leaderboard, the week's chart with the streak, a lock screen with two reminders. | Slides advance every 5.6 s while on screen (the tab's underline fills) until the visitor picks one; the slides swing on the spring curve and their content enters in turn. |
| 9 | Mầm | Script kicker, heading, a tinted stage with the dark island, underline tabs with a caption. | Tabs swap what Mầm says. |
| 10 | Small helpers | Grey band, mini cards with +, prev/next. | Lift on hover. |
| 11 | Languages | Three cards: English, Korean, more coming. | Takes the place a pricing table would have until there is billing. |
| 12 | FAQ | A sticky title with links to the guide and feedback on the left; six bordered questions on the right (languages, price, sync, install, offline, AI and data), the first one open. | The + turns 45° into × and the answer opens on the spring. |
| 13 | Story | Logo, script wordmark, a short "made in Vietnam" note, a tilted card. | The card sways; its word rotates học / learn / 배우다. |
| 14 | End | A 112 px app icon, heading, and three dark badges (Web, App Store, Google Play) over a field of gradient app tiles in the mode colours and floating words; then the footer. | Tiles drift at different speeds and tilts; far ones are blurred and faded for depth. |

Rules for demos:

- Loops last 6–9 s with long holds, so a reader can follow one step before the next.
- Show one action per demo and caption it in one sentence.
- Every demo stops under `prefers-reduced-motion` and shows its end state.
- Each demo uses its mode's accent as the background tint.

### Polish

- **Hero stage.** The device trio floats slowly. Moving the pointer across it tilts the group up to 8° towards the pointer (`rotateY`/`rotateX`, 1 s ease-out), and the phones part by 10 px. On the site this follows the pointer smoothly; the canvas uses five hover zones.
- **Screen glare.** A soft white band sweeps across every device screen every 7 s.
- **Handwriting.** The laptop writes "hello" as one pen stroke (an SVG path drawn with `stroke-dashoffset`), then the iPad and the iPhone write their greetings; all three hold, fade and write again.
- **Rails.** Every card rail has ‹ › buttons that move it one card (316 px) on the ease-out curve and stop flush on the last card; the button at an end fades to 35 % and stops taking clicks. Cards enter one after another as the rail scrolls into view (60 px slide, scale .96 → 1, each 8 % of the range later).
- **Buttons.** Dark buttons have a light band that sweeps across on hover, rise 2 px with a soft shadow, and press to .97 on the spring. Every control shows a 2 px indigo focus ring 3 px out.
- **Cards.** Lift 6 px and turn −0.35° on hover; the "Tìm hiểu thêm" pill nudges 4 px right; the + of a mini card turns 90°.
- **Languages.** Text that changes language fades in from a 6 px blur in .5 s.
- **On the site, not the canvas.** Demos start only when they scroll into view and pause when they leave (an intersection observer); rails also move by drag and trackpad.

## 6. Languages

- The web interface is Vietnamese, English and Korean. The switcher sits first in the nav's right slot: a globe, the current code (VI, EN, KO) and a chevron. It opens on hover or focus and closes once a language is picked. Each option has a radio dot.
- Korean text uses Noto Sans KR, and Nanum Pen Script where the others use a script face.
- The course language (what is studied) is separate from the interface language.

## 7. What stays hifive's own

The kit gives the structure. These marks keep the site from looking like anyone else's:

- **The five bars.** They talk while audio plays, sync runs or something loads, and they become the art in the guide.
- **Mầm.** It speaks in hand notes, answers in the ask box and suggests the next step in the island.
- **Study content as decoration.** Real words and meanings fill cards and demos.
- **The garden.** Finishing anything grows a tree.
- **The selection frame.** Selecting a word is how you learn it on the web.
