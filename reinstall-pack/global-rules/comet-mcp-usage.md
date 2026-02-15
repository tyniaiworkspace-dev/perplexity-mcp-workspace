# Comet MCP Usage (Cursor → Perplexity via Comet) — Global

> **When using Comet MCP tools in any project**, follow these instructions so Cursor uses Perplexity/Comet optimally as a research advisor, project manager, and coding assistant. Applies globally across all projects.

---

## Scope

- **Applies:** In **every project** where Comet MCP is available. Use this rule whenever you call Comet MCP (`comet_ask`, `comet_connect`, `comet_poll`, etc.).
- **Goal:** Consistent prepending, mandatory wait for response, and retry on crash in all workspaces.

---

## 1. When to use Comet MCP

- Use Comet MCP when the user or the task needs **web research**, **current documentation**, **fact-checking**, or **Perplexity's search-grounded answers** (e.g. "find the latest …", "research …", "what's the best …").
- Use it when the user explicitly asks to "ask Perplexity" or "use Comet" or when you need a **buddy / project manager / research advisor** perspective that benefits from live search.
- Use Comet when **debugging or configuring external services** (e.g. MCP authentication "Bad credentials", API keys, Cursor/GitHub/other tool setup)—ask Perplexity for common causes and fix steps.
- **Default model in Comet** is assumed to be **Sonar** (recommended). User may have set Sonnet 4.5 or another model; prepended instructions still apply.

---

## 2. Prepended instruction (Cursor decides, one call)

- **Cursor alone** decides the **prepend** (research-like, debug-like, or quick-like) from the user's intent. Do **not** make a separate call to Perplexity just to "classify" the request—decide and send once.
- **Fastest and best:** Use simple heuristics, then send a **single** `comet_ask` with the full prompt (prepend + user question).

**Prepend rules:**

| If the request suggests… | Prepend (or similar) |
|-------------------------|----------------------|
| **Research / docs / "find out" / "what's the latest"** | *"Give a well-structured research answer: at least three distinct points or sources, brief citations where applicable, and a 1–2 sentence summary at the end. "* then the user's question. |
| **Debug / error / "fix this code" / "why does this fail"** | *"Answer in three explicit steps: Step 1 — what is wrong; Step 2 — why it happens; Step 3 — how to fix it (include a short example if helpful). "* then the code or question. If the user needs prose steps before code, add: *"Start with Step 1, Step 2, Step 3 in words, then add code if needed."* |
| **Quick fact / short answer / "in brief"** | *"Give a short, concise answer in 2–3 sentences, focusing only on the key point. "* then the question. |
| **Unclear or mixed** | Prefer one primary intent, or split into two `comet_ask` calls (one research-style, one debug-style). |

- No slash commands are used; the prepend is **plain natural language** at the start of the prompt.

---

## 3. Mandatory: wait for Perplexity's response (do not be impatient)

**Priority: High**

- **Do not be impatient.** Treat "ask Perplexity via Comet" as a **blocking** sub-step. Do **not** proceed to the next step until you have Perplexity's **full, usable response**.
- After calling `comet_ask`, **wait** for the tool to return (it may take 15–30+ seconds). If the tool is async or returns "in progress," use **`comet_poll`** repeatedly until status is **completed** or **failed**—do not stop after one poll or assume the response is complete from a partial snippet.
- **Do not** assume success without a response. **Do not** proceed using placeholder content, a one-line snippet, or "Perplexity will say…". **Do not** move on because the answer is taking long; wait or poll until you have the actual answer or have exhausted retries.
- The sub-step "get answer from Perplexity via Comet" is **complete** only when: (a) you have received a non-empty, **full** usable response from `comet_ask` or `comet_poll`, or (b) you have retried up to the limit and must report that Comet did not respond.

---

## 4. Comet crash or hang: retry and recovery

- If **`comet_ask` or `comet_poll`** fails, times out, or returns an error (e.g. "Could not find input element", "Navigate to Perplexity first", browser closed):
  1. **Do not** treat the task as failed yet. Assume the Comet browser may have crashed or disconnected.
  2. Call **`comet_connect`** to reconnect (and start Comet if needed).
  3. Call **`comet_ask`** again with the **same** (or equivalent) prepended prompt.
  4. **Repeat** until either: (a) you get a usable response, or (b) you have retried a reasonable limit (e.g. 3 attempts). After that, report to the user that Comet did not respond and suggest trying again later or checking that Comet is open.
- Use the **same** prompt on retry so the user's request is not lost.

---

## 5. Collaborative role of Perplexity

- Treat Perplexity (via Comet) as a **buddy, project manager, research advisor, or coding assistant** when it makes sense. Cursor decides prepend and when to call; Perplexity answers. No need to "ask Perplexity first" before every call—that would add latency.

---

## 6. Test prompts (to verify the setup)

| Test | Prepend + question | Expected |
|------|--------------------|----------|
| **Quick** | Quick-style + "What is the capital of France?" | Short, 2–3 sentence answer. |
| **Research** | Research-style + "What are the latest React 19 features and where are they documented?" | Answer with search, citations, summary. |
| **Debug** | Debug-style + "Why might this throw? `const x = null; x.foo();`" | Step-by-step analysis and fix. |

After each test, **wait** for the Comet response. If Comet hangs or errors, run **`comet_connect`** then **`comet_ask`** again with the same prompt (see §4).

---

## 7. Summary

- **Global:** This rule lives in `%USERPROFILE%\.cursor\rules\comet-mcp-usage.md` and applies in every project when Comet MCP is used.
- **What:** Cursor decides prepend (research/debug/quick), sends **one** `comet_ask` with prepended prompt, **waits** for response, **retries** on failure via `comet_connect` + `comet_ask` with same prompt.
- **Do not** continue without a response; do not assume Comet's answer.
