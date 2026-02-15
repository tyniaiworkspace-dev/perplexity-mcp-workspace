# Perplexity MCP Workspace

Cursor + Comet MCP + Perplexity setup bundle and documentation.

## Clone

```powershell
git clone https://github.com/tyniaiworkspace-dev/perplexity-mcp-workspace.git
cd perplexity-mcp-workspace
```

If nested repos are added as submodules later:
```powershell
git clone --recurse-submodules https://github.com/tyniaiworkspace-dev/perplexity-mcp-workspace.git
```

## Structure

| Folder | Purpose |
|--------|---------|
| `.cursor/` | Rules, presets, Perplexity state |
| `docs/` | Documentation, research, archive |
| `_fresh-install-bundle/` | Fresh install restore bundle |
| `cursor-comet-reinstall-pack/` | Comet reinstall pack (own repo, excluded from workspace git) |
| `cursor-mcp-setup/` | MCP config (own repo, excluded) |
| `poe2-mcp/` | PoE2 optimizer MCP (own repo, excluded) |
| `space-registry/` | Perplexity Space registry |
| `scripts/` | Utility scripts |

## Quick start

- **Rules:** `.cursor/rules/` (agent-roles-instruments, comet-mcp-usage)
- **Presets:** `.cursor/AGENT_PRESETS.md`
- **Research:** `docs/AGENT_ZERO_VIDEO_RESEARCH.md`

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md).
