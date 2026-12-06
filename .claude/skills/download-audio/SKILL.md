---
name: download-audio
description: >
  Download audio from a YouTube/Instagram/Reel/Short video link, optionally
  clipped to a time range. Use when the user shares a video URL and asks to
  download, extract, grab, or save the audio/mp3 from it, or says "download
  this reel/video audio", "grab the sound from this", or similar.
argument-hint: "<url> [start-end]"
license: MIT
---

# Download audio from a video link

Tooling is already installed on this machine:
- `yt-dlp` at `~/.local/bin/yt-dlp` (on PATH in new shells via `~/.zshrc`)
- `ffmpeg` at `~/.local/bin/ffmpeg` (static binary from `imageio-ffmpeg`, no Homebrew needed)
- Default config at `~/.config/yt-dlp/config` already sets: extract audio, mp3 format, save to `~/Downloads/%(title)s.%(ext)s`

So the bare command below is normally enough — no extra flags required:

```bash
yt-dlp "<url>"
```

## Clipping to a time range

If the user gives a start/end time (seconds or `m:ss`), add `--download-sections`:

```bash
yt-dlp --download-sections "*START-END" "<url>"
```

- `*` marks it as a time range, not a chapter name.
- Examples: `"*15-25"` (seconds), `"*0:15-0:25"` (minutes:seconds), `"*15-inf"` (15s to the end).
- Multiple clips: repeat `--download-sections` once per range.

## Notes

- Always run with the full path or ensure PATH includes `~/.local/bin` — in a fresh Bash tool call, prefer `export PATH="$HOME/.local/bin:$PATH"` before invoking, since non-login shells may not have sourced `.zshrc`.
- Output lands in `~/Downloads` automatically — tell the user the exact filename after it finishes (parse it from the `[ExtractAudio] Destination:` line).
- Private/login-walled content (private Instagram accounts, age-restricted videos) may need `--cookies-from-browser chrome` (or `safari`/`firefox`) — only use this if the user mentions a login wall or the download fails with an auth error.
- A double-click GUI alternative (no terminal, no Claude needed) exists at `~/Applications/Download Audio.app` — mention it if the user wants a UI instead of asking Claude each time.
