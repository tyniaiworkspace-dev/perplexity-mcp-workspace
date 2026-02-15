# Cursor + Comet MCP + Perplexity — Fresh Install Bundle

**This exists so I can reproduce my full Cursor + MCP + Perplexity setup on a fresh machine without remembering any of the details.**

---

## What This Is (and Why)

This bundle restores an opinionated Cursor IDE setup that integrates **Perplexity Comet** (AI browser) and **MCP servers** (Model Context Protocol) for research, coding assistance, and project management. After a PC reset, Cursor reinstall, or new machine setup, clone this repo and run the apply script to restore:

- **Comet MCP** — Cursor talks to Perplexity via the Comet browser (no API key needed)
- **comet-enhanced** — Project-specific Perplexity Spaces, full response capture, multi-step research
- **Cursor rules** — How Cursor should use Comet (prepend styles, wait for response, retry on crash)
- **Skills** — When to use which Comet tool (comet_ask vs comet_ask_full_response vs comet_research_chain)

**Who it's for:** Future me on a fresh machine, or anyone who wants this exact Cursor + Perplexity workflow.

---

## Prerequisites and Assumptions

| Requirement | Notes |
|-------------|-------|
| **OS** | Tested on Windows 11. May work on macOS/Linux with path adjustments. |
| **Cursor** | [cursor.com](https://cursor.com) — the AI IDE |
| **Perplexity Comet** | [perplexity.ai/comet](https://www.perplexity.ai/comet) — AI browser. Sign in with Perplexity Pro. |
| **Node.js** | v18+ on PATH (for MCP servers) |
| **Git** | To clone this repo |

**Paths you'll need (or will create):**

- `comet-mcp-enhanced` — Clone from your fork or [tyniaiworkspace-dev/comet-mcp-enhanced](https://github.com/tyniaiworkspace-dev/comet-mcp-enhanced), run `npm install && npm run build`
- `comet-auto-space.js` — Optional launcher; can come from `cursor-mcp-setup` or use `npx comet-mcp` directly

**Secrets (do not commit):**

- GitHub Personal Access Token — for GitHub MCP (optional). Add to mcp.json after restore.

---

## Install and Setup (10-Minute Restore)

### 1. Clone this repo

```powershell
git clone https://github.com/tyniaiworkspace-dev/cursor-comet-fresh-install.git
cd cursor-comet-fresh-install
```

### 2. Install comet-mcp-enhanced (if not already)

```powershell
git clone https://github.com/tyniaiworkspace-dev/comet-mcp-enhanced.git C:\Users\admin\comet-mcp-enhanced
cd C:\Users\admin\comet-mcp-enhanced
npm install
npm run build
```

Note the path to `dist\index.js` — you'll need it in step 4.

### 3. Run the apply script

```powershell
.\Apply-FreshInstall.ps1
```

The script will:

- Back up existing `%USERPROFILE%\.cursor\` files (mcp.json, rules) to a timestamped folder
- Copy rules and skills into `%USERPROFILE%\.cursor\`
- Prompt you for the comet-mcp-enhanced path and comet-auto-space.js path
- Generate `mcp.json` from the template

If you want a dry run first:

```powershell
.\Apply-FreshInstall.ps1 -WhatIf
```

### 4. Edit mcp.json (add GitHub token if needed)

Open `%USERPROFILE%\.cursor\mcp.json`. Replace `YOUR_GITHUB_TOKEN_HERE` with your GitHub Personal Access Token if you use the GitHub MCP. Do not commit this file.

### 5. Restart Cursor

Press `Ctrl+Shift+P` → type **Developer: Reload Window** → Enter.

### 6. Verify

In Cursor, ask: *"Use Comet to answer: What is the capital of France?"*

You should get a short answer from Perplexity via Comet. If Comet isn't open, it will start automatically.

---

## Configuration Reference

| File | Location | Purpose |
|------|----------|---------|
| `mcp.json` | `%USERPROFILE%\.cursor\mcp.json` | MCP server definitions. Cursor reads this at startup. |
| `rules/` | `%USERPROFILE%\.cursor\rules\` | Cursor rules (comet-mcp-usage, perplexity-mcp-usage, etc.) |
| `skills/` | `%USERPROFILE%\.cursor\skills\` | Cursor skills (comet-perplexity) |

**Path placeholders in mcp.json.template:**

- `{{COMET_MCP_ENHANCED_PATH}}` — Absolute path to `comet-mcp-enhanced\dist\index.js`
- `{{COMET_AUTO_SPACE_PATH}}` — Absolute path to `comet-auto-space.js` (or similar launcher)
- `{{YOUR_GITHUB_TOKEN}}` — GitHub PAT for GitHub MCP (optional)

**Why absolute paths?** Cursor's global mcp.json lives in the user folder, not the workspace. It has no reliable "workspace root" to reference. Absolute paths ensure MCP servers launch correctly regardless of which project is open.

---

## Usage Examples

**Quick fact:** *"Use Comet: What is the capital of France?"*

**Research with full response saved:** *"Use comet_ask_full_response to research the latest React 19 features and save the answer."*

**Multi-step research:** *"Use comet_research_chain with prompts: 1) What is TypeScript? 2) How does it compare to JavaScript? 3) When should I use it?"*

**Debug/config help:** *"Ask Perplexity: Why might MCP show 'Bad credentials' and how do I fix it?"*

---

## Maintenance and Versioning

**CHANGELOG.md** — Tracks what changed between bundle versions. Check it when pulling updates.

**Upgrading on an existing machine:**

1. `git pull` in this repo
2. Re-run `Apply-FreshInstall.ps1` if rules/skills changed (script backs up before overwrite)
3. If mcp.json format changed, manually merge or regenerate from template

---

## Security and Secrets

**Never commit:**

- `mcp.json` with real paths or tokens (use mcp.json.template)
- GitHub Personal Access Token
- Any Perplexity or Comet API keys (Comet MCP uses browser automation; no API key needed)

**Where secrets live:** In `%USERPROFILE%\.cursor\mcp.json` on your machine only. This repo contains only the template and example.

---

## Contents of This Bundle

| Item | Description |
|------|-------------|
| `rules/` | Cursor rules: comet-mcp-usage, perplexity-mcp-usage, user-prompting-patterns, context-management, mcp-space-isolation |
| `skills/comet-perplexity/` | Comet MCP tool selection skill |
| `mcp.json.template` | Template with placeholders — used by Apply script |
| `mcp.example.json` | Example structure (redacted paths) for reference |
| `Apply-FreshInstall.ps1` | PowerShell restore script |
| `CHANGELOG.md` | Version history |

---

## Troubleshooting

- **Comet doesn't start:** Ensure Perplexity Comet is installed and signed in. Run `comet_connect` from Cursor.
- **MCP server not found:** Check paths in mcp.json. Use forward slashes or escaped backslashes in JSON.
- **Rules not loading:** Ensure files are in `%USERPROFILE%\.cursor\rules\`. Reload Cursor window.

---

*Bundle version: 1.0.0 | Created 2026-02-15*
