#!/usr/bin/env python3
"""Render the tech//site motion-studio films (motion/studio).

OpenMotion-style production: every film is a deterministic, seekable HTML
composition (composition/*.html). This script drives headless Chromium
frame-by-frame through window.__seek(t), captures each frame, and encodes
with ffmpeg:

  outputs -> renders/                                (raw copies, committed)
             ../../website/public/media/motion/       (the files the site serves)
             ../../website/public/media/motion/live/  (the assembly composition
                                                       served as a live,
                                                       remixable iframe)

Usage:  python3 render.py                 # all films: mp4 + webm + posters + live sync
        python3 render.py aurora         # just the named film(s)
        python3 render.py --poster-only   # poster frames only
        python3 render.py --live-only     # re-sync the live composition only
Requires: playwright (Chromium), ffmpeg.

Because every beat is either a one-shot envelope inside [0, T) or a sinusoid
with a whole number of cycles per loop, frame 0 and frame N are pixel-identical
and every encoded file loops seamlessly.
"""
import argparse
import pathlib
import shutil
import subprocess
import sys

from playwright.sync_api import sync_playwright

ROOT = pathlib.Path(__file__).resolve().parent
COMP = ROOT / 'composition'
RENDERS = ROOT / 'renders'
MEDIA = ROOT.parent.parent / 'website' / 'public' / 'media' / 'motion'
FRAMES = pathlib.Path('/tmp/studio-frames')

FPS = 24
W, H = 1280, 720

# film -> (loop duration s, poster timestamp s)
FILMS = {
    'assembly': (6.0, 3.4),
    'constellation': (8.0, 4.6),
    'aurora': (6.0, 1.7),
}


def capture(name: str, frames: list[float]) -> pathlib.Path:
    out_dir = FRAMES / name
    out_dir.mkdir(parents=True, exist_ok=True)
    with sync_playwright() as p:
        browser = p.chromium.launch(args=['--force-color-profile=srgb'])
        page = browser.new_page(viewport={'width': W, 'height': H}, device_scale_factor=1)
        page.goto((COMP / f'{name}.html').as_uri() + '?render=1')
        page.wait_for_function('window.__ready === true')
        for i, t in enumerate(frames):
            page.evaluate('t => window.__seek(t)', t)
            page.screenshot(path=str(out_dir / f'f{i:04d}.jpg'), type='jpeg', quality=92)
            if (i + 1) % 48 == 0:
                print(f'  [{name}] captured {i + 1}/{len(frames)} frames', flush=True)
        browser.close()
    return out_dir


def poster(name: str, when: float) -> None:
    out_dir = capture(name, [when])
    src = out_dir / 'f0000.jpg'
    for dest in (RENDERS, MEDIA):
        dest.mkdir(parents=True, exist_ok=True)
        shutil.copy(src, dest / f'{name}-poster.jpg')
    print(f'  [{name}] poster -> renders/{name}-poster.jpg + public/media/motion/')


def encode(name: str) -> None:
    frames_dir = FRAMES / name
    RENDERS.mkdir(parents=True, exist_ok=True)
    MEDIA.mkdir(parents=True, exist_ok=True)
    mp4 = RENDERS / f'{name}.mp4'
    webm = RENDERS / f'{name}.webm'
    subprocess.run([
        'ffmpeg', '-y', '-loglevel', 'error',
        '-framerate', str(FPS), '-i', str(frames_dir / 'f%04d.jpg'),
        '-c:v', 'libx264', '-pix_fmt', 'yuv420p', '-crf', '22', '-preset', 'slow',
        '-profile:v', 'high', '-movflags', '+faststart',
        str(mp4),
    ], check=True)
    subprocess.run([
        'ffmpeg', '-y', '-loglevel', 'error',
        '-framerate', str(FPS), '-i', str(frames_dir / 'f%04d.jpg'),
        '-c:v', 'libvpx-vp9', '-crf', '33', '-b:v', '0', '-row-mt', '1',
        '-deadline', 'good', '-cpu-used', '2', '-pix_fmt', 'yuv420p',
        str(webm),
    ], check=True)
    for f in (mp4, webm, RENDERS / f'{name}-poster.jpg'):
        shutil.copy(f, MEDIA / f.name)
    for f in (mp4, webm):
        probe = subprocess.run(
            ['ffprobe', '-v', 'error', '-show_entries', 'format=duration,size',
             '-of', 'default=nw=1', str(f)],
            capture_output=True, text=True, check=True).stdout.strip()
        print(f'  [{name}] {f.name}: {probe}')


def sync_live() -> None:
    """Serve every composition live — the /motion console directs any film."""
    live = MEDIA / 'live'
    (live / 'assets' / 'fonts').mkdir(parents=True, exist_ok=True)
    for name in FILMS:
        shutil.copy(COMP / f'{name}.html', live / f'{name}.html')
    for font in (COMP / 'assets' / 'fonts').iterdir():
        shutil.copy(font, live / 'assets' / 'fonts' / font.name)
    print(f'  live compositions ({", ".join(FILMS)}) -> public/media/motion/live/')


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('names', nargs='*', choices=[[], *FILMS.keys()],
                    help='film(s) to render (default: all)')
    ap.add_argument('--poster-only', action='store_true', help='poster frames only')
    ap.add_argument('--live-only', action='store_true', help='re-sync the live composition only')
    args = ap.parse_args()

    if not shutil.which('ffmpeg'):
        sys.exit('ffmpeg not found in PATH')

    if args.live_only:
        sync_live()
        return

    names = [n for n in args.names if n] or list(FILMS)
    for name in names:
        duration, poster_at = FILMS[name]
        if args.poster_only:
            print(f'{name}: poster only')
            poster(name, poster_at)
            continue
        n = int(round(duration * FPS))
        frames = [i / FPS for i in range(n)]  # t in [0, T): last frame omitted == frame 0
        print(f'{name}: rendering {n} frames @ {FPS} fps ({duration}s loop)')
        capture(name, frames)
        poster(name, poster_at)
        encode(name)
    sync_live()
    print('done')


if __name__ == '__main__':
    main()
