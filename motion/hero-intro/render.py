#!/usr/bin/env python3
"""Render the tech//site hero-intro film (motion/hero-intro).

OpenMotion-style production: the composition (composition/index.html) is a
deterministic, seekable HTML canvas at 1920x1080. This script drives headless
Chromium frame-by-frame through window.__seek(t), captures each frame, and
encodes the loop with ffmpeg:

  outputs -> ../../website/public/media/hero-intro.mp4    (H.264, all browsers)
             ../../website/public/media/hero-intro.webm   (VP9, smaller)
             ../../website/public/media/hero-intro-poster.jpg

Usage:  python3 render.py            # full render
        python3 render.py --poster   # poster frame only
Requires: playwright (Chromium), ffmpeg.

Because every beat is either a one-shot envelope inside [0, T) or a sinusoid
with an integer number of cycles per loop, frame 0 and frame N are pixel-identical
and the encoded file loops seamlessly.
"""
import argparse
import pathlib
import shutil
import subprocess
import sys

from playwright.sync_api import sync_playwright

ROOT = pathlib.Path(__file__).resolve().parent
COMP = ROOT / 'composition' / 'index.html'
MEDIA = ROOT / '..' / '..' / 'website' / 'public' / 'media'
FRAMES = pathlib.Path('/tmp/hero-intro-frames')

FPS = 24


def capture(frames: list[float], out_dir: pathlib.Path, quality: int = 92) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    with sync_playwright() as p:
        browser = p.chromium.launch(args=['--force-color-profile=srgb'])
        page = browser.new_page(viewport={'width': 1920, 'height': 1080}, device_scale_factor=1)
        page.goto(COMP.as_uri() + '?render=1')
        page.wait_for_function('window.__ready === true')
        for i, t in enumerate(frames):
            page.evaluate('t => window.__seek(t)', t)
            page.screenshot(path=str(out_dir / f'f{i:04d}.jpg'), type='jpeg', quality=quality)
            if (i + 1) % 48 == 0:
                print(f'  captured {i + 1}/{len(frames)} frames', flush=True)
        browser.close()


def poster(when: float) -> None:
    """Single frame -> hero-intro-poster.jpg (used as the <video> poster)."""
    capture([when], FRAMES)
    src = FRAMES / 'f0000.jpg'
    MEDIA.mkdir(parents=True, exist_ok=True)
    shutil.copy(src, MEDIA / 'hero-intro-poster.jpg')
    print('poster ->', MEDIA / 'hero-intro-poster.jpg')


def encode() -> None:
    MEDIA.mkdir(parents=True, exist_ok=True)
    mp4 = MEDIA / 'hero-intro.mp4'
    webm = MEDIA / 'hero-intro.webm'
    subprocess.run([
        'ffmpeg', '-y', '-loglevel', 'error',
        '-framerate', str(FPS), '-i', str(FRAMES / 'f%04d.jpg'),
        '-c:v', 'libx264', '-pix_fmt', 'yuv420p', '-crf', '23', '-preset', 'slow',
        '-profile:v', 'high', '-movflags', '+faststart',
        str(mp4),
    ], check=True)
    subprocess.run([
        'ffmpeg', '-y', '-loglevel', 'error',
        '-framerate', str(FPS), '-i', str(FRAMES / 'f%04d.jpg'),
        '-c:v', 'libvpx-vp9', '-crf', '34', '-b:v', '0', '-row-mt', '1',
        '-deadline', 'good', '-cpu-used', '2', '-pix_fmt', 'yuv420p',
        str(webm),
    ], check=True)
    for f in (mp4, webm):
        probe = subprocess.run(
            ['ffprobe', '-v', 'error', '-show_entries', 'format=duration,size',
             '-of', 'default=nw=1', str(f)],
            capture_output=True, text=True, check=True).stdout.strip()
        print(f'{f.name}: {probe}')


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument('--poster', action='store_true', help='regenerate poster frame only')
    ap.add_argument('--poster-at', type=float, default=6.15, help='poster timestamp (s)')
    ap.add_argument('--duration', type=float, default=None,
                    help='loop duration override (must match the composition)')
    args = ap.parse_args()

    if not shutil.which('ffmpeg'):
        sys.exit('ffmpeg not found in PATH')

    if args.poster:
        poster(args.poster_at)
        return

    duration = args.duration or 12.0
    n = int(round(duration * FPS))
    frames = [i / FPS for i in range(n)]  # t in [0, T): last frame omitted == frame 0
    print(f'rendering {n} frames @ {FPS} fps ({duration}s loop)')
    capture(frames, FRAMES)
    encode()
    print('done')


if __name__ == '__main__':
    main()
