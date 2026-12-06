# tech-site

### https://tech-site-new.vercel.app/

A multi-niche technology publication with a split publishing model: one admin account with full control and an AI drafting tool, and open signup for regular users who write and publish manually — no AI access on that side. Built on Next.js 15 (App Router) + Supabase, styled distinctly rather than with default templates. Design system v2 (restored 2026-11-11): lucide icons, Fraunces/Cormorant/Inter type, blue accent, rounded surfaces — with the `/shopping` console layout (status strip, stage readout, ranked ledger) retained on the original cream/coral palette. Reader power tools added 2026-11-14 (1.5.0): AI TL;DR on every article, "Surprise me" article roulette, daily "From the archive" time capsule, keyboard shortcuts with a `?` cheat sheet — all additive, skin untouched.

> **New here?** Read `compact.md` first (one-page catch-up), then this README.
> Dev reference: `technical-documentation.md` · decisions: `decisions.md` · troubleshooting: `help.md` · why it exists: `business-documentation.md`.

```
tech-site/
├── website/            ← the actual Next.js application — start here
├── Guides/             ← setup docs: how to run, database, AI keys, what to edit, deployment
├── marketing-page/     ← static marketing page (also served in-app at /showcase)
├── design-research/    ← editorial design research notes
├── compacts/           ← historical session-compaction summaries
├── data/               ← legacy scrape record (products are live-AI now)
├── archived/           ← frozen pre-rebuild snapshot (website-backup) — read-only history
├── prompt.md           ← original 1,278-line build spec (historical)
├── README.md           ← this file
├── CHANGELOG.md        ← LEGACY log of the pre-rebuild project — current log: website/CHANGELOG.md
├── compact.md          ← one-page catch-up summary — read first
├── technical-documentation.md / business-documentation.md
├── decisions.md        ← dated decision log
└── help.md             ← troubleshooting & FAQ
```

## Fastest path to seeing it running

```bash
cd website
npm install
npm run dev
```

Open http://localhost:3000 — the full public site loads immediately with real sample content across all 10 niches, no setup required.

## Where to go next

Everything else — connecting a real database, turning on the admin's AI drafting button, going to production — is covered in `Guides/`, starting with `Guides/00-how-to-run.md`.

## Core Features

### Motion Studio (1.7.0 → 1.8.0, 2026-12-05/06)
- **`/motion`** — three short brand films (Assembly / Constellation / Aurora) rendered frame-by-frame from deterministic HTML compositions, plus the **director's console**: all three compositions running live in the browser, every declared variable directable (wordmark, tagline, accent, ink, loop), and **shareable cuts** — `copy link` produces `/motion?film=…&wordmark=…` and the page reproduces that exact cut
- **OpenMotion-style project at `motion/studio/`** — compositions, `MOTION_DESIGN.md` creative spec, preset of record, and `render.py` (headless Chromium + ffmpeg) that renders to `website/public/media/motion/` and serves every composition live; raw renders committed at `motion/studio/renders/`
- Films play only while visible (IntersectionObserver); `prefers-reduced-motion` users get still posters

### Editorial Publication
- **10 niches** (`lib/niches.ts`, slugs immutable): AI Tools, Programming, Android, Windows, Gadgets, Gaming, Career, Finance, Productivity, PC Hardware
- Article pages with table of contents, code syntax highlighting, niche-specific editorial treatments
- Reading progress bar, related posts, ambient niche color wash
- Cinematic hero for Gaming niche

### Reader Power Tools (1.5.0, 2026-11-14)
- **AI TL;DR** — one click on any article expands a 3-bullet summary + takeaway (generated through the central AI router; labeled AI-generated; 30-min per-slug server cache)
- **Article Roulette** — "Surprise me" button (homepage) and command-palette action that opens a random published article
- **Time Capsule** — daily "From the archive" card on the homepage: one hand-curated, documented tech-history milestone per day
- **Keyboard shortcuts** — `g`+`h/s/p/g/c/w/l` go-to navigation, `?` cheat-sheet overlay, Esc to close (⌘K opens search)

