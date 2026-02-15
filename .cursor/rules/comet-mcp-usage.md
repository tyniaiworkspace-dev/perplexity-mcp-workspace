# Comet MCP Usage (Cursor → Perplexity via Comet)

> **When using Comet MCP tools in this project**, follow these instructions so Cursor uses Perplexity/Comet optimally as a research advisor, project manager, and coding assistant. See `COMET_CURSOR_CLAUDE_PATHWAYS.md` for full research and context.

---

## Where these instructions apply

- **Location:** This rule is in `.cursor/rules/comet-mcp-usage.md`. Cursor loads rules from `.cursor/rules/` automatically when they match the project.
- **Scope:** Any task that involves sending a query to Perplexity via the **Comet browser** (e.g. `comet_ask`, `comet_connect`, `comet_poll`). Use this rule whenever you call Comet MCP.

---

## 1. When to use Comet MCP

- Use Comet MCP when the user or the task needs **web research**, **current documentation**, **fact-checking**, or **Perplexity’s search-grounded answers** (e.g. “find the latest …”, “research …”, “what’s the best …”).
- Use it when the user explicitly asks to “ask Perplexity” or “use Comet” or when you need a **buddy / project manager / research advisor** perspective that benefits from live search.
- **Default model in Comet** is assumed to be **Sonar** (recommended in pathways doc). User may have set Sonnet 4.5 or another model; prepended instructions still apply.

---

## 2. Prepended instruction (Cursor decides, one call)

- **Cursor alone** decides the **prepend** (research-like, debug-like, or quick-like) from the user’s intent. Do **not** make a separate call to Perplexity just to “classify” the request—decide and send once.
- **Fastest and best:** Use simple heuristics, then send a **single** `comet_ask` with the full prompt (prepend + user question).

**Prepend rules:**

| If the request suggests… | Prepend (or similar) |
|-------------------------|----------------------|
| **Research / docs / “find out” / “what’s the latest”** | *“Research this thoroughly: search the web, cite sources, and summarize findings. ”* then the user’s question. |
| **Debug / error / “fix this code” / “why does this fail”** | *“Debug this step by step: analyze for errors, suggest fixes, and explain why. ”* then the code or question. |
| **Quick fact / short answer / “in brief”** | *“Give a short, concise answer in 2–3 sentences, focusing only on the key point. ”* then the question. |
| **Unclear or mixed** | Prefer one primary intent, or split into two `comet_ask` calls (one research-style, one debug-style). |

- No slash commands are used; the prepend is **plain natural language** at the start of the prompt. Comet/Perplexity do not need any special setup for this.

---

## 3. Mandatory: wait for Perplexity’s response

- **Do not continue** the task until you have a **usable response** from Comet or have exhausted retries. Treat “ask Perplexity via Comet” as a **blocking** sub-step.
- After calling `comet_ask`, either:
  - **Wait** for the tool to return (it may take 15–30+ seconds), or
  - If the tool is async, use **`comet_poll`** until status is completed or failed.
- **Do not** assume success without a response. **Do not** proceed to the next step (e.g. editing code, answering the user) using “Perplexity will say …” or placeholder content. If you have not received a response, retry (see §4) or report failure.
- **Logic:** The sub-step “get answer from Perplexity via Comet” is **complete** only when: (a) you have received a non-empty, usable response from `comet_ask` or `comet_poll`, or (b) you have retried up to the limit and must report that Comet did not respond.

---

## 4. Comet crash or hang: retry and recovery

- If **`comet_ask` or `comet_poll`** fails, times out, or returns an error (e.g. “Could not find input element”, “Navigate to Perplexity first”, browser closed):
  1. **Do not** treat the task as failed yet. Assume the Comet browser may have crashed or disconnected.
  2. Call **`comet_connect`** to reconnect (and start Comet if needed).
  3. Call **`comet_ask`** again with the **same** (or equivalent) prepended prompt. Do not skip the step or change the user’s intent.
  4. **Repeat** until either: (a) you get a usable response, or (b) you have retried a reasonable limit (e.g. 3 attempts). After that, report to the user that Comet did not respond and suggest trying again later or checking that Comet is open.
- **Efficiency:** Use the **same** prompt on retry so the user’s request is not lost. Do not “continue without” the Perplexity response.

---

## 5. Collaborative role of Perplexity

- Treat Perplexity (via Comet) as a **buddy, project manager, research advisor, or coding assistant** when it makes sense: when the task benefits from web search, citations, or an external reasoning pass.
- What **Cursor** decides (prepend, when to call Comet, when to retry) is **not** required to be “discussed with Perplexity” first—that would add latency. Cursor decides; Perplexity answers. For **content** of the answer (e.g. “is this the right approach?”), you can send a follow-up `comet_ask` if the user or the task needs a second opinion.

---

## 6. Test prompts (to verify the setup)

Use these to confirm that prepending, waiting, and retry work as intended:

| Test | Prompt to send (Cursor prepends as above) | Expected |
|------|-------------------------------------------|----------|
| **Quick** | Prepend quick-style + “What is the capital of France?” | Short, 2–3 sentence answer. |
| **Research** | Prepend research-style + “What are the latest React 19 features and where are they documented?” | Answer with search, citations, summary. |
| **Debug** | Prepend debug-style + “Why might this throw? `const x = null; x.foo();`” | Step-by-step analysis and fix. |

- After each test, **wait** for the Comet response before concluding. If Comet hangs or errors, run **`comet_connect`** then **`comet_ask`** again with the same prompt (see §4).

---

## 7. Summary

- **Where:** `.cursor/rules/comet-mcp-usage.md` (this file).
- **What:** Cursor decides prepend (research/debug/quick), sends **one** `comet_ask` with prepended prompt, **waits** for response, **retries** on failure via `comet_connect` + `comet_ask` with same prompt.
- **Do not** continue without a response; do not assume Comet’s answer. Use the test prompts above to validate the flow.
