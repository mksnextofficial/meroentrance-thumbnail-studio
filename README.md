# MeroEntrance Thumbnail Studio

A self-contained starting project for MeroEntrance **school course** thumbnails and subject images. It includes separately organized school course, engineering and higher-secondary subject images, preparation artwork, original brand/icon variants, a browser-based school-course thumbnail maker, and examples. See [ASSET-GUIDE.md](ASSET-GUIDE.md) for the distinct category, course and icon sources and their limitations. The visual layout is a new export-friendly adaptation of the website course-cover system, not a pixel-identical copy of the website or an approved design for nursery videos. No AI account or API key is needed.

## Run on any computer

Install Python 3 and use a current Chrome browser. Download or clone this repository, open a terminal in this folder, and run:

```sh
python3 -m http.server 8000
```

Open http://localhost:8000/ . On Windows, `py -m http.server 8000` may be used. Select an artwork, enter class and title (use a newline to split lines), select the format, and choose Download PNG. Check spelling, displayed text, crop, and image-to-topic match. For a subject image without text, use the files under `assets/subjects/` directly. The full original brand mark is in `assets/logo/`; do not redraw or distort it.

## Examples and assets

`examples/` contains ready-made sample thumbnails and `examples/README.md` lists their inputs. `assets/subjects/` holds the production JPEG backgrounds; `assets/fonts/` contains local fonts to avoid relying on installed fonts. See the [font guide](assets/fonts/README.md) for suggested Nepali and English pairings and licenses. `assets/subject-prompts-original.json` records historical image-generation prompts; original absolute `source` paths in that file are historical, not portable. New AI-generated images will differ. This project does not include the original generated high-resolution source images.

For repeatability use the same files, inputs, browser and version. Browser font rendering can vary across platforms: retain the exported PNG and compare SHA-256 hashes if exact bytes matter. Review Nepali shaping in the actual preview. This maker does not upload or publish anything.

The illustration assets and source inspiration come from the MeroEntrance website repository (`web/assets/img/subjects`, `web/assets/js/course-art.js`, `web/assets/css/school.css`). Preserve the supplied assets and verify usage rights before external distribution. The exported composition is not the original HTML website layout; the website has a 16:9 artwork area plus a separate format band.

Category thumbnails, course covers and icons have distinct roles. The current maker exports school course covers only. The original category card implementation and schema are included as references; remote category thumbnail files have not been identified or bundled.

## Lesson video thumbnails

Open `video-thumbnails/` for a separate draft maker, an actual Nursery ABC pilot frame, and video-specific instructions. See `video-thumbnails/README.md` for source and review limitations.
