# Reinstall: Cursor + Comet MCP setup

Use this pack after a **fresh install of Windows**, **Cursor reinstall**, or **PC reset** to restore the Comet MCP and global rules we set up in this project.

---

## What this pack contains

| Item | Description |
|------|-------------|
| **global-rules/** | Copies of the global Cursor rules to restore to `%USERPROFILE%\.cursor\rules\` |
| **REINSTALL.md** | This file: step-by-step instructions |
| **Apply-CursorCometSetup.ps1** | Optional PowerShell script to copy rules into place |

The **main project** (parent folder) already has:
- **COMET_CURSOR_CLAUDE_PATHWAYS.md** – Full research, pathways, model comparison, Comet usage
- **PROMPTING_PATTERNS_ANALYSIS.md** – Prompting patterns and Perplexity collaboration notes
- **.cursor/rules/** – Project-level rules (e.g. perplexity-mcp-usage.md, comet-mcp-usage.md) if you open this repo in Cursor

Back up or clone this **whole project** (or at least the `reinstall-pack` folder and the two docs above) so you can reapply everything later.

---

## Step-by-step reinstall

### 1. Install Cursor and Comet

- Install **Cursor** from [cursor.com](https://cursor.com).
- Install **Perplexity Comet** browser from [perplexity.ai/comet](https://www.perplexity.ai/comet) (or the link in your Perplexity account).
- Sign in to Comet with your **Perplexity Pro** account.

### 2. Restore global Cursor rules

**Option A – PowerShell (easiest)**  
From PowerShell, run from this project root (or from the folder that contains `reinstall-pack`):

```powershell
& ".\reinstall-pack\Apply-CursorCometSetup.ps1"
```

**Option B – Manual copy**  
Copy the contents of `reinstall-pack\global-rules\` into your user Cursor rules folder:

- **Target folder:** `%USERPROFILE%\.cursor\rules\`  
  (e.g. `C:\Users\YourName\.cursor\rules\`)
- **Files to copy:**
  - `comet-mcp-usage.md`
  - `user-prompting-patterns.md`

Create the folder if it doesn’t exist. If you also keep a full `RULES_INDEX.md` in `.cursor\rules\`, you can copy that from the pack too (the pack may not include it if you have many other rules).

### 3. Configure Comet MCP in Cursor

Cursor needs an MCP server entry for Comet.

- Open **Cursor Settings** → **MCP** (or edit the MCP config file).
- **Config file location:** `%USERPROFILE%\.cursor\mcp.json` (or Cursor’s documented MCP config path).

Add a Comet server. **Either** use the standard Comet MCP:

```json
"comet": {
  "command": "npx",
  "args": ["-y", "comet-mcp"]
}
```

**Or** if you use a custom launcher (e.g. `comet-auto-space.js`), point to that script and keep a backup of it. Example:

```json
"comet": {
  "command": "node",
  "args": ["C:\\Users\\admin\\.cursor\\comet-auto-space.js"]
}
```

Save the config and restart Cursor if needed so it picks up the MCP.

### 4. Verify

- Open any project in Cursor where you want Comet available.
- In chat, ask: *“Use Comet to answer: What is the capital of France?”*  
  The agent should use Comet MCP, prepend a short instruction, wait for the response, and return the answer.
- Optionally run the test prompts from the Comet rule (quick / research / debug) to confirm.

### 5. Optional: project-level rules in this repo

If you open the **Perplexity mcp** project in Cursor, its `.cursor/rules/` (e.g. perplexity-mcp-usage.md, comet-mcp-usage.md) apply only in that project. No extra copy step is needed if the project is on disk; just open the folder. To have the same rules in another project, either rely on the **global** rules (step 2) or copy the relevant rule files into that project’s `.cursor/rules/`.

---

## Checklist

- [ ] Cursor installed
- [ ] Comet browser installed, signed in with Perplexity Pro
- [ ] `%USERPROFILE%\.cursor\rules\` exists
- [ ] `comet-mcp-usage.md` and `user-prompting-patterns.md` copied into `.cursor\rules\`
- [ ] `mcp.json` (or Cursor MCP config) includes the Comet server
- [ ] Test: “Use Comet to answer: What is the capital of France?” works

---

## Where things live (reference)

| What | Location |
|------|----------|
| Global Cursor rules | `%USERPROFILE%\.cursor\rules\` |
| Cursor MCP config | `%USERPROFILE%\.cursor\mcp.json` (or as per Cursor docs) |
| This reinstall pack | Inside this project: `reinstall-pack\` |
| Full research & pathways | Project root: `COMET_CURSOR_CLAUDE_PATHWAYS.md` |
| Prompting patterns analysis | Project root: `PROMPTING_PATTERNS_ANALYSIS.md` |

Keeping this project (or at least `reinstall-pack` and the two docs) in a backup or repo gives you a single place to re-implement the setup after a fresh install or reset.

---

## Private backup: store and retrieve without going public

You can keep the same push/pull-style workflow **without** making the pack public. Options:

| Option | How retrieval works | Private? |
|--------|----------------------|----------|
| **Private GitHub repo** | Same as now: `git push` / `git pull` (or clone). Only you (and people you invite) can see it. | Yes – not indexed, not public. |
| **Google Drive** | Zip `reinstall-pack` (and optional docs); upload to Drive. After reset: sign in with Google → download zip → unzip and run steps above. | Yes – only your account (or whoever you share the folder with). |
| **OneDrive / Dropbox** | Same idea: upload a zip or the folder. Retrieve by signing in and downloading. | Yes. |

**Recommendation (aligned with Perplexity):** For **easiest** reuse (same workflow as now): use a **private GitHub repository**. Create a new repo, set visibility to **Private**, push this project (or only the `reinstall-pack` folder and the two root docs). You get push/pull and re-implementation without any public access.  
If you prefer **“log in with Google to get it”** and don’t need git: **Google Drive** is the simplest – one zip, sign in, download, unzip, then follow the steps in this file.
