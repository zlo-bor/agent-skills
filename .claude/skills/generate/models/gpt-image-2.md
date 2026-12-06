# GPT Image 2

Text inside images. Signs, posters, menus, packaging, UI mockups —
anything where legible text in the image matters.

| Field | Value |
|---|---|
| Model ID | `openai/gpt-image-2` |
| Provider | fal.ai |
| Method | Sync (instant reply) |
| Type | Image |
| API key | `.env` -> `FAL_KEY` |
| Docs | https://fal.ai/models/openai/gpt-image-2 |
| Cost | ≈ $0.05 per image at medium quality |

## Endpoint

```
POST https://fal.run/openai/gpt-image-2
```

Use `https://fal.run/openai/gpt-image-2/edit` instead when editing an
existing image (e.g. touching up a reference rather than generating
from scratch).

## Request format

```json
{
  "prompt": "the prompt, describe text content exactly as it should render",
  "image_size": "1024x1024",
  "quality": "medium"
}
```

For the `/edit` endpoint, add the source image:

```json
{
  "prompt": "the edit instruction",
  "image_url": "https://... or a data URI of the reference",
  "image_size": "1024x1024"
}
```

## Response handling

```
Authorization: Key {FAL_KEY}
```

fal.ai replies synchronously with `images[0].url` — download that URL
immediately (fal URLs can expire) and save to
`~/generations/{project}_{description}_{timestamp}.png`.

## Notes

- fal.ai's job queue can occasionally return a `request_id` instead of
  the result if the model is briefly queued — if so, poll
  `https://queue.fal.run/openai/gpt-image-2/requests/{request_id}/status`
  until `status` is `COMPLETED`, then fetch `.../status/result`.
- Keep text short and exact in the prompt — longer strings degrade
  legibility.
