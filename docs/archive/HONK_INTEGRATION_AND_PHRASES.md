# Honk Integration & Custom Phrase Setup — PM Discussion

**Context:** Your Perplexity discussion recommended tightening three layers (MCP tool stack, editor/runtime, Perplexity wiring) and advised *not* investing heavily in a "middle model" like Honk until MCP tools and Perplexity orchestration are solid. You want to know how best to integrate Honk and what Honk phrase setup + standards to use.

**Current setup:** Cursor + Comet MCP (Perplexity) + GitHub MCP; global rules (prepends, wait-for-response, private-by-default); reinstall pack; C# and PoE2 overlay projects; no custom MCP tools yet (no analyze_log, file ingest, build/test bus).

---

## 1. How best to integrate Honk (timing, role, position)

**From Perplexity’s earlier advice:**  
“Don’t invest heavily in a second ‘middle model’ (Honk-style local LLM) until your MCP tools and Perplexity orchestration are solid.”

**Recommended integration:**

| Aspect | Recommendation |
|--------|----------------|
| **Timing** | Add Honk **after** you have a minimal “tool bus” (e.g. one or two of: project/context loader, build/test runner, or file-ingestor MCP). That way Honk phrases can trigger *meaningful* workflows (e.g. “run tests”, “load project”) instead of only opening apps. |
| **Role of Honk** | Treat Honk as **voice/shortcut layer only** at first: TTS (read Cursor/Perplexity outputs aloud) + **phrase triggers** that invoke Cursor or Perplexity (e.g. “Ask Perplexity …”, “Run last build”, “Open project X”). No local LLM in the loop until the stack is stable. |
| **Position vs Cursor & Perplexity** | Honk = **orchestration of when to call whom**: e.g. “Research this” → trigger Comet/Perplexity; “Fix this in code” → focus Cursor; “Read that back” → TTS. Perplexity remains the “research/orchestration brain”; Cursor remains the code editor; Honk is the voice-driven front-end that routes and reads. |

**Perplexity refinement (from discussion):** Add Honk **concurrently** with the minimal MCP tool bus, not after—so voice-driven micro-tasks and routing work from day one.

**Concrete next step:** Define 5–10 Honk phrases that map to “open Cursor”, “ask Perplexity”, “read last response”, “pause voice”, “run tests” (once you have an MCP for that). Add Honk in parallel with your first MCP tools so you can use voice routing from the start.

---

## 2. Customized Honk phrase setup + standards for your setup

**Suggested Honk phrases (customize wording to your taste):**

| # | Phrase (example) | Action |
|---|------------------|--------|
| 1 | “Hey Honk” / “Listen” | Wake Honk; next utterance is the command. |
| 2 | “Ask Perplexity …” / “Research …” | Trigger Comet MCP with the rest as the query (research prepend). |
| 3 | “Quick question …” | Trigger Comet with *quick* prepend (2–3 sentence answer). |
| 4 | “Open Cursor” / “Focus Cursor” | Bring Cursor to foreground. |
| 5 | “Read that back” / “Read last response” | TTS: read the last Cursor or Perplexity response. |
| 6 | “Pause voice” | Temporarily disable Honk TTS (e.g. during game or debugging). |
| 7 | “Push to GitHub” / “Back up repo” | Trigger GitHub MCP push (if you expose it via a Honk-callable action). |
| 8 | “Run tests” | When you have a build/test MCP tool: trigger test run, then read summary. |
| 9 | “Load project [name]” | When you have context-loader MCP: load that project/solution. |
| 10 | “Default to private” | Reminder/confirmation phrase (aligns with your “repos private by default” rule). |
| 11 | **“Start PoE2 overlay dev session”** | Golden path: load project, open key Cursor/VS Code layout, launch PoE2 with overlay, start listening for “Ask Perplexity”, “Run tests”, “Push to GitHub” for the session. (Perplexity suggestion.) |
| 12 | “Check overlay memory safety” | Trigger Perplexity to review recent C# code for memory-safe and anti-cheat-friendly patterns in the PoE2 overlay. |
| 13 | “Explain this overlay feature” | Read current file/selection and ask Perplexity to explain its role in the PoE2 overlay workflow. |
| 14 | “Generate overlay config template” | Ask Perplexity to create a C# DTO/config class for the PoE2 overlay, then open in Cursor for editing. |

**Standards — when to use Honk vs Perplexity vs Cursor:**

- **Honk:** Voice input and output; shortcut triggers; “read back”, “pause”, “ask Perplexity …”, “focus Cursor”. Use when you’re hands-free or want to queue research/quick questions without typing.
- **Perplexity (Comet):** Web research, “what’s the latest”, docs, multi-step reasoning, validation. Use when the task benefits from search, citations, or a second opinion (per your existing rules).
- **Cursor:** Code edits, file changes, refactors, applying patches, running terminal. Use when the action is in-repo or editor-centric.

**Rule of thumb:** Honk doesn’t replace Cursor or Perplexity; it’s the **voice interface** that decides *which* of them to invoke and reads results back.

---

## 3. What to ask Perplexity in the next round

- “Review the Honk integration timing and role above: would you add or change anything given Cursor + Comet + GitHub MCP and no custom MCP tools yet?”
- “Add 3 Honk phrase ideas we might have missed for a C# / PoE2 overlay and reinstall-pack workflow.”
- “Any standard we should add (e.g. a ‘work session’ phrase that opens Cursor + Comet + a specific project)?”

---

## 4. Summary

- **Integrate Honk** as a voice/shortcut layer *after* (or in parallel with) defining a minimal MCP tool or two; no local LLM until the stack is solid.
- **Honk’s role:** Trigger Perplexity vs Cursor, read responses aloud, pause TTS; keep Perplexity as research brain, Cursor as editor.
- **Phrases:** 10 example phrases above; add “Run tests” and “Load project” when you have the corresponding MCP tools.
- **Standard:** Honk = voice UI; Perplexity = research/orchestration; Cursor = code. Use back-and-forth with Perplexity to refine phrases and add a “golden path” (e.g. “work session”) once you have your MCP tool list.

---

## 5. Back-and-forth with Perplexity (summary)

- **Timing:** Perplexity recommended adding Honk **concurrently** with the minimal MCP tool bus (not after), so voice-driven micro-tasks and routing work from day one.
- **Golden path phrase:** “Start PoE2 overlay dev session” → load project, open layout, launch PoE2 + overlay, start listening for Ask Perplexity / Run tests / Push to GitHub.
- **Three extra phrases (PoE2 overlay–specific):**
  - “Check overlay memory safety” → Perplexity reviews C# for memory-safe and anti-cheat-friendly patterns.
  - “Explain this overlay feature” → read active file/selection, Perplexity explains role in overlay workflow.
  - “Generate overlay config template” → Perplexity creates C# DTO/config for overlay, open in Cursor.

You can extend the phrase list as you add MCP tools (e.g. analyze_log, file ingest) and add more “work session” phrases per project.
