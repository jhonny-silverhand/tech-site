'use client';

import { useEffect, useState } from 'react';

/**
 * MotionLiveStudio — the director's console on /motion.
 *
 * Not a video: the panel iframes the actual film compositions (served from
 * /media/motion/live/) running their wall-clock preview. Every composition
 * variable declared in its OpenMotion-style data-composition-variables is
 * exposed here — wordmark + tagline + accent + ink + loop for assembly,
 * accent + ink + loop for the texture films — and the same URL-variable
 * convention the offline renderer uses drives the iframe.
 *
 * Cuts are shareable: the page reads ?film=&wordmark=&tagline=&accent=&ink=
 * &duration= (sanitized server-side in page.tsx) and "copy link" produces
 * that exact URL. prefers-reduced-motion gets the selected film's poster
 * instead of an always-animating canvas.
 */
type FilmId = 'assembly' | 'constellation' | 'aurora';

interface FilmSpec {
  id: FilmId;
  index: string;
  label: string;
  poster: string;
  title: string;
  durations: string[];
  defaultDuration: string;
  hasText: boolean;
}

const FILMS: FilmSpec[] = [
  {
    id: 'assembly',
    index: '01',
    label: 'Assembly',
    poster: '/media/motion/assembly-poster.jpg',
    title: 'Live assembly composition — the wordmark film, rendered in your browser',
    durations: ['4', '6', '8', '10'],
    defaultDuration: '6',
    hasText: true,
  },
  {
    id: 'constellation',
    index: '02',
    label: 'Constellation',
    poster: '/media/motion/constellation-poster.jpg',
    title: 'Live constellation composition — the topic graph film, rendered in your browser',
    durations: ['6', '8', '10', '12'],
    defaultDuration: '8',
    hasText: false,
  },
  {
    id: 'aurora',
    index: '03',
    label: 'Aurora',
    poster: '/media/motion/aurora-poster.jpg',
    title: 'Live aurora composition — the texture loop, rendered in your browser',
    durations: ['4', '6', '8', '10'],
    defaultDuration: '6',
    hasText: false,
  },
];

const DEFAULTS = {
  wordmark: 'tech//site',
  tagline: 'practical answers, not filler',
  accent: '#7aa2ff',
  ink: '#f1f2f6',
};

export interface LiveStudioInitial {
  film?: FilmId;
  wordmark?: string;
  tagline?: string;
  accent?: string;
  ink?: string;
  duration?: string;
}

