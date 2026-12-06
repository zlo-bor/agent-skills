#!/usr/bin/env bash
# Clones the 24 individual Claude Code design/animation skill repos into ~/.claude/skills/
# Review each repo's SKILL.md / scripts before trusting it with real tasks.
set -e

DEST="$HOME/.claude/skills"
mkdir -p "$DEST"

REPOS=(
  # --- Thumbnails ---
  "coverhook-ai/youtube-thumbnail-skill"
  "abdullahsaeed9584-beep/thumbnail-designer-skill"
  "aabrole/claude-video-thumbnail-skill"
  "taoufik123-collab/thumbnail-generator"
  "KarenSpinner/article-thumbnail-skill"

  # --- Comic-style / character / "deep" reel animation ---
  "artemnovitckii/claude-animation-skills"
  "deenukhan/story-animator"
  "buildwithhanif/claude-animation-skill"
  "illodev/drawn-by-code"
  "JohnHeibel/ClaudeAnimationBase"

  # --- Framer Motion / Motion.dev ---
  "schoepplake/framer-motion-skill"
  "199-biotechnologies/motion-dev-animations-skill"
  "tenfoldmarc/website-builder-setup"

  # --- Web design effects / GSAP / Three.js / scroll ---
  "nateherkai/scroll-craft"
  "AThevon/genjutsu"
  "joepUI/motion-ref-skill"
  "thehetpatel/claude-gsap"
  "iart-ai/web-animation-skills"
  "SomSamantray/JS-Animation-Webpage"
  "cloudai-x/threejs-skills"
  "MickeyAlton33/web-designer-plugin"

  # --- Marketplace source + meta "awesome lists" (reference, not skills themselves) ---
  "freshtechbro/claudedesignskills"
  "zhuyansen/awesome-claude-design-skills"
  "zhuyansen/awesome-claude-video-skills"
)

for repo in "${REPOS[@]}"; do
  name="${repo##*/}"
  if [ -d "$DEST/$name" ]; then
    echo "skip (already exists): $name"
  else
    echo "cloning: $repo"
    git clone --depth 1 "https://github.com/$repo.git" "$DEST/$name"
  fi
done

echo "Done. Cloned into $DEST"
