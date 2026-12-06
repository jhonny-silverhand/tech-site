# motion/studio — the /motion film studio

Three short brand films + one live, remixable composition, powering the
**/motion** page (`website/app/(main)/motion/page.tsx`). Built with the
**OpenMotion method** ([nexu-io/openmotion](https://github.com/nexu-io/openmotion)):
deterministic, seekable HTML compositions + a `MOTION_DESIGN.md` creative spec +
presets + a headless render pipeline. No OpenMotion code is vendored — only its
documented authoring conventions are followed.

**Read [`MOTION_DESIGN.md`](MOTION_DESIGN.md) first** — brand kit, per-film
timing maps, invariants, replaceable inputs and review evidence live there.

## Contents

| Path | Role |
| --- | --- |
| `composition/assembly.html` | Film 01: the wordmark assembles from pixel blocks sampled off the Pixels typeface (variables: `?wordmark= ?tagline= ?accent= ?ink= ?duration=`). |
| `composition/constellation.html` | Film 02: the 10 niche topics as a linked constellation with mono labels (variables: `?accent= ?ink= ?duration=`). |
| `composition/aurora.html` | Film 03: two accent sweeps over a twinkling dot lattice — the texture loop (variables: `?accent= ?ink= ?duration=`). |
| `composition/assets/fonts/` | Pixels, Fraunces, JetBrains Mono (copied from the website app). |
| `presets/studio-default.json` | Preset of record for the shipped renders. |
| `render.py` | Frame capture (Playwright/Chromium) + encode (ffmpeg) → `renders/` + `website/public/media/motion/` + the live copies of all three compositions. |
| `renders/` | Raw render outputs committed in-repo (mp4 + webm + poster per film), byte-identical to the shipped copies. |
| → `website/public/media/motion/` | Rendered outputs consumed by the /motion page. |

## Re-render

```sh
cd motion/studio
python3 render.py              # all films: mp4 + webm + posters + live sync
python3 render.py aurora       # one film
python3 render.py --poster-only
python3 render.py --live-only  # re-sync the live composition copy
```

Requires `playwright` (Chromium) and `ffmpeg`. After editing a composition
(its URL variables, the `NICHES` array, the beat maps in `MOTION_DESIGN.md`),
re-render, then re-run the site checks (`tsc --noEmit`, `next build`).

A re-render overwrites `website/public/media/motion/*` **and** refreshes
`renders/` in the same pass — both stay in sync automatically.

## The live console

The /motion page's fourth panel (since 1.8.0, the **director's console**) is
not a video: it iframes the compositions themselves, live, from
`/media/motion/live/` — a film switcher (01 Assembly / 02 Constellation /
03 Aurora) picks which composition runs, and the control strip exposes every
variable each composition declares (`?wordmark= ?tagline= ?accent= ?ink=
?duration=` for assembly; `?accent= ?ink= ?duration=` for the texture
films) — the same URL-variable convention the offline renderer drives.
Cuts are shareable: the page reads `?film=&wordmark=&tagline=&accent=&ink=
&duration=` and the "copy link" button produces that exact URL.
`prefers-reduced-motion` visitors get the selected film's still poster
instead of an animating canvas, and the gallery films pause when out of the
viewport (IntersectionObserver in `components/MotionFilmCard.tsx`).
