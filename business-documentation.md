# Business Documentation — tech//site

**Updated:** 2026-12-04 · Sources: root/website READMEs, live site copy, privacy page, changelogs, session-compaction notes, git history. Items marked *(inferred)* are interpretation of documented behavior, not explicit statements.

## 1. Why it exists

tech//site's stated mission (site hero + `website/README.md`): **"Practical answers, not filler — across code, devices, and money."** It is a hybrid editorial publication + shopping-intelligence service: in-depth guides, honest product comparisons, and AI tools that respect the reader's time. The differentiators claimed by the original build spec (§23 "What makes this different"): dual data mode, AI-powered features, full user library, product intelligence, premium editorial design, performance-first architecture, complete SEO.

Positioning *(inferred from tagline and editorial rules)*: a quality-first alternative to SEO-spam tech content, where recommendations are transparent about being AI-sourced.

**2026-11-09 — product surface redesign (v3 "Silkscreen", website/CHANGELOG 1.4.0):** site-wide icon/type/color/geometry refresh plus a rebuilt `/shopping` experience (console-style query with live AI status readout, ranked-ledger results). User-visible intent: the shopping tool now *shows its work* — the AI pipeline stages and elapsed time are visible while results load, reinforcing the transparent-AI positioning above. No business rules, pricing sources, or data flows changed.

**2026-11-11 — skin reverted (website/CHANGELOG 1.4.1):** owner rejected the visual changes; all styling/icons/typography/color decisions from 1.4.0 were rolled back to the pre-redesign look. **Business surface impact of the revert:** the `/shopping` console *layout* is retained (status strip, stage readout + elapsed counter, ranked ledger, Compare/PC-Builder footer cards), so the transparency positioning above still holds — the tool still shows its work — but it now presents in the original warm cream/coral design language with lucide icons and serif display type, matching the rest of the site.

**2026-11-14 — reader power tools added (website/CHANGELOG 1.5.0):** four additive features, no visual/skin changes (context: the owner had just rejected a restyle, so the constraint was features-not-cosmetics). Business surface impact: (1) **AI TL;DR** extends the transparent-AI positioning from shopping into editorial — summaries are generated on demand through the same central AI router, carry an "AI-generated — verify against the article" label, and are cached 30 min per slug to protect the free-tier quota; (2) **Article Roulette ("Surprise me")** adds a zero-cost engagement loop into the article inventory via the existing search index; (3) **Time Capsule ("From the archive")** is a daily homepage hook made of static hand-curated content — deliberately not AI-generated, avoiding hallucination risk and quota spend; (4) **Keyboard shortcuts + `?` cheat sheet** lower friction for power readers. No pricing, data-source, or auth rules changed; the TL;DR route is public (works logged-out like all reading features).

