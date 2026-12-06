# Kling 3.0

General video. The sensible default: good motion, fair price.

| Field | Value |
|---|---|
| Model ID | `kling-3.0/video` |
| Provider | Kie AI |
| Method | Async (submit, then poll) |
| Type | Video |
| API key | `.env` -> `KIE_API_KEY` |
| Docs | https://docs.kie.ai/market/kling/kling-3-0 |
| Cost | std 720p / pro 1080p, 3–15 second clips, ≈ $0.20–0.35/sec → a 10s clip is $2–3.50 |

## Endpoint

```
POST https://api.kie.ai/api/v1/jobs/createTask
Authorization: Bearer {KIE_API_KEY}
Content-Type: application/json
```

## Request format

```json
{
  "model": "kling-3.0/video",
  "input": {
    "prompt": "the prompt",
    "image_urls": ["optional start-frame reference URL"],
    "duration": "5",
    "aspect_ratio": "16:9",
    "mode": "std",
    "sound": true
  }
}
```

`mode` is `std` (720p) or `pro` (1080p). `image_urls` is optional —
omit for pure text-to-video. Reference images must be public URLs,
not local file paths — upload to Kie AI's file endpoint or any object
storage first.

## Response handling

The create call returns:

```json
{ "code": "200", "msg": "success", "data": { "taskId": "task_..." } }
```

Poll:

```
GET https://api.kie.ai/api/v1/jobs/recordInfo?taskId={taskId}
Authorization: Bearer {KIE_API_KEY}
```

every 5–10 seconds until `data.state` is `success` (or `fail`). On
success, `data.resultJson` is a JSON *string* — parse it, then read
`resultUrls[0]` for the video URL. Download it right away (URLs
expire) and save to
`~/generations/{project}_{description}_{timestamp}.mp4`.

Check your remaining credit balance anytime with:

```
GET https://api.kie.ai/api/v1/chat/credit
Authorization: Bearer {KIE_API_KEY}
```

→ `{ "code": 200, "msg": "success", "data": <credits remaining> }`

## Notes

- Always quote duration × per-second cost and wait for explicit
  approval before submitting — this is the expensive lane.
- `std` is 720p, `pro` is 1080p; pick `std` unless the user asked for
  higher resolution.
- Result URLs expire in hours — download immediately on completion,
  don't defer.
- A `callBackUrl` field is supported as a webhook alternative to
  polling, but requires a reachable public endpoint — polling is
  simpler for local use.
