# MeroEntrance asset types

These are separate purposes. Reuse the exact existing asset and source for the target surface; do not assume an artwork for a course is also its category thumbnail.

## Course and subject covers

`assets/subjects/` holds the nine existing school subject backgrounds. `assets/images/engineering-subjects/` and `assets/images/higher-secondary-subjects/` hold existing website subject images. File numbers are identifiers, not topic names: use the original application's catalogue to match them. `assets/reference/course/` contains the original school renderer, CSS and release record; those reference files depend on the original web app and are not a standalone maker. The root studio currently exports an adapted **school course cover** only. The `examples/` PNG files are sample school course covers.

## Category

A category groups courses; it has its own `thumbnail_url`. In the checked-in mobile implementation, an HTTPS category thumbnail is shown inside a circular avatar; when absent it displays a gold engineering or school Material icon on a navy circle. The original implementation and schema are preserved in `assets/reference/category/`. No remote category images are bundled here because their actual source was not verified. The checked-in category implementation is a reference, not a standalone Flutter project; reproduce it in the original app or preserve the exact original category thumbnail file and URL mapping. School class-selection cards are a different design, documented in the included class-art release note.

## Icons and logos

`assets/icons/brand/` holds five distinct original brand variants and the source brand guide and checksum manifest. `assets/icons/` also contains website favicon and icon files. The brand pack's absolute paths refer to the original computer; the `files/` path in the copied manifest means the PNG files beside the manifest here. Preserve aspect ratio, transparency and exact colours; do not enlarge the small 192 px and 256 px variants for high-resolution output. Other app interface icons may be provided by Flutter/Material and are not all included as image files. Do not substitute the logo or a course cover for a category icon.

## Other preparation images

`assets/images/preparation/` contains the original chapter and preparation artwork together with its prompt text. These are preparation assets, not validated category thumbnails. Prompt generation cannot recreate a particular image exactly; transfer the original files for identical assets.

For a concrete school class-category example, open `examples/category-class-card.html` through the local server. Its layout follows the website's class-card styling in `assets/reference/category/journey.css`; the example is a reference, not the engineering category avatar or a PNG export. The original mapping in the website uses the Math background for Class 2.