**2026-12-04 — hero background film (website/CHANGELOG 1.6.0):** an introductory brand film now plays behind the homepage hero, built by learning the open-source **OpenMotion** video method (owner instruction: "learn this and make one introductory video for hero session background and implement it"). Business surface impact: the homepage first impression now carries a brand moment — the `tech//site` wordmark assembles from pixel blocks and dissolves into the 10 niche topics as a constellation (the publication's whole pitch in one silent loop). Cost posture unchanged: the film is a static ~1.9 MB asset (1.09 MB MP4 / 0.81 MB WebM, browsers fetch one), rendered offline from an in-repo composition — no runtime AI, no new vendor. Accessibility posture kept: muted, decorative (`aria-hidden`), text contrast preserved under theme scrims, and reduced-motion users get a still poster instead of autoplay. The creative source (`motion/hero-intro/`) ships in-repo with a spec and preset, so future brand updates are a re-render, not a redesign. The finished videos themselves are also versioned in-repo (`motion/hero-intro/renders/`, added 1.6.1 per owner request) — the brand's video asset has full provenance in the repository, not just a deployed copy. **Reverted 2026-12-05 (website/CHANGELOG 1.6.2):** after owner review the film was fully removed ("nah doesnt look good, undo") — as a backdrop behind hero copy it muddied the homepage first impression rather than lifting it. The homepage is back to the pre-film hero; the learned OpenMotion capability remains in the team's toolbox for future, standalone applications.

**2026-12-05 — Motion Studio at /motion (website/CHANGELOG 1.7.0):** the OpenMotion capability re-applied the same day as a destination instead of a backdrop: a quiet creative corner of the site where three short brand films play as content (the wordmark assembling from pixel blocks, the 10 topics as a constellation, an aurora texture loop) and a fourth panel runs the composition itself, live, with controls — visitors direct their own cut of the film. Business surface impact: the brand-craft story ("every frame computed, no stock footage") now has a page that proves it, at zero marginal operating cost (static files, viewport-gated playback, no runtime AI, no vendor) and with the accessibility posture kept (muted decorative films, posters for reduced-motion users, no animating canvas unless asked). Placement lesson from 1.6.2 applied: motion as content, never behind copy.

**2026-12-06 — director's console completed (website/CHANGELOG 1.8.0):** owner review of 1.7.0 ("yo thats not fully implemented, do it") closed the gap between the page's promise and its delivery: all three films are now directable live (film switcher), the console exposes every declared composition variable (tagline and ink added), and cuts are shareable as plain URLs (`/motion?film=…&wordmark=…&…`) — a visitor's film remix is a link they can keep, send, or embed. Business surface impact: the studio graduates from a showcase into a small participatory brand tool — "make your own tech//site film" is a shareable artifact with the brand-craft story baked in ("every frame computed, same seed, same frames"), still at zero marginal operating cost (one live composition iframe at a time, static files, no runtime AI) and with the accessibility posture unchanged.

## 2. Users & audiences

| Audience | What they get | Auth |
|---|---|---|
| Anonymous readers | Full public site: articles, niche pages, buying guides, product search/detail/compare, `/shopping` assistant, `/pc-builder`, AI TL;DR on articles, article roulette, time capsule, keyboard shortcuts — shopping and all reader tools work logged-out (shopping documented in legacy changelog 4.2) | None |
| Registered readers | Personal Library (bookmarks, reading history/queue, collections, highlights, private notes), personalized homepage, topic/author follows, comments, public profile, manual article publishing | Supabase email auth |
| The admin (single operator) | Full content control (CRUD over all posts), AI draft generation, image upload, niche/category management | Separate JWT login `/admin/login` |
| Supporter | Ko-fi donations at `whysoserious_omik` | — |

Primary market: **India** — prices in INR, Amazon.in/Flipkart retailer links, "Made with care in India." footer, buying-guide price points (₹5K–₹25K) *(INR/India is documented; "primary market" is inferred from it)*.

## 3. Content model

- **10 niches** (`lib/niches.ts`): AI Tools, Programming, Android, Windows, Gadgets, Gaming, Career, Finance, Productivity, PC Hardware. Niche slugs are immutable (URLs, sitemap, `topic_follows`).
- **Split publishing model** (documented, enforced at DB level): one admin account with AI drafting assistance; open signup for users who write and publish **manually — no AI access on that side**.
- Seed content: 11 real demo articles served until Supabase is connected; live DB reported 17 posts at last session (per compaction notes).
- Products are **not editorial catalog content**: they are generated live per request by AI and labeled as estimates.

## 4. Business rules & requirements

1. **Product prices are AI estimates** — always labeled as such in the UI, with retailer links (Amazon.in/Flipkart search) for verification. (Privacy page + README.)
2. **AI drafts never auto-publish** — they land in the admin editor for review; the editing step is deliberately kept as quality/SEO protection. (`Guides/02-api-setup.md`.)
3. **Users never get AI generation** — enforced via admin-only API routes + RLS, not just hidden UI. (Original spec §19 + README.)
4. **Honesty about capabilities** — no fake LIVE/status indicators (removed in a past pass), no fabricated statistics (e.g. no invented "reading time" hours), newsletter toggle not built because no email service exists behind it. (Legacy changelog 3.6/4.0-era entries.)
5. **Privacy commitments** — `/privacy` covers data collection/usage/retention, GDPR/CCPA-style rights, affiliate disclosure, AI-estimate accuracy disclosure, shopping-data handling.
6. **Wishlist only for catalog (Supabase) products** — live-only AI products hide the button (FK constraint). (website/CHANGELOG 1.0.0 "Known limitations".)
7. **Contact** — messages route via Resend to `jhonnysilverhand.069@gmail.com`; form responds 503 "not configured yet" without `RESEND_API_KEY`.
8. **Immutable taxonomy slugs** — niche renames require migration discipline because slugs back URLs, sitemap, and follow relations. (Compaction notes.)
9. **No auto-executed monetization on users** — no ads (AdSense explicitly scoped out at 1.0), no tracking beyond Vercel analytics/Speed Insights.

## 5. Monetization & support status

- **Active:** Ko-fi supporter link (`whysoserious_omik`) in footer/contact.
- **Ready but inactive:** retailer links are affiliate-ready (URL columns exist), but no affiliate keys are configured in the current app. The old pre-rebuild project kept Amazon PA-API / Flipkart / Croma / ExchangeRate keys in its env for a future real-price integration (documented in `website/docs/environment.md` "Reference (old project)").
- **Deliberately absent:** ads/newsletter/dev-tools section — each deferred with reasons on record (see `decisions.md`).

## 6. Cost & dependency profile *(inferred from stack choices)*

- Free-tier-first: Supabase free tier, Gemini free tier (rate-limited; mitigated by model chain + Groq second pool), Resend free tier, Vercel hosting, Fontsource self-hosted fonts (no Google Fonts runtime). Running costs ≈ ₹0 at current scale; the tradeoff is quota-driven latency (10–25 s) on AI product pages, disclosed to users via notices.

## 7. Open business decisions (on record, unresolved)

1. **Newsletter** — blocked on choosing a bulk-email provider (Resend is now used for contact only).
2. **Real retailer prices** — old project's scrape/PA-API approach was abandoned in the live-AI rebuild; whether to reintroduce real prices (and affiliate monetization) is undecided.
3. **Comments scope** — a full comments system (threading, votes, moderation) was repeatedly deferred as a large separate build.
4. **Dev-tools section, AdSense, mobile app** — scoped out at 1.0, no update since.
5. **Marketing surface** — `/showcase` static marketing page shipped 2026-09-22; placement/promotion strategy not documented.