export function MotionLiveStudio({ initial }: { initial?: LiveStudioInitial }) {
  const [film, setFilm] = useState<FilmId>(initial?.film ?? 'assembly');
  const [wordmark, setWordmark] = useState(initial?.wordmark ?? DEFAULTS.wordmark);
  const [tagline, setTagline] = useState(initial?.tagline ?? DEFAULTS.tagline);
  const [accent, setAccent] = useState(initial?.accent ?? DEFAULTS.accent);
  const [ink, setInk] = useState(initial?.ink ?? DEFAULTS.ink);
  const [duration, setDuration] = useState(initial?.duration ?? FILMS[0].defaultDuration);
  const [committed, setCommitted] = useState(() => ({
    film: initial?.film ?? 'assembly',
    wordmark: initial?.wordmark ?? DEFAULTS.wordmark,
    tagline: initial?.tagline ?? DEFAULTS.tagline,
    accent: initial?.accent ?? DEFAULTS.accent,
    ink: initial?.ink ?? DEFAULTS.ink,
    duration: initial?.duration ?? FILMS[0].defaultDuration,
  }));
  const [reduced, setReduced] = useState(false);
  const [copied, setCopied] = useState(false);

  /* commit control changes debounced — typing reloads the iframe once */
  useEffect(() => {
    const id = window.setTimeout(() => setCommitted({ film, wordmark, tagline, accent, ink, duration }), 350);
    return () => window.clearTimeout(id);
  }, [film, wordmark, tagline, accent, ink, duration]);

  useEffect(() => {
    const query = window.matchMedia('(prefers-reduced-motion: reduce)');
    const apply = () => setReduced(query.matches);
    apply();
    query.addEventListener('change', apply);
    return () => query.removeEventListener('change', apply);
  }, []);

  const spec = FILMS.find((f) => f.id === film)!;
  const committedSpec = FILMS.find((f) => f.id === committed.film)!;

  /* iframe URL — the same URL-variable convention the renderer drives;
     an empty wordmark falls back to the default so the film is never blank */
  const iframeParams = new URLSearchParams({
    accent: committed.accent,
    ink: committed.ink,
    duration: committed.duration,
  });
  if (committedSpec.hasText) {
    iframeParams.set('wordmark', committed.wordmark.trim() || DEFAULTS.wordmark);
    if (committed.tagline.trim()) iframeParams.set('tagline', committed.tagline.trim());
  }
  const iframeSrc = `/media/motion/live/${committed.film}.html?${iframeParams.toString()}`;

  /* shareable cut: only the params that apply to this film */
  const shareParams = new URLSearchParams({ film });
  if (spec.hasText) {
    shareParams.set('wordmark', wordmark.trim() || DEFAULTS.wordmark);
    if (tagline.trim()) shareParams.set('tagline', tagline.trim());
  }
  shareParams.set('accent', accent);
  shareParams.set('ink', ink);
  shareParams.set('duration', duration);
  const shareUrl =
    typeof window === 'undefined' ? '/motion' : `${window.location.origin}/motion?${shareParams.toString()}`;

  async function copyLink() {
    let ok = false;
    try {
      await navigator.clipboard.writeText(shareUrl);
      ok = true;
    } catch {
      /* non-secure contexts: legacy copy path */
      const ta = document.createElement('textarea');
      ta.value = shareUrl;
      ta.style.position = 'fixed';
      ta.style.opacity = '0';
      document.body.appendChild(ta);
      ta.select();
      try {
        ok = document.execCommand('copy');
      } catch {
        ok = false;
      }
      document.body.removeChild(ta);
    }
    if (ok) {
      setCopied(true);
      window.setTimeout(() => setCopied(false), 1600);
    }
  }

  const inputClass =
    'mt-1.5 w-full rounded-md border border-line bg-paper px-3 py-1.5 font-mono text-sm text-ink outline-none transition-colors placeholder:text-faint focus:border-accent dark:bg-elev dark:text-white dark:placeholder:text-zinc-500';

  return (
    <figure className="card overflow-hidden">
      <div className="relative aspect-video bg-[#0b0e17]">
        {reduced ? (
          // eslint-disable-next-line @next/next/no-img-element -- poster frame, static file
          <img
            src={committedSpec.poster}
            alt={`Still poster of the ${committedSpec.label.toLowerCase()} film`}
            className="absolute inset-0 h-full w-full object-cover"
          />
        ) : (
          <iframe
            key={iframeSrc}
            src={iframeSrc}
            title={committedSpec.title}
            className="absolute inset-0 h-full w-full border-0"
            loading="lazy"
          />
        )}
      </div>
      <figcaption className="p-5">
        <div className="flex flex-wrap items-center gap-2">
          {FILMS.map((f) => (
            <button
              key={f.id}
              type="button"
              role="tab"
              aria-selected={f.id === film}
              onClick={() => {
                setFilm(f.id);
                if (!f.durations.includes(duration)) setDuration(f.defaultDuration);
              }}
              className={`rounded-full border px-3 py-1 font-mono text-xs transition-colors ${
                f.id === film
                  ? 'border-accent text-ink dark:text-white'
                  : 'border-line text-ink-2 hover:border-line-strong hover:text-ink dark:text-zinc-400 dark:hover:text-white'
              }`}
            >
              {f.index} · {f.label}
            </button>
          ))}
          <span className="flex-1" aria-hidden />
          <button
            type="button"
            onClick={copyLink}
            className={`rounded-md border px-3 py-1.5 font-mono text-xs transition-colors ${
              copied
                ? 'border-transparent bg-accentsoft text-accentink'
                : 'border-line text-ink-2 hover:border-line-strong hover:text-ink dark:text-zinc-400 dark:hover:text-white'
            }`}
          >
            {copied ? 'link copied' : 'copy link'}
          </button>
          <button
            type="button"
            onClick={() => {
              setWordmark(DEFAULTS.wordmark);
              setTagline(DEFAULTS.tagline);
              setAccent(DEFAULTS.accent);
              setInk(DEFAULTS.ink);
              setDuration(spec.defaultDuration);
            }}
            className="rounded-md border border-line px-3 py-1.5 font-mono text-xs text-ink-2 transition-colors hover:border-line-strong hover:text-ink dark:text-zinc-400 dark:hover:text-white"
          >
            reset
          </button>
        </div>
        <div className="mt-4 flex flex-wrap items-end gap-x-6 gap-y-4">
          {spec.hasText && (
            <>
              <label className="min-w-0 flex-1 basis-44">
                <span className="eyebrow block">wordmark</span>
                <input
                  type="text"
                  value={wordmark}
                  maxLength={14}
                  spellCheck={false}
                  onChange={(e) => setWordmark(e.target.value)}
                  className={inputClass}
                  placeholder={DEFAULTS.wordmark}
                />
              </label>
              <label className="min-w-0 flex-1 basis-44">
                <span className="eyebrow block">tagline</span>
                <input
                  type="text"
                  value={tagline}
                  maxLength={48}
                  spellCheck={false}
                  onChange={(e) => setTagline(e.target.value)}
                  className={inputClass}
                  placeholder="leave empty for none"
                />
              </label>
            </>
          )}
          <label>
            <span className="eyebrow block">accent</span>
            <input
              type="color"
              value={accent}
              onChange={(e) => setAccent(e.target.value)}
              className="mt-1.5 block h-[34px] w-16 cursor-pointer rounded-md border border-line bg-paper p-1 dark:bg-elev"
              aria-label="Accent color"
            />
          </label>
          <label>
            <span className="eyebrow block">ink</span>
            <input
              type="color"
              value={ink}
              onChange={(e) => setInk(e.target.value)}
              className="mt-1.5 block h-[34px] w-16 cursor-pointer rounded-md border border-line bg-paper p-1 dark:bg-elev"
              aria-label="Ink color"
            />
          </label>
          <label>
            <span className="eyebrow block">loop</span>
            <select
              value={duration}
              onChange={(e) => setDuration(e.target.value)}
              className="mt-1.5 rounded-md border border-line bg-paper px-2 py-1.5 font-mono text-sm text-ink outline-none focus:border-accent dark:bg-elev dark:text-white"
              aria-label="Loop duration"
            >
              {spec.durations.map((d) => (
                <option key={d} value={d}>
                  {d}s
                </option>
              ))}
            </select>
          </label>
        </div>
        <p className="mt-4 text-[14px] leading-relaxed text-ink-2 dark:text-zinc-400">
          The panel above is the selected film&rsquo;s composition running live — every value derives from a fixed seed,
          so the same inputs always produce the same frames. Type a wordmark, pick the accent and ink, set the loop:
          you are directing. Copy the link to share your exact cut.
        </p>
      </figcaption>
    </figure>
  );
}
