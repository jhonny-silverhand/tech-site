# MOTION_DESIGN — tech//site motion studio

Creative spec for the three `/motion` studio films, in the OpenMotion
`Motion.md` format: brand kit, per-film narrative + timing map, invariants,
replaceable inputs, review evidence. The films live at
`website/public/media/motion/` and are mounted by `app/(main)/motion/page.tsx`.

## Brand kit

| Element | Value |
| --- | --- |
| Field | vertical wash `#0b0e17 → #10151f → #0b0e17`, static vignette `rgba(8 10 16 / 0.55)` at the edges |
| Ink | `#f1f2f6` (blocks, lattice dots, labels) |
| Accent | `#7aa2ff` (the `//` spans, core, aurora bands, glow) |
| Niche palette | 10 colors lifted from `website/lib/niches.ts` (ai `#4F7DFF` … hardware `#FF6B35`) |
| Type | Pixels (wordmark blocks, sampled — never typeset), Fraunces 300 (tagline), JetBrains Mono (node labels) |
| Canvas | 1280×720, 24 fps, seed `20261205` (mulberry32) |

## Films

### 01 · Assembly — 6 s loop
The wordmark assembles from pixel blocks sampled off the Pixels typeface
itself; any `//` span renders in accent. Narrative: dot lattice fades in →
blocks fly in from a ring, staggered left-to-right → tagline settles beneath →
hold with a twinkle → blocks scatter back out to a ring → lattice fades out.

| Beat | Window (s) |
| --- | --- |
| lattice in / out | [0.05, 0.75] / [T−0.90, T−0.10] |
| blocks assemble | 0.55 + block delay (rng·0.50 + x-fraction·0.22), dur 0.80 |
| tagline in / out | [1.45, 2.05] / [T−1.50, T−0.80] |
| blocks dissolve | T−1.50 + block outDelay (rng·0.32), dur 0.90 |

### 02 · Constellation — 8 s loop
The ten publication topics as a constellation. Narrative: accent core ignites
at the center → niche nodes pop in staggered with rings → edges draw to the
two nearest neighbors → mono labels settle in → drift + pulse → everything
dissolves back to the field.

| Beat | Window (s) |
| --- | --- |
| core in / out | [0.05, 0.55] / [T−1.10, T−0.15] |
| nodes pop | 0.15 + i·0.11, dur 0.50 (rings +0.25, dur 0.70) |
| edges draw | 1.10 + i·0.09, dur 0.65 |
| labels in / out | [1.90, 2.90] / [T−1.50, T−0.70] |
| edges out / nodes out | [T−1.40, T−0.50] / [T−1.10, T−0.15] |

### 03 · Aurora — 6 s loop
The texture loop: two accent sweeps cross a twinkling dot lattice while motes
drift. No text, no beats to read — a quiet field that loops forever.

| Beat | Window (s) |
| --- | --- |
| sweep 1 / sweep 2 | [0.45, 2.75] / [3.05, 5.35] (eioCubic travel, screen-blend band) |
| lattice + motes | always on; twinkle T/2-cycle; mote paths T-cycle |

## Invariants

1. **Seamless loops by construction.** Every periodic effect uses a whole
   number of cycles per loop (`T/2` twinkles/pulses, `T` drift/glow/breath);
   every envelope starts after 0 and ends before `T`. Frame N ≡ frame 0.
   Never introduce a fixed-period cycle that does not divide `T`.
2. **Determinism.** All randomness comes from mulberry32 seed `20261205`,
   drawn in a fixed order. No `Date`, no `performance.now()` inside `draw`.
3. **Self-contained.** Local fonts only (`assets/fonts/`), no CDN, no
   network, no DOM text (the wordmark is sampled offscreen, never typeset).
4. **Seekability.** Render mode (`?render=1`) exposes `window.__ready` and
   `window.__seek(t)`; opening the file bare runs the live wall-clock preview.
   The renderer only ever drives `__seek`.
5. **Wordmark safety.** The font size adapts to the wordmark length so any
   `?wordmark=` up to 14 chars fits the frame; every `//` run stays accent.
6. **Dark field only.** The films are dark-blue artifacts by design; theme
   adaptation is the mount's job, never the composition's.

## Replaceable inputs

Declared on each composition's `data-composition-variables` attribute and
overridable by URL query: `?wordmark= ?tagline= ?accent= ?ink= ?duration=`
(assembly), `?accent= ?ink= ?duration=` (constellation, aurora). The
`/motion` director's console drives the same URL variables — the remix
surface and the render surface are one system.

## Live console (1.8.0, 2026-12-06)

All three compositions are served live at
`website/public/media/motion/live/` (`render.py --live-only` re-syncs them),
and `components/MotionLiveStudio.tsx` exposes **every** declared variable per
film — wordmark + tagline + accent + ink + loop for assembly; accent + ink +
loop for the texture films — plus:

- a film switcher (01/02/03 tabs; one iframe at a time);
- guards: an empty wordmark falls back to the default (the film is never
  blank), an empty tagline simply draws none, an invalid duration for the
  newly selected film resets to that film's default;
- shareable cuts: the page reads `?film=&wordmark=&tagline=&accent=&ink=
  &duration=` (sanitized server-side in `page.tsx`) and "copy link" produces
  exactly that URL — a shared link reproduces the cut verbatim.

## Review evidence (2026-12-05)

- Structural probe (headless Chromium): all three compositions reach
  `__ready`; `__meta` reports assembly 490 blocks / 220 lattice dots,
  constellation 10 nodes / 13 edges, aurora 299 dots / 42 motes.
- Loop-seam diff, frame N−1 vs frame 0: assembly **0.000** |Δ|/px,
  constellation **0.000** (after the core in-ramp fix), aurora **0.123**
  (one continuous twinkle frame-step — by construction).
- Remix check: `?wordmark=omkar//dev&accent=%23ff6b3d&duration=4` re-blocks to
  589 blocks with the `//` span in the custom accent.
- Encoded films verified with ffprobe: h264/vp9, 1280×720, 24 fps, exact
  6.000/8.000/6.000 s durations.

## Review evidence — live console (2026-12-06, 1.8.0)

- Browser-verified end-to-end: switch to constellation → 10 nodes / 13 edges
  live in the iframe; switch to aurora → 299 dots / 42 motes; text inputs
  hide for texture films; wordmark `omkar//dev` + custom tagline re-block the
  live assembly to 589 blocks; an emptied wordmark falls back to the default
  (490 blocks).
- Copy link → clipboard holds `/motion?film=…&wordmark=…&accent=…&ink=…&duration=…`;
  opening that URL reproduces the exact cut (tab selected, film meta matching).
- Bogus URL params (`film=bogus`, empty wordmark, `accent=zzz`, `duration=99`)
  sanitize back to the defaults server-side.
- Reduced motion: the poster follows the selected film (assembly →
  constellation poster on tab switch). 375 px: no horizontal overflow before
  or after typing. Zero console errors.
