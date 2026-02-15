# Changelog

All notable changes to this bundle are documented here.

## [1.0.0] — 2026-02-15

### Added

- Initial bundle: Cursor + Comet MCP + Perplexity fresh install
- Rules: comet-mcp-usage, perplexity-mcp-usage, user-prompting-patterns, context-management, mcp-space-isolation
- Skill: comet-perplexity (tool selection guide)
- Apply-FreshInstall.ps1 — backup, copy, path prompts, -WhatIf
- mcp.json.template with placeholders
- mcp.example.json (redacted reference)
- README with full setup instructions

## How to upgrade

1. `git pull` in this repo
2. Re-run `.\Apply-FreshInstall.ps1` — it backs up before overwriting
3. If mcp.json format changed, manually merge or regenerate from template
