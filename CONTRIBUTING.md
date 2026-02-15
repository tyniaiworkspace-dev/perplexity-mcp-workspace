# Contributing

## Workspace structure

This repo contains the main workspace. Nested projects (`cursor-comet-reinstall-pack`, `cursor-mcp-setup`, `poe2-mcp`) are excluded via `.gitignore` and have their own GitHub repos.

## Updating nested repos

If you work in a nested folder that has its own repo:

```powershell
cd cursor-comet-reinstall-pack   # or cursor-mcp-setup, poe2-mcp
git add .
git commit -m "your message"
git push
```

The workspace repo does not track these folders. Push changes directly to their respective remotes.

## Submodules (optional)

To track nested repos as submodules instead of excluding them:

```powershell
git submodule add https://github.com/tyniaiworkspace-dev/cursor-comet-reinstall-pack.git cursor-comet-reinstall-pack
```

Then remove `cursor-comet-reinstall-pack/` from `.gitignore`. Clones would use:

```powershell
git clone --recurse-submodules https://github.com/tyniaiworkspace-dev/perplexity-mcp-workspace.git
```

## Rules and presets

- **Rules:** `.cursor/rules/` — edit and commit; Cursor loads automatically
- **Presets:** `.cursor/AGENT_PRESETS.md` — copy-paste blocks for Perplexity

## Docs

- Add new research to `docs/`
- Archive obsolete docs to `docs/archive/`
