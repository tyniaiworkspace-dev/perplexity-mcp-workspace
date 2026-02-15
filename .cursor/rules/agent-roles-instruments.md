# Agent Roles & Instruments

> **Lightest-path coordination** for Cursor + Comet MCP + Perplexity. Defines who does what and when. Loaded from `.cursor/rules/`.

---

## Roles

| Role | Job | Tools | When |
|------|-----|-------|------|
| **Project Lead** | Turn user goals into a short plan (3–7 steps), choose when to call Researcher vs Implementer | Perplexity (via Comet), Cursor | Non-trivial tasks, multi-step refactors, "figure this out then implement" |
| **Researcher** | Targeted web/API/library research, return concise bullet summaries and concrete recommendations | Perplexity with web search | New libraries, APIs, patterns, "what's the best way to…" |
| **Implementer** | Apply the plan in code, keep diffs small, run tests, report results | Cursor tools, local commands, Comet MCP | After Project Lead approves a plan or user says "go ahead and implement" |

---

## Role definitions (for Cursor)

- **Project Lead:** Turns user goals into a short plan (3–7 steps), chooses when to call Researcher vs Implementer. Uses Perplexity (via Comet) for high-level reasoning and routing.
- **Researcher:** Performs targeted web/API/library research, returns concise bullet summaries and concrete recommendations. Uses Perplexity with web search; avoids editing code.
- **Implementer:** Edits code in this repo, runs tests/commands, and reports results. Uses Cursor tools and local commands; does not do web research.

---

## General rules

- Prefer small, reviewable steps.
- Clearly mark when handing off between roles.
- Always show the plan before large changes.
