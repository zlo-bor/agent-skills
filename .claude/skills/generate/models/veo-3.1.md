# Veo 3.1

Higher quality video from a start frame. Slower than Kling — use it
when Kling's motion isn't good enough for a hero shot.

| Field | Value |
|---|---|
| Model ID | `veo-3.1-generate-preview` |
| Provider | Google AI Studio |
| Method | Async (submit, then poll) |
| Type | Video |
| API key | `.env` -> `GOOGLE_API_KEY` |
| Docs | https://ai.google.dev/gemini-api/docs/video |
| Cost | 8 second clips, 720p, 1–4 samples per call — check current Veo pricing on Google AI Studio before quoting |

## Endpoint

```
POST https://generativelanguage.googleapis.com/v1beta/models/veo-3.1-generate-preview:predictLongRunning?key={GOOGLE_API_KEY}
```

## Request format

```json
{
  "instances": [{
    "prompt": "the prompt",
    "image": { "bytesBase64Encoded": "BASE64_START_FRAME", "mimeType": "image/png" }
  }],
  "parameters": { "sampleCount": 1 }
}
```

Omit `image` for a pure text-to-video run.

## Response handling

The call returns a long-running operation name:
`{ "name": "models/veo-3.1-generate-preview/operations/..." }`. Poll:

```
GET https://generativelanguage.googleapis.com/v1beta/{operation-name}?key={GOOGLE_API_KEY}
```

every 10–15 seconds until `done: true`. The result contains the video
bytes or a download URI under `response` — download and save to
`~/generations/{project}_{description}_{timestamp}.mp4`.

## Notes

- This is the only wired model that strictly needs `GOOGLE_API_KEY` —
  confirm the user has a Google AI Studio key before relying on this
  recipe (it wasn't one of the three default provider keys).
- Quote cost and wait for explicit approval before every run — this
  is the slowest and often priciest lane.
- "Model not found" means Google rotated the preview id — check
  https://ai.google.dev/gemini-api/docs/models for the current one.