### Personal Knowledge Space (Library)
- **Saved** — bookmarked articles
- **Reading Queue** — intentionally saved for later
- **History** — previously read content (auto-recorded)
- **Highlights** — saved text selections with optional private notes
- **Private Notes** — user notes on articles (never public)
- **Collections** — named groups of saved posts (create/rename/delete)

### Creator / Community Platform
- **Public profiles** (`/profile/@username`) — avatar, bio, links, interests, published articles
- **Author following** — follow writers, see their posts on homepage
- **Topic following** — follow niches, personalized discovery
- **Comments** — article discussions with ownership enforcement
- **Onboarding** — 3-step flow (name → username → interests)
- **Article editor** — markdown, niche selection, cover image, SEO fields

### Shopping Intelligence (100% live AI)
- **Live product data** — search, detail, and compare results are generated by Gemini **at request time** through the central AI router (`lib/ai-router.ts`: 3.8-flash → 3.7-flash → 3.6-flash, then Groq fallback). No offline catalog.
- **AI-estimated prices** — INR estimates, always labeled, with Amazon.in / Flipkart search links for verification
- **AI shopping assistant** (`/shopping`) — natural-language picks with reasoning and buy links
- **AI PC builder** (`/pc-builder`) — budget + use-case builds with component reasoning
- **Product comparison** (`/compare`) — side-by-side specs, per-row winners, verdict
- **Buying guides** — editorial guides with structured recommendations (Supabase)

### Admin Dashboard
- Single admin account, full CRUD over all posts
- AI draft generation (Gemini via the central AI router; drafts never auto-publish)
- Image upload, niche-aware publish button

## Tech Stack
- **Framework**: Next.js 15 (App Router, Turbopack dev), React 19, TypeScript
- **Database**: Supabase (PostgreSQL + Auth + Storage; 20 tables — source of truth `website/supabase/schema.sql`)
- **AI**: Gemini (3.8/3.7/3.6-flash chain) with Groq fallback — one chokepoint, `lib/ai-router.ts`
- **Styling**: Tailwind CSS, self-hosted variable fonts (Fraunces, Cormorant Garamond, Inter, JetBrains Mono) + Pixels brand font
- **Auth**: Two systems — admin (custom JWT cookie) + users (Supabase Auth with RLS)
- **Email**: Resend (contact form)
- **Icons**: lucide-react
- **Markdown**: react-markdown + remark-gfm + rehype-highlight + rehype-slug
- **Analytics**: Vercel Speed Insights (Vercel-gated) + Vercel Web Analytics

## Key Links
- **Ko-fi**: https://ko-fi.com/whysoserious_omik
- **GitHub**: https://github.com/jhonny-silverhand/tech-site
- **Privacy Policy**: `/privacy`

