# Class 1–10 lesson thumbnail workflow

This is a practical workflow for making MeroEntrance lesson thumbnails, based on available production logs and review notes. The earlier collection's full-resolution files were unavailable; metadata for 24 contact-sheet previews and six surviving historical prompts were recovered later in `style-reference/sample-index.json`. This is not a verified reconstruction of the complete collection's exact recipe. The maker in this repository is a new, frame-based draft; it does not generate AI illustrations.

## Prepare each lesson

1. Identify the actual video, class, subject, topic and language. Use a representative frame or lesson-specific artwork. Check its content against the video.
2. Use the original MeroEntrance logo included in this project. Keep it clear, legible and undistorted; do not substitute Mero.School branding or an AI-drawn approximation.
3. For a landscape video, start with the maker's 1280 × 720 landscape option. For a Short, use its 720 × 1280 portrait option and check the crop. Confirm the destination platform's current requirements before publishing.
4. Keep the headline short, accurate and readable at a small size. Use Nepali when appropriate to the lesson, and check spelling and character shaping. Use navy, yellow and blue in keeping with the MeroEntrance brand while varying compositions and imagery to suit each topic.

## Make and save

Start the local server described in the [main README](../README.md), open `/video-thumbnails/`, select the lesson frame, enter the title and label, choose the format and download the PNG. The [video maker instructions](README.md) explain how to extract a frame with FFmpeg. If new AI artwork is desired, create it separately from a lesson-specific brief; add the supplied logo as a separate asset rather than relying on a model to redraw it. The project does not include an AI generation service. The recovered sample prompts are available in `style-reference/sample-index.json`.

Organize exports by class, subject, format and chapter, with a filename corresponding to the video. Preserve the video and finished PNG. The earlier production logs used a video destination and thumbnail path for each entry, recorded generation time and marked outputs unreviewed. A new production manifest can use the same fields, but should also track the source asset, reviewer, review date and approval status. Do not treat a saved file or a log entry as approval.

## Review before use

- Inspect the image at thumbnail size and full size; check logo, spelling, contrast, crop and topic relevance.
- Verify every educational claim, diagram, number and example against the lesson; obtain a subject or language teacher's review where appropriate.
- Check that the file decodes, matches the intended orientation and is paired with the correct video. A mechanical image check does not establish educational or visual accuracy.
- Keep drafts unreviewed until a person approves them. Do not upload or publish without the appropriate authorization.

An earlier small sample review found incorrect fraction shading, questionable Nepali grammar, an English question wording error and approximate AI-drawn logos. It also noted repeated visual compositions. These findings are examples of what to check, not an assessment of every thumbnail in the prior collection.
