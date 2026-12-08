# Thumbnail font guide

These are options for creating editable thumbnail text. They are recommendations for new designs, not verified identities of the fonts rendered in the historical AI-generated samples. Use an editor or compositor with proper Devanagari shaping. Image-generation models may not apply a specified font or spell text correctly: generate artwork with space for text and add the exact text afterwards when necessary.

| File | Family and suggested use |
| --- | --- |
| `baloo2-variable.ttf` | **Baloo 2**: rounded, friendly large headlines in Nepali or English, especially for younger classes. Try weight 700–800. |
| `noto-sans-devanagari-variable.ttf` | **Noto Sans Devanagari**: clear Nepali titles and smaller labels. Try weight 700 for headings and 500–600 for labels; pair with Plus Jakarta Sans for English. |
| `mukta-bold.ttf` | **Mukta Bold**: strong, legible Nepali and English titles. This is the current video-thumbnail maker's font. |
| `heading.ttf` | **Plus Jakarta Sans Bold**: clean English headlines and class badges. Use a Devanagari font for Nepali. |
| `jakarta-variable.woff2` | **Plus Jakarta Sans** variable webfont: English labels and browser UI; the existing course-cover maker loads it as Jakarta. |

Select at most two families for a single thumbnail, maintain strong contrast and check text at small size. Keep matras, conjuncts and line spacing clear; verify actual Nepali rendering in the chosen software and exported image. Variable-font weight and width controls require software support; if unavailable, use Mukta Bold or the included static Plus Jakarta Sans Bold. If a rendering problem occurs, switch fonts and verify the final output.

## Source and licensing

Baloo 2 and Noto Sans Devanagari were added from the official Google Fonts repository. Their copyright and SIL Open Font License 1.1 texts are in `licenses/`, alongside the corresponding upstream licenses for the existing Mukta and Plus Jakarta Sans families. Retain those notices when redistributing the font files. See [Baloo 2 source](https://github.com/google/fonts/tree/main/ofl/baloo2), [Noto Sans Devanagari source](https://github.com/google/fonts/tree/main/ofl/notosansdevanagari), [Mukta source](https://github.com/google/fonts/tree/main/ofl/mukta), and [Plus Jakarta Sans source](https://github.com/google/fonts/tree/main/ofl/plusjakartasans).
