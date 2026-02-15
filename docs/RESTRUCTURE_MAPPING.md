# Restructure Mapping — 2026-02-15

## Before → After

### Root markdown files
| Before | After |
|--------|-------|
| `*.md` (38 files at root) | `docs/archive/*.md` |

### New structure
| Path | Purpose |
|------|---------|
| `docs/archive/` | Archived documentation (moved from root) |
| `docs/AUDIT_2026-02-15.md` | Audit snapshot |
| `docs/RESTRUCTURE_MAPPING.md` | This file |
| `_fresh-install-bundle/` | Fresh install restore bundle |
| `_fresh-install-bundle/rules/` | Cursor rules to copy to ~/.cursor/rules/ |
| `_fresh-install-bundle/skills/comet-perplexity/` | Comet skill to copy to ~/.cursor/skills/ |
| `_fresh-install-bundle/Apply-FreshInstall.ps1` | Restore script |
| `_fresh-install-bundle/mcp.json.template` | MCP config template |

### Unchanged
- `.cursor/` — workspace runtime (context, rules, skills, perplexity_archive, perplexity_state)
- `cursor-comet-reinstall-pack/`, `cursor-mcp-setup/`, `space-registry/`, etc.

### Links preserved
- No code imports root .md files (verified via search)
- mcp.json uses absolute paths (unchanged)
- Apply scripts reference file names, not paths to moved docs
