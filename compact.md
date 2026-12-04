# compact — tech//site

**Updated:** 2026-12-04 · **Repo:** github.com/jhonny-silverhand/tech-site · **Branch:** `main` @ 1.6.0 hero-film release (2026-12-04; additive, skin untouched) · **Live:** https://tech-site-new.vercel.app/

Read this file first when cold-starting on this project.
`website/compact.md` and `compacts/*.md` are **historical** session-compaction summaries (frozen); this root file is the canonical one.

## Objective

Maintain and further develop **tech//site** — a hybrid multi-niche technology publication + 100% live AI shopping-intelligence site. Monorepo: Next.js 15 app in `website/`, deployed on Vercel, backed by Supabase.

## Important Details

- **Layout:** `website/` = the app (start here) · `motion/hero-intro/` = hero background film project (OpenMotion-style: composition HTML + `MOTION_DESIGN.md` + preset + `render.py`; outputs to `website/public/media/`) · `Guides/` = setup docs + legacy SQL · `archived/website-backup/` = frozen pre-rebuild snapshot (its own 4.x changelog) · `marketing-page/` = static marketing page, also served in-app at `/showcase` · `prompt.md` = original 1,278-line build spec (**historical**, uses the old taxonomy) · `compacts/` = old session summary · `data/last-scrape.json` = legacy scrape record (products are live-AI now, not scraped).
- **Stack:** Next.js 15 App Router + React 19 + TypeScript + Tailwind 3.4 · Supabase (Postgres + Auth + Storage) · Gemini + Groq via `lib/ai-router.ts` · Resend (contact) · lucide-react icons (restored 2026-11-11 from the 1.4.0 sharp-flat system) · Fontsource Fraunces + Cormorant Garamond + Inter + JetBrains Mono + local `Pixels.ttf` brand font.
- **Database:** 20 tables, source of truth = `website/supabase/schema.sql` (idempotent, includes `featured` column on `posts`, RLS everywhere, `handle_new_user` trigger creates `user_xxxxxxxx` usernames). Storage bucket `post-images`. Live project: `pploiphhwdmerwonqrct.supabase.co` (old abandoned project: `kgflqrpdcaxccvuxyhff`). `Guides/sql/` = legacy v4.0-era SQL, reference only.
- **AI subsystem:** central chokepoint `lib/ai-router.ts` — `gemini-3.8-flash → gemini-3.7-flash → gemini-3.6-flash` (single try each, 3 s gap), then Groq `openai/gpt-oss-120b` (separate quota pool, needs `GROQ_API_KEY`). `lib/gemini.ts` is now a compatibility shim over the router. Products are **100% live from the model at request time** (`lib/live-products.ts`) — no offline catalog; prices are AI estimates labeled in the UI; Amazon.in/Flipkart search links generated per product.
- **Auth (two systems):** users = Supabase email auth + RLS (split publishing: users write manually, **no AI**, enforced at DB level); admin = separate JWT cookie `tech_site_admin_session` (7-day, `jose` + bcrypt via `ADMIN_EMAIL` / `ADMIN_PASSWORD_HASH_B64` / `ADMIN_SESSION_SECRET`), login at `/admin/login`. Dev credential on record: `admin@techsite.com` / `admin123` — **needs rotation**.
- **Contact:** `POST /api/contact` → Resend → `jhonnysilverhand.069@gmail.com`.
- **Theming (v2 restored, 2026-11-11):** design system v2 (`website/app/globals.css`) — warm-paper light / blue-charcoal dark, accent `#3d63f2`/`#7aa2ff`, rounded radii 4–16 px, Fraunces display + Cormorant Garamond tagline + Inter body + JetBrains Mono; hierarchical tokens (`bg→sunken→paper→elev`), `.card`/`.chip`/`.eyebrow`/`.status-dot`/`.t-*` utilities; persisted + `prefers-color-scheme`, FOUC-safe init; Pixels font wordmarks; neko cat day/night toggle + celebration popup (`techsite:theme-changed`). The 1.4.0 "Silkscreen" skin (radius 0, signal accent `#D9481F`/`#FF6B3D`, Archivo, motion utilities) was reverted in 1.4.1 per owner request — only the `/shopping` console **layout** was kept (see Work State).
- **Taxonomy (`lib/niches.ts`, 10):** `ai, programming, android, windows, gadgets, gaming, career, finance, productivity, pc-hardware`. Slugs are immutable (URLs, sitemap, `topic_follows`). Display label for `ai` is "AI Tools".
- **Dev discipline:** `npm run dev` self-cleans `.next` and runs Turbopack; **never** share `.next` between dev and build (vendor-chunk 500s); restart dev after any `.env.local` edit; critical-path Supabase calls wrapped in `withTimeout` (2.5 s).
- **Env vars:** see `website/.env.example` + `website/docs/environment.md` — Supabase ×3, `ADMIN_*` ×3, `GEMINI_API_KEY`, `GROQ_API_KEY`/`GROQ_MODEL`, `RESEND_API_KEY`/`CONTACT_TO`/`CONTACT_FROM`, `NEXT_PUBLIC_SITE_URL`.
- **Git:** commits use `Omkar K <omkardile84@gmail.com>` (owner instruction, 2026-11-09; earlier history shows "Omkar Kardile" and "jhonny-silverhand"). Origin remote is configured with an embedded PAT — never print the remote URL or the token.
- **Vercel:** Root Directory = `website`, build `next build`; two unmerged Vercel-bot branches exist (`vercel/install-vercel-speed-insights-…`, `vercel/vercel-web-analytics-…`).

