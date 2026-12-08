# Video lesson thumbnails

For the class-wise production and review process, see [Class 1–10 lesson thumbnail workflow](CLASS-1-10-WORKFLOW.md).

For an AI agent, use the [image-generation handoff](AGENT-IMAGEGEN-HANDOFF.md), which includes actual historical contact-sheet references, a reusable prompt and logo instructions.

For topic-specific creative directions and avoiding repetitive batches, see [design variety](DESIGN-VARIETY.md).

This section is separate from course covers, category cards and icons. It makes draft thumbnails from a still image or frame of the actual lesson. It does not extract a frame from video automatically or create AI artwork.

Run the local server as described in the root README; open `/video-thumbnails/`. Select a PNG, JPEG or WebP frame; choose landscape 1280×720 or portrait 720×1280; add a short lesson label and title; download the PNG. Everything stays local. For a video frame, an installed FFmpeg can extract one, for example:

```sh
ffmpeg -ss 2 -i lesson.mp4 -frames:v 1 lesson-frame.png
```

`assets/nursery-abc-frame.png` is a frame at 2 seconds from the existing local Nursery ABC pilot, `Nursery/pilot-ABC/nursery-abc-pilot.mp4`. It is an example input, not a pre-existing approved video thumbnail. The pilot has not received complete audio and educational QA. The included logo is the original brand artwork. Check the scene and title against the lesson, English/Nepali spelling, claims and educational diagrams; review at thumbnail size and inspect portrait cropping. Preserve the finished exported PNG for exact reproduction. This layout is a new draft; no verified original MeroEntrance video-thumbnail template was available locally. Do not claim it recreates the missing previous collection.

The previous Class 1–10 video-thumbnail audit found examples with incorrect math diagrams, grammar and approximate AI-drawn logos. Those audit observations are not a comprehensive review. The cited original folder was unavailable at the time of this handoff. Use teacher review and the original logo when creating new images.
