# tech//site hero intro — MOTION_DESIGN.md

Version: 1.0.0 (2026-12-04)
Author: tech//site — built with the OpenMotion method (github.com/nexu-io/openmotion):
videos are authored as deterministic HTML compositions, documented with a
creative spec, and rendered headlessly frame-by-frame to MP4/WebM.
Source: `composition/index.html` (this folder) · Renderer: `render.py`.

## Identity & provenance

- Product: **tech//site** — hybrid multi-niche technology publication + live AI
  shopping intelligence (github.com/jhonny-silverhand/tech-site).
- Placement: autoplaying background film behind the homepage hero
  (`website/app/(main)/page.tsx` → `components/HeroBackdropVideo.tsx`), behind
  theme scrims in both light and dark skins.
- Method learned from OpenMotion (nexu-io/openmotion, Apache-2.0):
  deterministic seekable composition, MOTION_DESIGN.md as the creative contract,
  presets as the replacement record, headless browser render, review evidence.
  No OpenMotion code is included; only the documented authoring conventions.

## Brand Kit

- Wordmark: `tech//site` in **Pixels** (blocky display face, `assets/fonts/Pixels.ttf`),
  with the `//` always in accent. Ghosted ~40–50% by the hero scrims.
- Tagline (video beat only): `in-depth guides · live ai shopping · honest prices`.
- Palette (dark-based film so both site skins can scrim it):
  base wash `#0b0e17 → #10151f → #0b0e17`, ink `#f1f2f6`, accent `#7aa2ff`
  (dark-skin accent; light skin scrims it toward its own `#3d63f2`).
- Node colors = the 10 site niches (`website/lib/niches.ts`):
  ai `#4F7DFF`, code `#10B981`, android `#84CC16`, windows `#06B6D4`,
  gadgets `#F59E0B`, gaming `#EF4444`, career `#8B5CF6`, finance `#14B8A6`,
  productivity `#EC4899`, hardware `#FF6B35`.
- Type: Pixels (wordmark), Fraunces (tagline), JetBrains Mono (topic labels).

## Narrative grammar

Audience: a first-time visitor landing on `/`. One breath, four beats:

1. **Field ignition** — the quiet paper-dark field appears as a fine dot lattice.
2. **Wordmark assemble** — pixel blocks fly in from a ring and lock into
   `tech//site` + a one-line tagline: the brand states itself.
3. **Dissolve into the constellation** — the wordmark IS the site: its blocks
   scatter outward and become the 10 glowing topic nodes, which link up.
4. **Aurora + settle** — two accent sweeps travel the graph (life, not a
   screensaver), then everything relaxes back to the dot field for the loop.

The film is a background: all beats stay low-contrast by design.

## Visual hierarchy

- Focal point: the wordmark hold (t≈2.4–3.3 s), dead center, max width ~1080 px.
- Depth: dot lattice (far) → motes → edges → nodes (near); vignette closes the frame.
- Negative space: the center is kept clean around the wordmark; nodes form an
  elliptical ring (x ±510, y ±300) so the site's own headline (left) and
  KnowledgeOrbit (right) keep their contrast when the film plays behind them.

## Timing & motion (12.000 s loop @ 24 fps, 288 frames, 1920×1080)

| Beat | Window (s) | Motion |
| --- | --- | --- |
| Dot grid in | 0.10 – 1.30 | radial reveal, per-dot twinkle (6 s period) |
| Wordmark assemble | 0.85 – 2.35 | blocks fly from ring, `easeOutQuint`, stagger ≤ 0.55 s |
| Tagline in | 1.75 – 2.35 | Fraunces 40 px, α 0.5 |
| Wordmark hold | 2.35 – 3.30 | brand glow breathes (12 s period) |
| Dissolve to nodes | 3.30 – 4.35 | `easeInOutCubic`, blocks fly to angular-nearest node, color lerp |
| Nodes + pop rings | 4.05 – 5.20 | staggered 0.07 s, ring expands 74 px |
| Edges draw | 4.35 – 6.90 | 13 edges, stagger 0.10 s, partial-line growth |
| Topic labels | 4.75 – in, 9.90 – 11.00 out | mono 23 px, α 0.55 |
| Aurora sweeps | 5.0 – 7.3, 8.0 – 10.3 | band + local brightness gain, σ 430 px |
| Settle | 9.90 – 11.95 | labels, edges, nodes, grid fade to frame-0 state |

All periodic motion uses whole cycles per 12 s loop; every envelope is a
one-shot ramp inside [0, T). Frame 288 ≡ frame 0 — measured seam diff 0.078/px.

## Materials & sound

- Fonts: Pixels.ttf, fraunces.woff2, jetbrains-mono.woff2 (copied from the
  site's `public/fonts` + `@fontsource-variable` packages — no CDN).
- Silent by design (background film). Sound would fight the reading page.
- Seed: 20261204 (mulberry32) — every layout decision is reproducible.

## Invariants (must survive any content change)

1. Wordmark always ends centered, `//` always accent-colored.
2. 10 nodes, one per niche, node color = niche color, label = niche slug.
3. The dissolve: wordmark blocks become the nodes (brand → network metaphor).
4. Loop duration divisible by every periodic cycle; last frame ≡ first frame.
5. The film stays low-contrast (max local luminance beats are dimmer than the
   site's own UI ink) so hero copy keeps WCAG contrast under the scrims.

## Replaceable inputs

- `?wordmark=` — any ≤14-char string (sampling handles the `//` accent span).
- `?tagline=` — ≤64 chars under the wordmark.
- `?accent=` / `?ink=` — hex colors (slashes, glow, aurora, dots).
- `?duration=` — 6–20 s in 0.5 steps (periodic cycles quantize to the loop).
- Niche labels/colors: edit the `NICHES` array at the top of the composition.
- Preset of record: `presets/techsite-default.json`.

## Review evidence (2026-12-04 render)

- `render.py` output: `hero-intro.mp4` (1.09 MB, H.264 yuv420p, 24 fps),
  `hero-intro.webm` (0.81 MB, VP9), `hero-intro-poster.jpg` (52 KB, t=6.15 s).
- Structural frame checks (scripts/verify_probes.py, sandbox session):
  wordmark beat bbox (404,516,1484,724) matches the MP4-extracted frame
  (404,516,1484,724); constellation beat colored-pixel ratio peaks at 0.0067;
  t=0.125 s frame fully pre-reveal; loop seam mean |Δ|/px = 0.078 (target < 2).
- Remaining known gap: no human viewing pass of the MP4 was possible in the
  render sandbox (model without image input); verification is structural.
