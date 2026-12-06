# agent-skills

Personal skill store for Claude Code, in two parts.

## 1. `package.json` manifest — tool-managed, stays up to date

Skills installed via the `skills` CLI (`npx skills add owner/repo`) with a
known git source. Edit the `"skills"` array to add/remove one; everything
else restores from it.

**Add a new skill here:**

1. Add the source to `"skills"` in `package.json` (git shorthand like
   `"owner/repo"`, `"owner/repo@ref"`, or `"npm:package-name"`).
2. `npm install` (runs `skills sync` via `postinstall`, updates
   `skills-lock.json`, materializes into `.agents/skills/` + `.claude/skills/`).
3. Commit + push.
4. Mirror it to your machine's global skill store too — global skills
   aren't restored from this manifest automatically:
   `npx skills add owner/repo -g -a '*' -y`

## 2. `plugin-skills/` — static mirror, no auto-update

257 skills (447 `SKILL.md` files) copied from Claude Code's own plugin
marketplace system (`~/.claude/skills`) — things installed via `/plugin`,
not the `skills` CLI. These have no recorded git source, so they can't go
in the `"skills"` manifest; they're committed as plain files instead.

**This folder does not update itself.** If you install/update a plugin
locally, re-sync by re-running the copy (exclude `.git`, `node_modules`,
`sandbox`, `.DS_Store`) and commit again:

```bash
rsync -aL --copy-unsafe-links \
  --exclude='.git/' --exclude='node_modules/' \
  --exclude='sandbox/' --exclude='.DS_Store' \
  ~/.claude/skills/ plugin-skills/
git add plugin-skills && git commit -m "resync plugin skills" && git push
```

## Use this repo in a project (so a Claude Code cloud session gets it)

In any project you'll run a cloud/remote session on:

```bash
npx skills add zlo-bor/agent-skills -a claude-code -y
```

Then commit the result (`.claude/skills/`, `.agents/skills/`, `package.json`,
`skills-lock.json`) in that project. Because this repo's skill content is
committed (not just referenced), the project's cloud sandbox has every
skill — both the manifest-tracked ones and everything in `plugin-skills/`
— the instant it clones, with no install step required.

## Restore on a fresh machine (manifest part only)

```bash
npm install
```
