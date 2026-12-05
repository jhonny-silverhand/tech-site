import type { Metadata } from 'next';
import { MotionFilmCard } from '@/components/MotionFilmCard';
import { MotionLiveStudio } from '@/components/MotionLiveStudio';

export const metadata: Metadata = {
  title: 'Motion Studio',
  description:
    'Short tech//site brand films — rendered frame by frame from deterministic HTML compositions, plus one running live in your browser that you can direct.',
};

export default function MotionStudioPage() {
  return (
    <div className="mx-auto max-w-6xl px-4 py-12 sm:px-6">
      <header>
        <p className="eyebrow">motion studio · openmotion method</p>
        <h1 className="t-page mt-2 text-4xl sm:text-5xl">
          How <span className="font-pixel text-[0.82em]">tech//site</span> moves
        </h1>
        <p className="t-dek mt-4 max-w-2xl text-[21px] text-muted dark:text-zinc-400">
          Three short brand films, every frame computed — no stock footage, no runtime video calls. The fourth panel is
          not a video at all: it is a composition running live in your browser, and you can direct it.
        </p>
      </header>

      <section aria-label="Films" className="mt-10 grid gap-6 md:grid-cols-2">
        <MotionFilmCard
          index="01"
          title="Assembly"
          caption="The wordmark builds itself from pixel blocks sampled off the Pixels typeface — every // span lit in the accent. Whatever wordmark you feed it, the blocks always land on the grid."
          meta="6 s · 24 fps · 490 blocks"
          src="/media/motion/assembly"
          poster="/media/motion/assembly-poster.jpg"
          alt="The tech//site wordmark assembled from glowing pixel blocks"
        />
        <MotionFilmCard
          index="02"
          title="Constellation"
          caption="The ten publication topics as a linked constellation — each node in its niche color, edges drawn to nearest neighbors, labels in mono. The core in the center is the site itself."
          meta="8 s · 24 fps · 10 nodes"
          src="/media/motion/constellation"
          poster="/media/motion/constellation-poster.jpg"
          alt="Ten colored topic nodes linked into a constellation around a bright core"
        />
        <div className="md:col-span-2">
          <MotionFilmCard
            index="03"
            title="Aurora"
            caption="Two accent sweeps travel a twinkling dot lattice — the texture loop of the brand, quiet enough to sit behind anything."
            meta="6 s · 24 fps · 299 dots"
            src="/media/motion/aurora"
            poster="/media/motion/aurora-poster.jpg"
            alt="Two diagonal light sweeps crossing a fine field of twinkling dots"
          />
        </div>
      </section>

      <section aria-label="Live composition" className="mt-12">
        <div className="mb-5">
          <p className="eyebrow">04 · live · the director&rsquo;s cut</p>
          <h2 className="t-section mt-1 text-[22px] sm:text-2xl">Not a video — running right now</h2>
        </div>
        <MotionLiveStudio />
      </section>

      <section className="mt-12 rounded-xl border border-line bg-paper-2 p-6 dark:bg-void sm:p-8">
        <p className="eyebrow">the method</p>
        <h2 className="t-section mt-1 text-[22px] sm:text-2xl">Deterministic film, frame by frame</h2>
        <p className="mt-3 max-w-3xl text-[15px] leading-relaxed text-ink-2 dark:text-zinc-400">
          Every film here was authored the{' '}
          <a
            href="https://github.com/nexu-io/openmotion"
            target="_blank"
            rel="noopener noreferrer"
            className="font-medium text-accentink underline underline-offset-4 hover:text-ink dark:hover:text-white"
          >
            OpenMotion
          </a>{' '}
          way: a deterministic HTML composition on a fixed canvas, a written creative spec, a preset of record, and a
          headless-browser render — Chromium seeks the composition frame by frame at 24 fps, ffmpeg encodes the loop.
          Same seed, same frames, every time. The compositions, specs, presets and raw renders live in{' '}
          <code className="rounded bg-paper px-1.5 py-0.5 font-mono text-[13px] dark:bg-elev">motion/studio/</code> in
          the repository — every film is a re-render away from a new wordmark, a new accent, a new duration.
        </p>
        <p className="mt-4 flex flex-wrap gap-2">
          <span className="chip">seed 20261205</span>
          <span className="chip">canvas 1280×720</span>
          <span className="chip">h.264 + vp9</span>
          <span className="chip">seamless loops</span>
        </p>
      </section>
    </div>
  );
}
