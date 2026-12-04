'use client';

import { useEffect, useRef } from 'react';

/**
 * HeroBackdropVideo — the homepage hero background film.
 *
 * Source: motion/hero-intro (an OpenMotion-style project: deterministic HTML
 * composition + MOTION_DESIGN.md + render.py → /media/hero-intro.{webm,mp4}).
 * One dark film serves both skins: theme scrims over the exact hero section
 * backgrounds (light #ffffff, dark #09090B — Tailwind `void`) blend it in and
 * keep the hero copy readable. Reduced-motion users get the still poster.
 */
export function HeroBackdropVideo() {
  const ref = useRef<HTMLVideoElement>(null);

  useEffect(() => {
    const video = ref.current;
    if (!video) return;
    const query = window.matchMedia('(prefers-reduced-motion: reduce)');
    if (query.matches) {
      video.pause();
      video.removeAttribute('autoplay');
    }
  }, []);

  return (
    <div aria-hidden className="pointer-events-none absolute inset-0 overflow-hidden">
      <video
        ref={ref}
        className="h-full w-full object-cover opacity-[0.46] dark:opacity-[0.62]"
        muted
        loop
        playsInline
        autoPlay
        preload="metadata"
        poster="/media/hero-intro-poster.jpg"
      >
        <source src="/media/hero-intro.webm" type="video/webm" />
        <source src="/media/hero-intro.mp4" type="video/mp4" />
      </video>
      {/* vertical scrim — fades the film into the section background top and bottom */}
      <div className="absolute inset-0 bg-gradient-to-b from-[#ffffffd6] via-[#ffffff80] to-[#ffffffb8] dark:from-[#09090bad] dark:via-[#09090b3d] dark:to-[#09090b94]" />
      {/* left scrim — protects the headline column */}
      <div className="absolute inset-y-0 left-0 w-3/5 bg-gradient-to-r from-[#ffffffa8] to-transparent dark:from-[#09090b80]" />
    </div>
  );
}
