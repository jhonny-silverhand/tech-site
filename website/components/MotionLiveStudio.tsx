'use client';

import { useEffect, useState } from 'react';

/**
 * MotionLiveStudio — the live, remixable film panel on /motion.
 *
 * This is not a video file: it is the "assembly" composition itself
 * (served from /media/motion/live/assembly.html) running its wall-clock
 * preview inside an iframe. The controls rebuild the iframe URL with the
 * composition variables (?wordmark= ?accent= ?duration=) — the same
 * OpenMotion convention the offline renderer uses, so visitors direct their
 * own cut of the film. prefers-reduced-motion gets the still poster instead
 * of an always-animating canvas.
 */
const DEFAULTS = { wordmark: 'tech//site', accent: '#7aa2ff', duration: '6' };
const DURATIONS = ['4', '6', '8', '10'];

export function MotionLiveStudio() {
  const [wordmark, setWordmark] = useState(DEFAULTS.wordmark);
  const [accent, setAccent] = useState(DEFAULTS.accent);
  const [duration, setDuration] = useState(DEFAULTS.duration);
  const [committed, setCommitted] = useState(DEFAULTS);
  const [reduced, setReduced] = useState(false);

  /* commit control changes debounced — typing reloads the iframe once */
  useEffect(() => {
    const id = window.setTimeout(
      () => setCommitted({ wordmark, accent, duration }),
      350,
    );
    return () => window.clearTimeout(id);
  }, [wordmark, accent, duration]);

  useEffect(() => {
    const query = window.matchMedia('(prefers-reduced-motion: reduce)');
    const apply = () => setReduced(query.matches);
    apply();
    query.addEventListener('change', apply);
    return () => query.removeEventListener('change', apply);
  }, []);

  const params = new URLSearchParams({
    wordmark: committed.wordmark,
    accent: committed.accent,
    duration: committed.duration,
  });
  const src = `/media/motion/live/assembly.html?${params.toString()}`;

  return (
    <figure className="card overflow-hidden">
      <div className="relative aspect-video bg-[#0b0e17]">
        {reduced ? (
          // eslint-disable-next-line @next/next/no-img-element -- poster frame, static file
          <img
            src="/media/motion/assembly-poster.jpg"
            alt="Still poster of the assembly film — the tech//site wordmark in pixel blocks"
            className="absolute inset-0 h-full w-full object-cover"
          />
        ) : (
          <iframe
            key={src}
            src={src}
            title="Live assembly composition — the tech//site wordmark film, rendered in your browser"
            className="absolute inset-0 h-full w-full border-0"
            loading="lazy"
          />
        )}
      </div>
      <figcaption className="p-5">
        <div className="flex flex-wrap items-end gap-x-6 gap-y-4">
          <label className="min-w-0 flex-1 basis-48">
            <span className="eyebrow block">wordmark</span>
            <input
              type="text"
              value={wordmark}
              maxLength={14}
              spellCheck={false}
              onChange={(e) => setWordmark(e.target.value)}
              className="mt-1.5 w-full rounded-md border border-line bg-paper px-3 py-1.5 font-mono text-sm text-ink outline-none transition-colors placeholder:text-faint focus:border-accent dark:bg-elev dark:text-white dark:placeholder:text-zinc-500"
              placeholder="tech//site"
            />
          </label>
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
            <span className="eyebrow block">loop</span>
            <select
              value={duration}
              onChange={(e) => setDuration(e.target.value)}
              className="mt-1.5 rounded-md border border-line bg-paper px-2 py-1.5 font-mono text-sm text-ink outline-none focus:border-accent dark:bg-elev dark:text-white"
              aria-label="Loop duration"
            >
              {DURATIONS.map((d) => (
                <option key={d} value={d}>
                  {d}s
                </option>
              ))}
            </select>
          </label>
          <button
            type="button"
            onClick={() => {
              setWordmark(DEFAULTS.wordmark);
              setAccent(DEFAULTS.accent);
              setDuration(DEFAULTS.duration);
            }}
            className="rounded-md border border-line px-3 py-1.5 font-mono text-xs text-ink-2 transition-colors hover:border-line-strong hover:text-ink dark:text-zinc-400 dark:hover:text-white"
          >
            reset
          </button>
        </div>
        <p className="mt-4 text-[14px] leading-relaxed text-ink-2 dark:text-zinc-400">
          The panel above is the film&rsquo;s composition running live — every value derives from a fixed seed, so the same
          inputs always produce the same frames. Change the wordmark, pick an accent, set the loop: you are directing.
        </p>
      </figcaption>
    </figure>
  );
}
