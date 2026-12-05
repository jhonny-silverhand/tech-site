'use client';

import { useEffect, useRef, useState } from 'react';

/**
 * MotionFilmCard — one gallery film in the /motion studio.
 *
 * Films are static assets (webm + mp4 + poster) rendered offline from the
 * deterministic compositions in motion/studio. Playback is viewport-gated:
 * IntersectionObserver plays a film when ≥50% of it is visible and pauses it
 * when it scrolls away, so three looping videos never decode off-screen.
 * prefers-reduced-motion swaps the video for its still poster — no autoplay.
 */
export function MotionFilmCard({
  index,
  title,
  caption,
  meta,
  src,
  poster,
  alt,
  className,
}: {
  index: string;
  title: string;
  caption: string;
  meta: string;
  src: string;
  poster: string;
  alt: string;
  className?: string;
}) {
  const ref = useRef<HTMLVideoElement>(null);
  const [reduced, setReduced] = useState(false);

  useEffect(() => {
    const query = window.matchMedia('(prefers-reduced-motion: reduce)');
    const apply = () => {
      setReduced(query.matches);
      if (query.matches) ref.current?.pause();
    };
    apply();
    query.addEventListener('change', apply);
    return () => query.removeEventListener('change', apply);
  }, []);

  useEffect(() => {
    if (reduced) return;
    const video = ref.current;
    if (!video) return;
    const io = new IntersectionObserver(
      (entries) => {
        for (const entry of entries) {
          if (entry.isIntersecting) void video.play().catch(() => {});
          else video.pause();
        }
      },
      { threshold: 0.5 },
    );
    io.observe(video);
    return () => io.disconnect();
  }, [reduced]);

  return (
    <figure className={`card overflow-hidden ${className ?? ''}`}>
      {reduced ? (
        // eslint-disable-next-line @next/next/no-img-element -- poster frame, static file
        <img src={poster} alt={alt} className="aspect-video w-full object-cover" />
      ) : (
        <video
          ref={ref}
          className="aspect-video w-full object-cover"
          aria-label={alt}
          muted
          loop
          playsInline
          preload="metadata"
          poster={poster}
        >
          <source src={`${src}.webm`} type="video/webm" />
          <source src={`${src}.mp4`} type="video/mp4" />
        </video>
      )}
      <figcaption className="p-5">
        <p className="eyebrow">
          {index} · {meta}
        </p>
        <h3 className="t-section mt-1.5 text-lg">{title}</h3>
        <p className="mt-2 text-[14px] leading-relaxed text-ink-2 dark:text-zinc-400">{caption}</p>
      </figcaption>
    </figure>
  );
}
