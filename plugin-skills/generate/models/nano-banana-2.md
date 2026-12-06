# Nano Banana 2

Everyday images. Cheap, fast, strong with reference images. Use the
Lite id for drafts; only switch to the full id once the user picks a
favourite.

| Field | Value |
|---|---|
| Model ID (draft) | `gemini-3.1-flash-lite-image` |
| Model ID (quality) | `gemini-3.1-flash-image-preview` |
| Provider | Google AI Studio (also listed on fal.ai — verify the exact fal slug on fal.ai's model page before routing there, it is not fixed here) |
| Method | Sync (instant reply) |
| Type | Image |
| API key | `.env` -> `GOOGLE_API_KEY` |
| Docs | https://ai.google.dev/gemini-api/docs/image-generation |
| Cost | Lite ≈ $0.034 per 1K image |

## Endpoint

```
POST https://generativelanguage.googleapis.com/v1beta/models/{model-id}:generateContent?key={GOOGLE_API_KEY}
```

## Request format

```json
{
  "contents": [{
    "parts": [
      { "text": "the prompt" },
      { "inline_data": { "mime_type": "image/png", "data": "BASE64_REF_IMAGE" } }
    ]
  }]
}
```

Include an `inline_data` part per reference image (logos, faces, style
shots) loaded from `~/generations/refs/`. Omit it entirely when there
is no reference.

## Response handling

The image comes back inline: `candidates[0].content.parts[].inlineData.data`
is base64-encoded image bytes. Decode and write to
`~/generations/{project}_{description}_{timestamp}.png`.

## Notes

- Key goes in the URL query string, not a header — don't log full
  request URLs anywhere they might be captured.
- If fal.ai is cheaper and has this model mirrored, confirm the exact
  fal model id on fal.ai's dashboard first; the id is not guaranteed
  to match the Google id.
- "Model not found" usually means Google shipped a new preview id —
  check https://ai.google.dev/gemini-api/docs/models for the current one.
