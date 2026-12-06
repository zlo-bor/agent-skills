# agent-skills

Master manifest of Claude Code / agent skill packs. Edit `package.json`'s
`"skills"` array to add or remove a source; everything else restores from it.

## Add a new skill everywhere

1. Add the source to `"skills"` in `package.json` (git shorthand like
   `"owner/repo"`, `"owner/repo@ref"`, or `"npm:package-name"`).
2. `npm install` (runs `skills sync`, updates `skills-lock.json`).
3. Commit + push.
4. Pull it onto your machine's global skill store too (global skills aren't
   restored from this manifest automatically):
   `npx skills add owner/repo -g -a '*' -y`

## Use this manifest in a project (so Claude Code cloud sessions get it)

In any project you'll run a Claude Code cloud/remote session on:

```bash
npx skills add <this-repo-url-or-owner/repo> -a '*' -y
```

This records it in that project's own `package.json`/`skills-lock.json`.
Commit those. As long as the cloud sandbox runs `npm install` on setup, the
`postinstall` hook here re-runs `skills sync` and the skills reappear in a
fresh sandbox with no manual step. If that project's sandbox setup skips
`npm install`, add `npx skills install` to its setup/bootstrap command
instead.

## Restore on a fresh machine (no changes)

```bash
npm install
```
