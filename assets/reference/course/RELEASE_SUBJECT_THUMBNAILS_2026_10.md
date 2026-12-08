# Subject thumbnails — 11 October 2026

The course catalogue, saved-course cards and course-detail preview now share nine original subject illustrations. The 140 published courses reuse subject art while rendering their own class and format as live text. Mero School's consistent cover layout was the reference; its assets were not copied.

Full lessons use a navy band and landscape play icon. Nepali shorts use a gold band, portrait play icon and prominent ने marker. English shorts use a cyan band, portrait play icon and EN marker. Labels and shapes supplement colour, including for learners who cannot distinguish the colours. Unknown formats retain a neutral mixed-video label rather than being mislabelled English full lessons.

Original art was created using built-in image_gen. Prompts and local original-image provenance are in `web/design/subject-thumbnails/prompts.json`; production JPEGs are in `web/assets/img/subjects/` (nine 960px images, approximately 444 KiB total). Type remains HTML so class, format, English and Nepali labels stay sharp and editable. The helper is `web/assets/js/course-art.js`.

Validation: all 78 web tests, the 11 content/logic checks, regression and catalogue-loader checks passed. Local desktop catalogue and 390px mobile view verified against the published catalogue; all three Mathematics formats loaded their artwork, with no horizontal overflow. Course links retain existing destinations. No catalogue records, lessons or access permissions were changed. This release targets the website; it does not rebuild the native Android app.

Production deployment: `dpl_HFBsdV2DZ1FzvMyFQGGKSPVqnMmR`, aliased to https://meroentrance.com. Catalogue coverage check: 56 full-length courses, 48 Nepali-short courses and 36 English-short courses, all mapped to available original artwork.

Owner typography refinement: enlarged class labels from 3cqw to 4.6cqw with heavier weight, and subject headings from 6cqw to 7.2cqw (with matching Nepali and long-title sizing). Adjusted title placement and width to preserve artwork space. Verified all Class 9 subject headings at desktop and 390px mobile: no title clipping or horizontal overflow. CSS asset version advanced to art2.
