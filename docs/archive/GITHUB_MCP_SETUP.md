# GitHub MCP: authenticate so you can use it

**Recommended:** Try **mcp-remote** first (login in browser). If that still fails with "dynamic client registration," use **local server + PAT**.

---

## Recommendation: use mcp-remote for GitHub (login in browser)

**mcp-remote** is a local STDIO bridge that talks to remote MCP servers and handles OAuth (browser login, token storage). Cursor’s docs say: if the server uses the official MCP OAuth protocol, use a "command" server and call **mcp-remote**. So Cursor → mcp-remote (stdio) → GitHub remote MCP (HTTP/SSE + OAuth).

- **Pros:** You may get a browser sign-in instead of a PAT; tokens stored in `~/.mcp-auth`.
- **If it fails:** GitHub’s server may still reject dynamic client registration. Then use **local server + PAT** (see below).

---

## Why the remote server (OAuth) fails when added directly in Cursor

If you use the remote GitHub MCP (`"url": "https://api.githubcopilot.com/mcp/"`), Cursor can show:

**"Incompatible auth server: does not support dynamic client registration"**

Cursor’s OAuth uses dynamic client registration; GitHub’s remote MCP auth server does not support it. Using **mcp-remote** (Step 1 below) may still allow login; if not, use **local server + PAT** (Step 2).

---

## Next steps: which MCP to use and what to do

### Step 1: Try mcp-remote (GitHub login in browser)

1. **Edit** `%USERPROFILE%\.cursor\mcp.json`. Replace the **`github`** entry with:

```json
"github": {
  "command": "npx",
  "args": [
    "-y",
    "mcp-remote",
    "https://api.githubcopilot.com/mcp/"
  ]
}
```

2. **Save** and **restart Cursor**.
3. **Use a GitHub MCP tool** (e.g. list repos or create repo). mcp-remote may open a browser for GitHub sign-in; complete the flow.
4. **If you see** "Incompatible auth server: does not support dynamic client registration" again, go to **Step 2**. If login works, you’re done.

**If GitHub MCP shows red in Cursor:** Sometimes the server is actually connected (tools load) but the status dot stays red. Try **Cursor Settings → MCP → toggle the GitHub server off, then on** to clear the UI. To see the exact error: **Output** panel → select "MCP user-github", or open the log file: `%APPDATA%\\Cursor\\logs\\<session>\\window1\\exthost\\anysphere.cursor-mcp\\MCP user-github.log` (use the latest session folder by date).

### Step 2: If mcp-remote fails — use local server + PAT

Replace the **`github`** entry with the local server and a Personal Access Token (see **Option B** below). Create a token at GitHub → Settings → Developer settings → Personal access tokens (scope **repo**), paste it in `mcp.json` as `GITHUB_PERSONAL_ACCESS_TOKEN`, then restart Cursor.

---

## Option A: Remote GitHub MCP — log in with GitHub (OAuth) *(fails when added directly in Cursor)*

The **remote** GitHub MCP server (hosted by GitHub) supports **one-click OAuth**: you get a browser or in-app prompt to sign in to GitHub instead of creating a token.

### 1. Switch to the remote server in Cursor

1. Open **Cursor Settings** → **Features** → **MCP** (or edit `%USERPROFILE%\.cursor\mcp.json` directly).
2. **If you currently have a `github` entry** that uses `command` / `npx` / `@modelcontextprotocol/server-github`, **replace it** with the remote server config below. (You can keep other MCP servers as-is.)

In `mcp.json`, under `mcpServers`, use:

```json
"github": {
  "url": "https://api.githubcopilot.com/mcp/"
}
```

Or, if Cursor uses a different shape for HTTP/SSE servers, try:

```json
"github": {
  "type": "http",
  "url": "https://api.githubcopilot.com/mcp/"
}
```

Save the file and **restart Cursor**.

### 2. Trigger the login

- When you (or the agent) **first use a GitHub MCP tool** (e.g. create repo, list issues), Cursor may show an **Auth** or **Sign in to GitHub** prompt or CodeLens. Accept it and complete the browser/login flow.
- Alternatively, in **Cursor Settings → MCP**, look for an **Auth** or **Login** control next to the `github` server and click it to start the OAuth flow.

After you’ve signed in once, the MCP should stay authenticated (with refresh) so you don’t need to touch a token.

### 3. If Cursor doesn’t show a login prompt

Cursor’s UI for “Auth” on remote MCP servers can vary. If you never see a login option:

- Check **Cursor’s MCP docs** for “GitHub” or “remote server” and “authentication”.
- Use **Option B** below and authenticate with a **Personal Access Token** instead.

---

## Option B: Local GitHub MCP — manual token (PAT)

If you use (or prefer) the **local** GitHub MCP server (`npx @modelcontextprotocol/server-github`), there is **no** login flow: you must create a **Personal Access Token** and put it in config.

### 1. Where it’s configured

- **Config file:** `%USERPROFILE%\.cursor\mcp.json`
- Under **`mcpServers`**, the **`github`** entry should look like this (from this project’s `cursor-mcp-setup\mcp.github-entry.example.json`):

```json
"github": {
  "command": "npx",
  "args": ["-y", "@modelcontextprotocol/server-github"],
  "env": {
    "GITHUB_PERSONAL_ACCESS_TOKEN": "YOUR_ACTUAL_TOKEN_HERE"
  }
}
```

The env key must be exactly **`GITHUB_PERSONAL_ACCESS_TOKEN`**.

### 2. Create a token

1. GitHub → **Settings** → **Developer settings** → **Personal access tokens** (classic or fine-grained).
2. **Generate new token.**
3. **Scopes:** For create repo + push you need at least **`repo`** (full control of private repositories). With fine-grained tokens, grant the repo access you need.
4. Copy the token and paste it into `mcp.json` as the value of `GITHUB_PERSONAL_ACCESS_TOKEN` (replace any placeholder).
5. Save `mcp.json` and **restart Cursor**.

### 3. Common causes of "Bad credentials"

| Cause | Fix |
|-------|-----|
| Token not set | Add `env.GITHUB_PERSONAL_ACCESS_TOKEN` to the `github` entry. |
| Placeholder left in place | Replace `YOUR_GITHUB_PAT` / `YOUR_ACTUAL_TOKEN_HERE` with the real token. |
| Token expired or revoked | Generate a new token and update `mcp.json`. |
| Wrong scope | Use a token with **`repo`** (classic) or equivalent (fine-grained). |
| Env key typo | Must be exactly `GITHUB_PERSONAL_ACCESS_TOKEN`. |
| Cursor not restarted | Restart Cursor after changing `mcp.json`. |

---

## Summary

- **In Cursor,** the official remote GitHub MCP OAuth fails with "does not support dynamic client registration." Use **local server + PAT** (Option B) for a reliable setup.
- **Alternatives (research):** (1) **mcp-remote** (e.g. `npx mcp-remote <remote-url>`) runs locally as a STDIO bridge to a remote MCP endpoint and can use OAuth (browser prompt, token storage); using it to proxy to GitHub’s remote MCP may avoid Cursor’s built-in HTTP-SSE OAuth path. (2) **"GitHub (via OAuth) MCP"** is listed on MCPCursor (mcpcursor.com/server/github-via-oauth-mcp)—a third-party MCP that may offer GitHub login; check that site for install and Cursor config.
