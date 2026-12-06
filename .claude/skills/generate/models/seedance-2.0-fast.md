# Seedance 2.0 Fast

Reference to video. Feed it up to 9 images and it animates them.

| Field | Value |
|---|---|
| Model ID | `bytedance/seedance-2.0/fast/reference-to-video` |
| Provider | fal.ai |
| Method | Sync (instant reply) |
| Type | Video |
| API key | `.env` -> `FAL_KEY` |
| Docs | https://fal.ai/models/bytedance/seedance-2.0/fast/reference-to-video |
| Cost | ≈ $0.24 per second at 720p → a 5s clip is ≈ $1.21 |

## Endpoint

```
POST https://fal.run/bytedance/seedance-2.0/fast/reference-to-video
```

```
Authorization: Key {FAL_KEY}
```

## Request format

```json
{
  "prompt": "how the references should animate",
  "reference_image_urls": [
    "https://... up to 9 reference image URLs, from refs/ uploaded or already public"
  ],
  "resolution": "720p",
  "duration": 5
}
```

Reference images must be reachable URLs — if they're local files in
`~/generations/refs/`, upload them first (Kie AI's upload endpoint
works for this, or any object storage already in use) rather than
describing them in text.

## Response handling

fal.ai replies synchronously with `video.url` — download immediately
(fal URLs can expire) and save to
`~/generations/{project}_{description}_{timestamp}.mp4`.

## Notes

- Quote duration × $0.24/sec and wait for explicit approval before
  running — this is the video lane and still costs real money even
  though the reply is synchronous.
- Max 9 reference images per call.
