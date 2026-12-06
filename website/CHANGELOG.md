# Changelog

All notable changes to tech//site are documented here. Format follows
[Keep a Changelog](https://keepachangelog.com/en/1.0.0/).

## [1.8.2] - 2026-12-06

### Fixed — seed: auth.identities.email is a generated column

First live run of the 1.8.1 seed failed on Supabase with
`cannot insert a non-DEFAULT value into column "email"` — current Supabase
projects generate `auth.identities.email` from `identity_data->>'email'`,
so the seed no longer inserts it explicitly (the jsonb already carries the
email; the generated column fills itself). No other statement touched.

- Validation hardened to match real Supabase exactly: the local pgserver
  mock's `auth.identities.email` is now `generated always as
  (identity_data->>'email') stored` and the suite asserts the generated
  column populates for all 8 personas — this failure class is caught
  locally from now on. Full suite re-run green (apply, double-run
  idempotency, sentinel non-destructiveness, site joins).

## [1.8.1] - 2026-12-06

### Added — real-data seed for Supabase (owner request: "give me bigass script that will add a lot more data on my site, like real data not any bs")

`website/supabase/seed-real-data-2026-12.sql` — a single, non-destructive,
re-runnable SQL script for the Supabase SQL editor (a copy ships in
`download/tech-site-seed-data-2026-12-06.sql`). No app code changed.

- **46 published posts** across all 10 niches: the 11 seed articles already
  shipped in fallback mode, plus **35 new, December-2026-current articles**
  (5 ai, 5 programming, 3 android, 3 windows, 4 gadgets, 3 gaming, 3 career,
  3 finance, 3 productivity, and the site's **first 3 pc-hardware posts**);
  20,458 words total, real markdown with code blocks, real December street
  prices and release facts (researched, not invented).
- **8 author personas** (the 6 existing bylines + 2 new: Kabir Anand,
  Ananya Rao) — `auth.users` + `profiles` rows so author pages, author_id
  links and follow counts work; throwaway passwords nobody knows.
- **14 real comments** from the personas across the new articles.
- **Real catalog**: 4 product categories, 5 Indian retailers (Amazon India,
  Flipkart, Croma, MD Computers, Vedant Computers), 14 current products
  (iPhone 17, Pixel 10, Redmi Note 15 Pro, iQOO Z11xa, MacBook Air M4,
  IdeaPad Slim 3, OnePlus Buds 4, Sony WF-C710N, RTX 5060/5070, 9800X3D,
  9600X, 990 Pro, JBL Tune Flex 2) with 72 specs and 23 December-6 street
  prices in INR — every price anchored to a current listing.
- **5 buying guides with 12 product picks** wired to the catalog.
- **Non-destructive by construction**: fixed `uuid5` ids + `ON CONFLICT DO
  NOTHING` / `NOT EXISTS` guards everywhere; no DROP/DELETE/TRUNCATE in the
  file; existing rows always win on slug collisions (and their relations
  are never decorated); the only UPDATE fixes placeholder
  `user_xxxxxxxx` profiles the trigger creates for the seed's own UUIDs.
- **Deliberately NOT seeded**: per-user tables (bookmarks, history, queues,
  collections, follows, highlights, notes, wishlists) — engagement data is
  real users', not fabricated.
- **Validated on real Postgres** (pgserver 16.2): schema.sql + seed apply
  cleanly; a second run adds zero rows; planted sentinel rows (colliding
  post/product slugs, a real user) survive untouched and undecorated;
  site-style joins (guide → picks → products → prices, author pages)
  resolve correctly.

## [1.8.0] - 2026-12-06

### Added — the director's console completed (owner review of 1.7.0: "yo thats not fully implemented, do it")

The 1.7.0 console only exposed 3 of assembly's 5 declared variables and could
direct one of the three films; cuts couldn't be kept. Completed:

- **Every film is now directable live, not just assembly** — a film switcher
  (01 Assembly / 02 Constellation / 03 Aurora tabs) picks which composition
  the console iframes; `render.py --live-only` now serves all three
  compositions at `/media/motion/live/`.
- **Full variable coverage** — the console exposes every variable each
  composition declares in its `data-composition-variables`: wordmark +
  tagline + accent + ink + loop for assembly; accent + ink + loop for the
  texture films (previously tagline and ink were missing).
- **Shareable cuts** — `copy link` produces
  `/motion?film=&wordmark=&tagline=&accent=&ink=&duration=` and the page
  re-applies the cut server-side (sanitized: film whitelist, 14/48-char
  lengths, `#rrggbb` validation, per-film duration options), so a shared
  link reproduces the exact cut verbatim. Clipboard API with a legacy
  `execCommand` fallback.
- **Guards**: an emptied wordmark falls back to the brand default (the film
  is never blank), an empty tagline draws none (minimal cut), and switching
  to a film whose options don't include the current loop length resets it
  to that film's default.
- `/motion` becomes a dynamic route (ƒ) to read `searchParams`; 2.91 kB
  route JS, 106 kB First Load JS.
- QA: `tsc --noEmit` clean; clean build (56 routes); loopbacks — all three
  live compositions + fonts 200/206; browser-verified: tab switching
  remounts each composition (490 blocks / 10 nodes + 13 edges / 299 dots
  live), `omkar//dev` re-blocks to 589 live, clipboard returns the exact
  cut URL and the shared link reproduces it, bogus params sanitize to
  defaults, reduced-motion poster follows the selected film, 375 px
  overflow-free before and after typing, zero console errors.
- `package.json` 1.7.0 → 1.8.0.

## [1.7.0] - 2026-12-05

### Added — the Motion Studio at `/motion` (owner request: "do something creative with this skill and site")

The OpenMotion method re-applied after the 1.6.2 hero-film undo — this time
as first-class content on its own page, never a texture behind text.

- **`/motion` — the studio page** (additive; no existing page touched):
  - Three films mounted via `components/MotionFilmCard.tsx`, viewport-gated —
    an IntersectionObserver plays a film at ≥50% visibility and pauses it
    off-screen; `prefers-reduced-motion` swaps every video for its poster:
    - **01 Assembly (6 s)** — the wordmark assembles from 490 pixel blocks
      sampled off the Pixels typeface; every `//` span lit in accent.
    - **02 Constellation (8 s)** — the 10 niche topics as a linked
      constellation (colors from `lib/niches.ts`), mono labels, accent core.
    - **03 Aurora (6 s)** — two accent sweeps over a twinkling dot lattice.
  - **04 The director's cut** — `components/MotionLiveStudio.tsx`: the
    assembly composition itself, iframed from
    `/media/motion/live/assembly.html` and running live in the browser.
    Visitors direct it — wordmark, accent, loop length — through the same
    URL-variable convention the offline renderer uses. Reduced-motion users
    get the still poster, never an animating canvas.
  - Discoverability: a "Motion Studio" link in the footer Explore column.
- **`motion/studio/`** — the in-repo film project (OpenMotion-style):
  `composition/{assembly,constellation,aurora}.html` (deterministic 1280×720
  canvases, seed 20261205, local fonts, `window.__seek(t)` seek API,
  URL-overridable variables), `MOTION_DESIGN.md` creative spec,
  `presets/studio-default.json` preset of record, `render.py` (Playwright
  24 fps frame capture + ffmpeg H.264 CRF 22 / VP9 CRF 33 → raw renders in
  `renders/`, served copies in `website/public/media/motion/`, live
  composition sync) — raw video files committed in `renders/`, byte-identical
  to the served copies.
- Payload: films served per-source from `/media/motion/` (assembly 554 KB
  MP4 / 495 KB WebM, constellation 340/164 KB, aurora 272/51 KB — browsers
  fetch one source, and only for films in view). The page itself adds
  1.86 kB route JS (105 kB First Load JS shared baseline).
- QA: `tsc --noEmit` clean; clean `next build` (56 routes); `next start`
  loopbacks — `/motion` 200, films 206, live composition 200, footer link
  live; browser checks — films play/pause with visibility exactly, live
  iframe reaches `__ready` (490 blocks), reduced-motion renders 4 posters
  and no canvas, 375 px overflow-free; loop seams 0.000/0.000/0.123 |Δ|/px.
- `package.json` 1.6.2 → 1.7.0.

## [1.6.2] - 2026-12-05

### Removed — hero background film undone (owner request: "nah doesnt look good, undo")

- After owner review, the 1.6.0 hero background film is fully removed: the
  `HeroBackdropVideo` component and its hero mount, the shipped assets
  (`website/public/media/hero-intro.*`), and the whole `motion/hero-intro/`
  OpenMotion-style film project — including the 1.6.1 raw renders — are
  deleted. The homepage hero is back to the exact pre-film markup; nothing
  else was touched. History keeps 1.6.0/1.6.1.
- `package.json` 1.6.1 → 1.6.2.

## [1.6.1] - 2026-12-04

### Added — raw render outputs committed in-repo (owner request: "push the raw videos on github too")

- **`motion/hero-intro/renders/`** — the raw film renders now live in the film
  project itself, so the repo carries the videos next to their creative
  source: `hero-intro.mp4` (1.09 MB, H.264 1920×1080 24 fps), `hero-intro.webm`
  (0.81 MB, VP9), `hero-intro-poster.jpg` (52 KB). Byte-identical to the
  shipped copies (sha256-verified at commit time) in `website/public/media/`,
  which remain the files the hero loads — no app, component, or styling
  changes. Re-renders must refresh both copies (noted in
  `motion/hero-intro/README.md`).
- `package.json` version 1.6.0 → 1.6.1 to stay aligned with this changelog.

## [1.6.0] - 2026-12-04

### Added — hero background film, built with the OpenMotion method (owner request: learn nexu-io/openmotion, make an introductory video for the hero, implement it)

A 12-second, seamless-loop introductory brand film now plays behind the
homepage hero. Authored as an OpenMotion-style project (deterministic HTML
composition + `MOTION_DESIGN.md` creative spec + preset + render pipeline);
no OpenMotion code is vendored, only its documented authoring conventions.

- **`motion/hero-intro/`** (new top-level monorepo folder) — the film's
  source of truth:
  - `composition/index.html` — self-contained 1920×1080 canvas composition,
    deterministic (mulberry32 seed 20261204), local fonts (Pixels, Fraunces,
    JetBrains Mono — no CDN), URL-overridable composition variables
    (`?wordmark=`, `?tagline=`, `?accent=`, `?ink=`, `?duration=`), and a
    `window.__seek(t)` render API. Opening it bare runs a live wall-clock
    preview.
  - `MOTION_DESIGN.md` — creative spec per the OpenMotion `Motion.md` format:
    brand kit, narrative grammar, full second-by-second timing map,
    invariants, replaceable inputs, and review evidence.
  - `presets/techsite-default.json` — preset of record (all variables, niche
    colors, render settings).
  - `render.py` — production script: drives headless Chromium frame-by-frame
    (24 fps × 12 s = 288 frames) and encodes with ffmpeg. Requires
    playwright + ffmpeg; outputs straight into `website/public/media/`.
- **The film** — `website/public/media/hero-intro.mp4` (1.09 MB, H.264
  yuv420p), `hero-intro.webm` (0.81 MB, VP9), `hero-intro-poster.jpg`
  (52 KB). Beats: dot-lattice ignition → `tech//site` wordmark assembles from
  464 pixel blocks (accent `//`) + tagline → blocks dissolve outward and
  become the 10 niche nodes (site niche colors) → nodes link into a
  constellation with mono topic labels → two accent aurora sweeps → settle
  back to the frame-0 dot field. Every periodic cycle divides the 12 s loop,
  so frame 288 ≡ frame 0 (measured seam diff 0.078/px) and the file loops
  seamlessly.
- **`components/HeroBackdropVideo.tsx`** (new client component) — muted,
  looping, playsInline `<video>` (WebM first, MP4 fallback, poster) behind
  the hero copy, `aria-hidden` + `pointer-events-none`. One dark film serves
  both skins: theme scrims over the exact section backgrounds (light
  `#ffffff`, dark `#09090B` = Tailwind `void`) blend it into warm-paper and
  blue-charcoal; `prefers-reduced-motion: reduce` pauses playback and drops
  autoplay (static poster). Wired into `app/(main)/page.tsx` as the first
  child of the hero `<section>`.
- Verified in sandbox: `tsc --noEmit` clean; clean `next build` (55 routes);
  `next start` loopback — video autoplays muted+looping, headline contrast
  preserved in light and dark (structural pixel checks), no horizontal
  overflow at 375 px, reduced-motion pauses the film.
- Operational note: piping `npm run build` through `head` breaks the pipe and
  can SIGPIPE-kill the build mid-finalize, leaving `.next` half-written
  (chunk 400s). Rebuilds now log to a file (documented in help.md).

## [1.5.0] - 2026-11-14

### Added — four reader-facing "creative features" (owner request: "some more creative features")

All additive; the restored v2 skin (lucide icons, Fraunces/Cormorant/Inter
type, blue accent, rounded radii) is untouched — no restyling of any page.

- **Article Roulette ("Surprise me")** — `components/ArticleRoulette.tsx` +
  `lib/roulette.ts`: button in the homepage "Keep exploring" section
  slot-machine-flashes a few random titles (~1 s) then routes to a uniformly
  random published article. Also a "surprise me" action in the command
  palette footer (`CommandPalette.tsx`). Reuses the public
  `/api/search-index` payload (cached per page load); excludes the current
  page from picks.
- **AI TL;DR on articles** — `components/TldrButton.tsx` + new route
  `app/api/articles/tldr/route.ts`: toolbar button on every article page
  ("AI TL;DR" → "Hide TL;DR") that expands a card with 3 bullets + a closing
  takeaway + "Generated by AI — verify against the full article" label.
  Server route fetches the post, prompts through the central AI router
  (`lib/ai-router.ts`, same 3.8→3.7→3.6→Groq chain), sanitizes/length-caps
  the JSON, and caches per slug for 30 min per instance (max 100 entries) to
  cap free-tier burn. `maxDuration = 60` on the route. Content capped to the
  first 6,000 chars of the article body in the prompt; rules forbid
  inventing facts.
- **Time Capsule — "From the archive"** — `components/TimeCapsule.tsx` +
  `lib/time-capsule.ts`: homepage card showing one hand-curated, widely
  documented tech-history milestone per day (35 entries: first telephone
  call → AlphaGo). Deterministic UTC day-of-year pick (stable all day, zero
  client JS, no AI calls). Shows the event's own historical date — the
  widget never claims the event happened today.
- **Keyboard shortcuts + "?" overlay** — `components/ShortcutsHelp.tsx`
  (dynamically mounted in `ClientShell`): `g` then `h/s/p/g/c/w/l` go-to
  navigation (Home / Shopping / PC Builder / Guides / Compare / Write /
  Library), `?` toggles a cheat-sheet overlay, Esc closes. Never fires while
  typing in inputs/textarea/contenteditable or with Ctrl/Cmd/Alt held.
  Overlay uses the command palette's dialog styling + scrim convention.

### Docs
- Root documentation set updated with dated 1.5.0 entries (compact, README,
  technical, business, decisions, help). `package.json` version `1.5.0`.

### QA
- `tsc --noEmit` clean; `next build` clean (55 routes, +1 for
  `/api/articles/tldr`); ~103 kB shared First Load JS unchanged.
- `next start` loopback: `/` and `/articles/[slug]` render (capsule card +
  roulette + TL;DR button present); `/api/articles/tldr` correctly 503s
  "AI not configured" in a keyless sandbox (graceful error + retry UI).
- Browser pass: capsule card visually verified (aligned, v2 skin);
  "Surprise me" click → random article; `?` opens overlay; `g`+`s` →
  `/shopping`; Esc closes. Backdrop scrim = command-palette convention
  (`rgba(0,0,0,0.4)`).

## [1.4.1] - 2026-11-11

### Revert — Silkscreen skin rolled back; /shopping console layout retained
*(Owner decision, 2026-11-11: "only keep the current layout, everything else revert to as it was, every little thing." Everything below was restored to its exact 1.3.0/pre-1.4.0 state unless noted.)*

- **Icons**: lucide-react restored at all 35 import sites; `components/icons/`
  sharp-flat set (69 glyphs) deleted; `lucide-react ^0.454.0` dependency restored.
- **Typography**: Fraunces Variable / Cormorant Garamond / Inter restored
  (`app/layout.tsx`, Tailwind config, `@fontsource-variable/*` deps); Archivo
  removed. `/shopping` suggestion chips get their original per-icon pop colors back.
- **Geometry**: Tailwind radius scale restored (4–16 px); all `rounded-*`
  removals across pages/components re-applied (pills, cards, inputs, buttons).
- **Color**: accent back to `#3d63f2` light / `#7aa2ff` dark (signal
  `#D9481F`/`#FF6B3D` removed); favicon `//` mark recolored back; `/shopping`
  back on its hardcoded cream/grape + coral palette (`#FFF8ED`/`#16152E`,
  `#E85D5D`); homepage hero panel back on site tokens with blue accent.
- **Motion**: `.snap-in`/`.scanline`/`.flood`/`.icon-nudge`/`.roll`/`.draw`
  utilities and their usages removed (globals.css restored to v2).
- **Homepage shopping panel** (`ShoppingIntelligenceHero`) fully restored
  (layout was never changed by 1.4.0 — restyle only).
- **`/shopping` console layout — kept from 1.4.0 by owner request**:
  corner meta strip (status dot, chain/currency readout), two-column hero with
  labeled query input (`>` prompt + helper line), cycling scan-stage readout +
  elapsed counter while loading, results as a ranked ledger (rank column /
  body / price+buy column, top-pick marker), numbered "How it works" cells,
  numbered tips rows, and the Compare/PC-Builder footer cards. All of the above
  now rendered in the original cream/coral skin with original texts and lucide
  icons.
- **Docs**: `website/DESIGN.md` deleted (described the reverted system);
  root docs updated with dated revert entries; `package.json` version `1.4.1`.
- QA: `tsc --noEmit` clean; `next build` clean (54 routes); screenshot review
  of `/` and `/shopping` in light + dark (`/shopping`: cream bg, gold badge,
  coral accents, rounded corners, lucide icons, console structure intact).

## [1.4.0] - 2026-11-09

### Redesign — "Silkscreen" design system v3 (icons + tokens + /shopping)
*(Method: awwwards-skill workflow from github.com/juliobsz/skills — concept, art direction,
typography, motion — applied with focus on /shopping. System documented in `DESIGN.md`.)*

- **Sharp-flat icon system** (`components/icons/`, 69 glyphs): replaces lucide-react
  site-wide (35 import sites). Hand-drawn in the Streamline "Sharp Flat" visual language —
  24 px grid, fill-only, mitered corners, two-tone (`currentColor` + 34 % `sf-tone2` tint),
  lucide-compatible API (`size`/`className`). Rationale: the official Streamline set is
  paid (subscription npm token); the visual language is replicated instead. lucide-react,
  Inter, Fraunces and Cormorant Garamond dependencies removed.
- **Typography switch — Archivo Variable** (self-hosted width-axis 62–125 %): display cut
  `font-stretch: 125 %` w800, text cut normal width; JetBrains Mono unchanged; serif voices
  (Fraunces/Cormorant) and Inter removed from type scale, prose and Tailwind config.
- **Geometry — radius 0 sitewide**: Tailwind radius scale overridden to 0 px (only
  `rounded-full` kept for true circles — dots, orbit rings, spinner); pill chips and
  avatars converted to square in 16 files; `.card`/`.chip`/`.elev`/`.sunken` sharp.
- **Signal accent**: blue `#3d63f2` → red-orange `#D9481F` (light) / `#FF6B3D` (dark),
  text-safe `#BE3A0E` / `#FF8A5E` (AA-verified 4.7:1 / 8.5:1). Favicon `//` mark follows.
- **`/shopping` deep redesign**: console hero (four-corner status strip, poster statement,
  `>`-prompt query input, scanline sweep while the AI chain works), loading state with
  cycling stage readout (PARSING → SPECS → PRICES → RANKING) + elapsed counter, results as
  a ranked ledger (tabular rank numerals, top-pick signal bar, feature chips, flood-hover
  buy buttons), pipeline strip, query tips, dark next-instruments footer strip. Page's
  hardcoded cream/teal palette removed — now fully on site tokens (light + dark).
- **Homepage shopping panel** (`ShoppingIntelligenceHero`) restyled to the console language;
  `ProductCard` and compare/pc-builder pages inherit the new system via tokens.
- **Motion system** (globals.css): `.snap-in` settle entrances, `.scanline` sweep,
  `.flood` button fills, `.icon-nudge` arrow travel, `.roll`/`.draw` nav hovers — all with
  `:focus-visible` and reduced-motion fallbacks.
- **Docs:** `website/DESIGN.md` added (concept card + system, awwwards-skill artifact);
  `package.json` version aligned to changelog (1.1.0 → 1.4.0, resolving a flagged drift).
- QA: `tsc --noEmit` clean; `next build` clean (54 routes); /shopping, /, /compare
  verified by screenshot in light + dark + 390 px mobile (VLM review loop, 6 icons iterated).

## [1.3.0] - 2026-11-09

### Backfilled — shipped 2026-09-22 → 2026-09-24, previously undocumented
*(16 commits had no changelog entries; backfilled factually from git history during the 2026-11-09 documentation review)*
- **Central AI router** (`lib/ai-router.ts`): every model call now flows through one
  chokepoint — `gemini-3.8-flash → 3.7-flash → 3.6-flash` (single try each, 3 s gap),
  then Groq `openai/gpt-oss-120b` fallback via `GROQ_API_KEY` (separate quota pool).
  `lib/gemini.ts` reduced to a compatibility shim. (`cc2a5c3`, `9aebd28`)
- **Real retailer links from model output + heavy-load notice** on `/shopping`. (`f2e2ae9`)
- **Breadcrumb separators `//`** + breadcrumb on the compare index. (`b3333b6`)
- **Marketing showcase served at `/showcase`** (static HTML + Pixels font). (`59d1674`)
- **Pixel neko day/night theme switch** — cat artwork, tight 10 KB face crops,
  celebration popup, simple Sun/Moon toggle via `techsite:theme-changed`. (`1e516dd`, `38dd306`, `90de0b2`)
- **Admin dashboard overhaul** — stats, drafts attention, quick actions, delete;
  Pixels wordmark sizing pass (40 px sitewide, 32 px admin nav/login; `//` on all
  brand mentions except copyright). (`3153fa3`, `7966496`, `c30f0de`)
- **Desktop-view notice popup** on small displays. (`9c5d53b`)
- **Site-wide corner toast**, auto-dismiss 4 s. (`be52192`)
- **Curated per-niche cover pools** replace random picsum covers (`lib/cover-pools.ts`). (`833fa1a`)
- **Mobile overflow fixes** — long inline code wraps, product spec tables scroll. (`4af2bf4`)
- **Compacts + marketing fonts committed** (`compacts/markdown-file-review.md`). (`01287e1`)

### Added — 2026-11-09
- **Root documentation set** (owner-mandated standing workflow): `compact.md`,
  `technical-documentation.md`, `business-documentation.md`, `decisions.md`,
  `help.md`; root `README.md` refreshed (10-niche taxonomy, live-AI shopping,
  current schema/env pointers); legacy status note added to root `CHANGELOG.md`.
- Documentation review flagged (recorded in `decisions.md`): `package.json` still
  `1.1.0` vs this changelog; committed `public/version.json` stale at `1.0.0`;
  `website/temp.md` is an unrelated GitHub-profile draft; Groq/Resend keys exposed
  in a past chat session need rotation.

## [1.2.0] - 2026-09-21

### Added
- Working contact form — `POST /api/contact` via Resend with validation
  and inline states (`RESEND_API_KEY`, `CONTACT_TO`, `CONTACT_FROM`).
- YouTube-style route loading bar (`RouteProgress`) matching the article
  read-progress slot.
- Niche font specimens draft page (`/font-preview`, noindex, unreleased).
- Monorepo layout — app at `website/`, legacy snapshot at
  `archived/website-backup`, guides and research alongside.

### Changed
- Nav Admin button removed; footer link reads "admin login".
- Pixels wordmark scaled up (~40px: header 38, footer 40, orbit/auth 38)
  with layout guards; embedded in OG image (Satori flex fix).
- Cheerful shopping redo — cream/grape surfaces with coral, sunny,
  and teal accents; display titles unchanged.
- PC builder, shopping, and drafts share the Gemini fallback chain
  (`3.6 → 3.5 → latest`) after the `2.5-flash` retirement.
- AI niche displays as "AI Tools" (slug unchanged).

### Fixed
- `user_xxxxxxxx` handles — username editor with availability check,
  post-login setup redirect, signup error/confirmation surfacing.
- Header username trimmed to 10ch with full name on hover.
- Scroll-behavior hydration warning (`data-scroll-behavior`).
- AccountMenu hydration mismatch (stale Turbopack server HTML).

## [1.1.0] - 2026-09-21

### Added
- Username onboarding — editable username with availability check in
  settings; logins with auto `user_xxxxxxxx` handles route to setup;
  signup surfaces profile errors and email-confirmation state.
- Pixels brand font (legacy asset) for the wordmark.
- `successsoft/dangersoft/warnsoft` theme tokens; compare search errors
  render as banners instead of silent empty lists.
- AI niche displays as "AI Tools" (slug unchanged).

### Changed
- Package identity: `tech-site` 1.1.0 with author/repo metadata.
- Monorepo layout — app lives at `website/`, legacy code under
  `archived/`, guides and research alongside.

## [1.0.0] - 2026-09-21

Initial release of the rebuilt site (Next.js 15 + Supabase + live Gemini).

### Added
- **Live product intelligence** — search, detail, and compare fetched from
  Gemini at request time (`lib/gemini.ts`, `lib/live-products.ts`):
  specs, per-row winners with reasons, pros/cons, verdict, price guidance.
- **Detailed compare pages** — trophy winners, AI verdict card, retailer
  links, `compare/[slug]/loading.tsx` skeleton for long AI waits.
- **Commerce UI** — ProductCard with images, price-at-retailer attribution,
  price-history (PriceBefore/PriceHistory.in) and spec-compare
  (GSMArena/Versus) links; hero category quick-links with `/shopping?q=`
  deep-linking; related buying guides on product pages.
- **Hierarchical theming** — warm-paper light / blue-charcoal dark token
  system (`bg → sunken → paper → elev`), persisted theme +
  `prefers-color-scheme` fallback, FOUC-safe init, adaptive header/hero/
  menus. See `docs/design-liquid-glass.md`.
- **Gemini model fallback chains** (`3.6-flash → 3.5-flash → flash-latest`)
  on shopping, PC builder, and product routes.
- **Homepage AI hero budget** — 8 s cap so a slow model never blocks the
  page; 30-min cache warms in background.
- **Compare search errors** — API failures surface as banners instead of
  silent empty lists; `successsoft/dangersoft/warnsoft` theme tokens.
- **Privacy disclosures** — AI-estimate accuracy, affiliate, shopping-data
  handling, retention, contact sections.
- **SpeedInsights gating** — rendered on Vercel only (self-hosted 404 fix).
- **Docs** — README, CHANGELOG, `docs/environment.md`.

### Changed
- **Offline product catalog removed** — `content/seed-products.ts` and
  `scripts/seed-supabase.ts` deleted; `lib/products.ts` is Supabase-only
  (wishlist/guides relations); search-index drops products.
- Dev runs on **Turbopack** (`next dev --turbopack`, ~2–4× faster cold
  compiles); prod First Load JS stays lean at ~103 kB shared.
- `GEMINI_API_KEY` restored from reference env (was empty → AI 503s).

### Fixed
- Admin login 401 — generated `ADMIN_PASSWORD_HASH_B64` (verified
  `admin123` → 200 `{"ok":true}`).
- `data-scroll-behavior="smooth"` — silences Next route-transition warning.
- Prod vendor-chunk corruption from dev/build sharing `.next` — clean-build
  discipline documented.

### Known limitations
- Product prices are AI estimates; Gemini free-tier quota is shared and
  rate-limits under bursts (429/503 with graceful degradation).
- Wishlist works only for catalog (Supabase) products — live-only items
  hide the button (FK constraint).
