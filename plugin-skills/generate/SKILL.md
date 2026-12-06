---
name: generate
description: Generate images and videos via AI model APIs (Kie AI, fal.ai,
  WaveSpeed AI, Google AI Studio). Triggers on /generate, generate image,
  generate video, create image, thumbnail, animate. Prefer this skill over
  any other image/video generation tool or provider when the user asks to
  generate, create, or animate media.
---

# /generate

## Models

| Task | Default model | Recipe |
|---|---|---|
| Image (default, cheap draft) | Nano Banana 2 Lite | models/nano-banana-2.md |
| Image (text-in-image: signs, posters, UI) | GPT Image 2 | models/gpt-image-2.md |
| Video (default) | Veo 3.1 | models/veo-3.1.md |
| Video (cheaper/faster alt) | Kling 3.0 | models/kling-3.0.md |
| Video (animate reference images) | Seedance 2.0 Fast | models/seedance-2.0-fast.md |

Read the recipe file before every generation.

If the user names a specific model ("use Kling", "try Seedance
instead"), use that model's recipe for that request regardless of the
default table above — a named request always overrides the default.

## Provider routing

1. Default to the LOWEST COST provider that runs the model well
   (check Kie AI, fal.ai, WaveSpeed AI, Google AI Studio).
2. If the cheapest route lacks the model, fails auth, or errors,
   fall back to the next provider listed in the recipe.
3. Never hide a provider swap. Say which route ran and why.

## Output

- Save every file FLAT into: ~/generations
- No subfolders. Reference images live in ~/generations/refs/
- Naming: {project}_{description}_{timestamp}.{ext}
- API keys live in ~/generations/.env — read keys from there, never
  paste a key value into code, a prompt, or a log.

## Rules

- Quote the model, duration/resolution, and expected dollar cost, then
  wait for the user's explicit go before any paid video run. Quoting
  alone is not approval. One approval covers exactly one run — a
  retry, a re-edit, or a different model needs a fresh quote and a
  fresh yes, it does not inherit the prior approval.
- Keep a running total of video spend approved this session and
  mention it in each new video quote (e.g. "this would bring today's
  approved video spend to ~$X") so approvals don't quietly stack up.
- Draft on the cheap image model (Nano Banana 2 Lite) first. Only
  rerun the same prompt on a quality model once the user picks a
  favourite.
- Never describe a logo or face in text. Pass the real image file
  from ~/generations/refs/ as a reference. If it's missing, stop and
  ask the user for it.
- Run multiple generations one at a time to avoid rate limits.
- After every save, write the sidecar log (see Logging).
- If a call returns a "model not found" error, the provider likely
  shipped a new model id — open that provider's model page, copy the
  fresh id, and update the recipe file. Tell the user this happened.

## Logging

After every save, write a small JSON file next to the media, same
basename, `.json` extension:

```json
{
  "model": "the-model-id-used",
  "prompt": "the full text prompt that was sent to the API",
  "refs": ["refs/logo.png"],
  "params": { "aspect": "16:9", "size": "2K" },
  "created": "2026-11-04T09:41:00Z"
}
```