## Work State

### Completed
- Editorial publication (articles, niches, TOC, related posts, cinematic gaming hero), personal Library (bookmarks/history/queue/collections/highlights/private notes), creator platform (profiles, follows, comments, onboarding, editor), admin dashboard overhaul (stats, quick actions, delete), live shopping/compare/pc-builder, `/showcase` marketing page, per-niche cover pools (`lib/cover-pools.ts`), site-wide corner toast (4 s auto-dismiss), desktop-view notice on small displays, mobile overflow fixes, contact form, route loading bar.
- **Hero background film (1.6.0, 2026-12-04 — additive only, v2 skin untouched; built by learning the OpenMotion method per owner request):** a 12 s seamless-loop introductory film plays behind the homepage hero — dot lattice → `tech//site` wordmark assembles from 464 pixel blocks (accent `//`) + tagline → blocks dissolve into the 10 niche nodes (niche colors) → constellation + mono labels → two aurora sweeps → settle to the loop point. Source = `motion/hero-intro/` (deterministic HTML canvas composition, seed 20261204, local fonts, `window.__seek(t)` API, URL-overridable variables; `MOTION_DESIGN.md` spec; `presets/techsite-default.json`; `render.py` = headless Chromium 24 fps × 288 frames + ffmpeg). Assets = `website/public/media/hero-intro.{mp4 (1.09 MB), webm (0.81 MB), poster.jpg}`. Mount = `components/HeroBackdropVideo.tsx` (muted loop playsInline, WebM→MP4, poster; opacity 0.46 light / 0.62 dark under gradient scrims hardcoded to `#ffffff`/`#09090B`; reduced-motion pauses + poster; `aria-hidden`). QA: loop seam diff 0.078/px, both-theme frame checks, 375 px overflow-free, clean build 55 routes.
- **Creative features (1.5.0, 2026-11-14 — additive only, v2 skin untouched):** (1) **Article Roulette** — "Surprise me" button (homepage "Keep exploring") + command-palette footer action; slot-machine title flash → random published article via `/api/search-index` (`components/ArticleRoulette.tsx`, `lib/roulette.ts`); (2) **AI TL;DR** — toolbar button on every article → 3 bullets + takeaway card (`components/TldrButton.tsx`, `app/api/articles/tldr/route.ts` — central AI router, 30-min per-slug cache, `maxDuration 60`, AI-generated label); (3) **Time Capsule** — homepage "From the archive" card, one hand-curated documented tech milestone/day, deterministic UTC pick, 35 entries (`components/TimeCapsule.tsx`, `lib/time-capsule.ts`); (4) **Keyboard shortcuts** — `g`+`h/s/p/g/c/w/l` go-to nav, `?` cheat-sheet overlay, Esc close (`components/ShortcutsHelp.tsx`, dynamically mounted in ClientShell; inert in inputs/with modifiers held).
- **Silkscreen redesign (1.4.0, 2026-11-09) → skin reverted (1.4.1, 2026-11-11):** owner rejected the visual changes ("only keep the current layout, everything else revert"). Reverted: sharp-flat icons → lucide-react (35 import sites), Archivo → Fraunces/Cormorant/Inter, radius-0 → rounded scale, signal accent → `#3d63f2`, favicon recolor, motion utilities, `website/DESIGN.md` deleted. **Kept from 1.4.0:** the `/shopping` console *layout* — corner meta strip, two-column hero with labeled query input (`>` prompt, label, helper line), cycling stage readout + elapsed counter, ranked ledger rows (rank column / body / price+buy column, top-pick marker), numbered How-it-works & tips sections, next-instruments footer cards — now styled in the original cream/coral palette with original texts, lucide icons and Fraunces type.
- Full history: `website/CHANGELOG.md` 1.0 → 1.6.0 + `decisions.md`.