## Project Structure
```
motion/studio/            ← /motion film studio (OpenMotion-style project:
├── composition/           assembly / constellation / aurora — deterministic
│                          HTML canvases + fonts, no CDN
├── MOTION_DESIGN.md       creative spec: timing maps, invariants, presets
├── presets/               preset of record for the shipped renders
├── renders/               raw renders committed in-repo (mp4 + webm + poster)
└── render.py              headless Chromium + ffmpeg → website/public/media/motion/
website/
├── app/
│   ├── (main)/           ← public site chrome (Header, Footer)
│   │   ├── page.tsx      ← homepage (personalized when logged in)
│   │   ├── articles/[slug]/
│   │   ├── profile/[username]/
│   │   ├── profile/@me/  ← redirect to own profile
│   │   ├── library/      ← personal knowledge space
│   │   ├── dashboard/    ← user's own posts
│   │   ├── write/        ← article editor
│   │   ├── guides/       ← buying guides
│   │   ├── products/[slug]/
│   │   ├── compare/      ← product comparison
│   │   ├── shopping/     ← AI shopping assistant
│   │   ├── pc-builder/  ← AI PC builder
│   │   ├── onboarding/   ← 3-step new user flow
│   │   └── admin/        ← admin panel (separate auth)
│   ├── (auth)/           ← auth pages (no site chrome)
│   └── api/              ← admin endpoints, search index
├── components/
│   ├── ui/               ← Button, Input, Field primitives
│   ├── admin/            ← AdminNav, PostForm
│   └── ...               ← feature components
├── lib/
│   ├── data.ts           ← public post queries
│   ├── library.ts        ← bookmarks, history, collections, highlights, notes, follows
│   ├── products.ts       ← product catalog, recommendations, buying guides
│   ├── supabase/         ← client/server/admin clients
│   ├── auth.ts           ← admin JWT session
│   ├── ai-router.ts      ← central AI router (Gemini chain → Groq fallback)
│   ├── live-products.ts ← live AI product data
│   ├── ai.ts             ← admin AI drafts
│   ├── niches.ts         ← 10-niche taxonomy + colors
│   └── utils.ts          ← slugify, dates, reading time, cn()
├── content/
│   ├── articles/         ← 11 seed articles (markdown)
│   └── seed-posts.ts     ← local demo data
├── public/media/motion/  ← studio films (mp4 + webm + poster) + live composition
├── scripts/hash-password.mjs, gen-version.mjs
├── supabase/schema.sql   ← DB schema source of truth (20 tables)
├── middleware.ts         ← Supabase session refresh
└── globals.css           ← theme variables, prose-tech, code blocks
```

## Development Commands
```bash
cd website
npm run dev      # dev server (port 3000)
npm run build    # production build (log to a file — don't pipe through head)
npm run start    # run production build
npm run lint     # ESLint

# motion studio films (requires playwright + ffmpeg)
cd ../motion/studio
python3 render.py             # all films: mp4 + webm + posters + live sync
python3 render.py aurora      # one film
python3 render.py --live-only # re-sync the live composition copy
```

## Environment Variables
Required in `website/.env.local` (full reference: `website/.env.example` + `website/docs/environment.md`):
```env
NEXT_PUBLIC_SUPABASE_URL=...
NEXT_PUBLIC_SUPABASE_ANON_KEY=...
SUPABASE_SERVICE_ROLE_KEY=...
ADMIN_SESSION_SECRET=...          # random 32+ char string
ADMIN_EMAIL=admin@example.com
ADMIN_PASSWORD_HASH_B64=...       # bcrypt hash, base64-encoded (run: npm run hash-password)
GEMINI_API_KEY=...                # products / shopping / pc-builder / admin drafts
GROQ_API_KEY=...                  # optional: fallback AI pool (separate quota)
RESEND_API_KEY=...                # optional: contact form email
NEXT_PUBLIC_SITE_URL=...          # canonical URL (metadata, sitemap)
```

## Database Setup
1. Create Supabase project
2. Run `website/supabase/schema.sql` in SQL Editor (idempotent, safe to re-run — 20 tables, the current source of truth)
3. Add `localhost:3000` and production URL to Supabase Auth → URL Configuration → Redirect URLs
4. Enable Email provider in Supabase Auth
5. Configure `.env.local` with project credentials

See `Guides/01-database-setup.md` for full walkthrough.

## Database Schema Versioning
- **Current schema (source of truth)**: `website/supabase/schema.sql` — idempotent, re-runnable
- **Legacy reference**: `Guides/sql/` (v4.0-era schema, seeds, scraped-catalog SQL — historical; review before applying anything to the current project)
- Never overwrite history — schema changes get documented in `website/CHANGELOG.md`

See `website/CHANGELOG.md` (current, 1.x series) for version history. Root `CHANGELOG.md` is the legacy pre-rebuild log, preserved as history.