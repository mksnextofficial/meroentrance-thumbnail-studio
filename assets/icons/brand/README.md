# MeroEntrance logo pack

Five existing brand forms, copied byte-for-byte from the project on 28 October 2026. These are original raster assets, not newly redesigned logos. Production and store listings are unchanged.

- **Full horizontal logo** — `files/01-full-logo-transparent.png` (2172 × 724). Website headers, documents and presentations; best on a light background.
- **Large symbol on white** — `files/02-symbol-light-background.png` (1254 × 1254). Social profiles and light-background layouts.
- **Transparent symbol** — `files/03-symbol-transparent.png` (192 × 192). Small UI marks; original is 192 × 192, so avoid enlarging for print.
- **White and gold badge** — `files/04-badge-dark-background.png` (256 × 256). Dark backgrounds and TV branding; original is 256 × 256.
- **App icon** — `files/05-app-icon-1024.png` (1024 × 1024). Existing 1024 × 1024 app icon artwork.

## Use

Keep the aspect ratio intact and leave clear space around the mark. The horizontal wordmark uses lowercase “meroentrance” as in the supplied original. Do not confuse the dark TV badge with the platform app-icon file. Transparent files contain a real alpha channel. White-background and app-icon files are opaque.

No SVG/vector master was available among these selected source files; do not describe PNGs embedded inside SVG as vector artwork. For large-format print, commission a faithful vector master before scaling the small symbol/badge. Manifest records source locations and checksums. Rebuild using `python3 package.py` (Pillow required).