### Active
- **`featured` schema-cache bug (open):** "Could not find the 'featured' column of 'posts' in the schema cache". The column exists in `website/supabase/schema.sql` (line 57) and a live REST probe `GET /rest/v1/posts?select=featured` on the live project returned `200 [{"featured":true}]` (per compaction notes). Suspected stale PostgREST schema cache or a query hitting a different table/project. Unresolved at last session end (2026-09-2x).

### Blocked
- None hard. Pending hygiene: rotate Groq/Resend keys (exposed in a past chat session), rotate admin dev password (`admin123`). *(package.json version = `1.6.0`, aligned with the changelog entry documenting the hero-film release; `website/public/version.json` is a build artifact regenerated per build.)*

## Next Move
1. Verify 1.6.0 on the live deploy once Vercel rebuilds: `/` hero — film autoplays behind scrims in light + dark, headline readable; `/media/hero-intro.mp4` returns 200. (Sandbox checks passed: autoplay muted loop, both-theme contrast, reduced-motion pause, 375 px overflow-free.)
2. Resolve the `featured` schema-cache bug: diff `website/supabase/schema.sql` `posts` columns vs the live DB, identify the failing query/table, reload the PostgREST schema cache (Supabase: `NOTIFY pgrst, 'reload schema';` or dashboard restart), re-run loopbacks (`tsc --noEmit`, key pages, admin/products APIs).
3. Rotate exposed keys + admin password; update Vercel env vars.
4. Optional hygiene: fix `SiteToast.tsx`'s `bg-paper/95` (silently dropped by Tailwind — see decisions.md 2026-12-04).
5. Agree next feature work with the owner.

## Relevant Files
- `motion/hero-intro/` — hero film project (1.6.0): `composition/index.html` (deterministic canvas, `window.__seek` API), `MOTION_DESIGN.md`, `presets/techsite-default.json`, `render.py` · `website/components/HeroBackdropVideo.tsx` · `website/public/media/hero-intro.{mp4,webm}` + poster
- `website/lib/ai-router.ts` — AI chokepoint (chain + Groq) · `website/lib/live-products.ts`, `website/lib/gemini.ts` (shim) · `website/lib/ai.ts` (admin drafts)
- `website/lib/roulette.ts`, `website/lib/time-capsule.ts` (1.5.0 features) · `website/app/api/articles/tldr/route.ts` · `website/components/ArticleRoulette.tsx` / `TldrButton.tsx` / `TimeCapsule.tsx` / `ShortcutsHelp.tsx`
- `website/lib/data.ts` (CARD_COLUMNS, seed fallback), `website/lib/niches.ts`, `website/lib/cover-pools.ts`, `website/lib/library.ts`, `website/lib/products.ts`, `website/lib/auth.ts`, `website/lib/with-timeout.ts`
- `website/supabase/schema.sql` — DB source of truth · `website/middleware.ts` (session refresh only)
- `website/app/(main)/page.tsx` (homepage, 4-way `Promise.all`) · `website/app/api/**` (admin, products, shopping, pc-builder, compare, contact, wishlist, search-index, currency)
- `website/components/` — Header/Footer/CommandPalette/ProductCard/ShoppingIntelligenceHero/ThemeToggle/ThemeCelebration/RouteProgress/SiteToast + `ui/` primitives (icon set: `lucide-react`, restored 2026-11-11; ClientShell also mounts ShortcutsHelp since 1.5.0)
- Docs: this file, `README.md`, `CHANGELOG.md` (legacy), `website/CHANGELOG.md` (current), `technical-documentation.md`, `business-documentation.md`, `decisions.md`, `help.md`

## Documentation rules (standing, owner-mandated)
After **every** change, same turn: update `README.md`, `CHANGELOG.md` (current log = `website/CHANGELOG.md`; root `CHANGELOG.md` stays legacy), `technical-documentation.md`, `business-documentation.md`, `decisions.md`, `help.md`, and this file. Entries factual and dated, no editorializing. Flag contradictions — never silently overwrite.
