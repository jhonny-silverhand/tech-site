# motion/hero-intro — homepage hero background film

An introductory brand film for the tech//site homepage hero, built with the
**OpenMotion method** ([nexu-io/openmotion](https://github.com/nexu-io/openmotion)):
a deterministic, seekable HTML composition + a MOTION_DESIGN.md creative
spec + a preset + a headless render pipeline. No OpenMotion code is vendored —
only the documented authoring conventions are followed.

**Read [`MOTION_DESIGN.md`](MOTION_DESIGN.md) first** — brand kit, shot/timing
map, invariants, replaceable inputs and review evidence live there.

## Contents

| Path | Role |
| --- | --- |
| `composition/index.html` | The film: self-contained 1920×1080 canvas, deterministic (seed 20261204), local fonts, no CDN. Open bare for a live preview; add `?render=1` for the render API (`window.__seek(t)`). |
| `composition/assets/fonts/` | Pixels, Fraunces, JetBrains Mono (copied from the website app). |
| `presets/techsite-default.json` | Preset of record for the shipped render. |
| `render.py` | Frame capture (Playwright/Chromium) + encode (ffmpeg) → `website/public/media/hero-intro.{mp4,webm}` + poster. |
| `renders/` | Raw render outputs committed to the repo (owner request 2026-12-04): `hero-intro.{mp4,webm}` + poster, byte-identical to the shipped copies in `website/public/media/`. |
| → `website/public/media/` | Rendered outputs consumed by `components/HeroBackdropVideo.tsx`. |

## The 12-second loop

1. **0.0–1.3 s** field ignition — fine dot lattice fades in
2. **0.85–3.3 s** wordmark assemble — pixel blocks lock into `tech//site` + tagline
3. **3.3–5.2 s** dissolve — the wordmark's blocks scatter and become the 10
   niche nodes, which link into a constellation
4. **5.0–10.3 s** two accent aurora sweeps travel the graph
5. **9.9–12 s** settle — everything relaxes to the frame-0 state (seamless loop)

## Re-render

```sh
cd motion/hero-intro
python3 render.py            # full render: 288 frames + mp4 + webm
python3 render.py --poster    # poster frame only (t=6.15 s)
```

Requires `playwright` (Chromium) and `ffmpeg`. Edit the composition variables
(`?wordmark=`, `?tagline=`, `?accent=`, `?ink=`, `?duration=`) or the `NICHES`
array inside the composition, then re-render and re-run the site checks
(`tsc --noEmit`, `next build`).

A re-render overwrites `website/public/media/*`; refresh the committed raw
copies too, so `renders/` stays in sync with what the site ships:

```sh
cp website/public/media/hero-intro.mp4 website/public/media/hero-intro.webm \
   website/public/media/hero-intro-poster.jpg motion/hero-intro/renders/
```

## Why one dark film for two skins

The site ships light + dark themes. A single dark-blue film keeps one payload
(1.09 MB MP4 / 0.81 MB WebM); `HeroBackdropVideo` blends it into each skin with
`color-mix` scrims over `var(--paper)`, so the hero copy keeps its contrast in
both. Reduced-motion users get the still poster, never autoplay.
