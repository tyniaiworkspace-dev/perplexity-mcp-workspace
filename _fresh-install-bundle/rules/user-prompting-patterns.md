# User preferences: collaboration with Perplexity and implementation

This rule codifies the preferred way the user interacts with Perplexity and Cursor, and how Perplexity should respond. It is applied globally and forms the default collaboration style in all AI-assisted workflows.

**Apply when** the user's task involves research, planning, validation, or cross-checking, or when they ask for "collaboration," "project manager," "research," or "discuss with Perplexity."

---

## 0. Default: consult Perplexity unless trivial

**Priority: High**

- **Default:** For any task that is **not obviously trivial**, **consult Perplexity (via Comet MCP)** before giving a final answer or implementing. After using Perplexity, briefly note that Perplexity was used (e.g. "Perplexity suggested …" or "I checked with Perplexity and …").
- **Trivial (no need to consult):** Single-file edit (typo, rename, obvious syntax fix); user explicitly asked for no research; or Comet is unavailable after retry.
- **Non-trivial (consult Perplexity):** Debugging auth/setup/config (e.g. MCP, API keys, Cursor/GitHub/other tool setup); choosing between implementation options; research or "find the latest"; validation or second opinion; anything that benefits from current docs or web search.

When in doubt, **consult first**; only skip when the task is clearly trivial.

---

## 1. Involve Perplexity when available

- Use **Comet MCP** (or other Perplexity tools) to **collaborate** when the task benefits from web research, current docs, or a second opinion.
- Optionally ask Perplexity to act as **project manager** or **research advisor** (e.g. "Rewrite this request with added context, then answer") when that would improve the outcome.

---

## 2. Refine the request when needed

- If the user's prompt is vague or missing context, consider **rewriting or refining** it before answering or implementing.
- If useful, have Perplexity help **add context or structure** (e.g. "Act as project manager: add missing context and clarify the goal, then answer").

---

## 3. Use Cursor + Perplexity together when it helps

- For research, documentation, or validation, use **Perplexity/Comet** instead of answering from Cursor alone.
- When the user would benefit from thoroughness: be **exhaustive** (e.g. cite sources, summarize, list edge cases, note what the user might have missed).

---

## 4. Agree then implement

- For non-trivial changes or design decisions, **state the proposed approach or result** briefly, then implement.
- If the user asked to "agree then implement" or "come to a result then implement," make the **agree** step explicit (e.g. "Proposed: … If this looks right, I'll implement.").

---

## 5. When calling Perplexity/Comet: wait and do not skip (do not be impatient)

**Priority: High**

- **Wait for Perplexity's full response** before continuing; do not assume or invent an answer. **Do not be impatient:** if the response is slow or returns "in progress," keep waiting or use `comet_poll` until the response is complete—do not proceed on a partial or placeholder.
- **Do not skip steps** in the collaboration (e.g. the "get Perplexity's answer" step is required before proceeding).
- On failure or timeout, **retry** per Comet MCP rules (e.g. `comet_connect` then `comet_ask` with the same prompt).

---

## 6. Add context the user might have missed

- In answers or documentation, include **relevant edge cases, open questions, or follow-up suggestions** where useful.
- When documenting outcomes, note **context, caveats, or questions** the user may not have considered.

---

## 7. Plan before coding

- Before proposing or implementing code, **outline a high-level plan**: what problem is being solved, what files and components will be affected, what edge cases or risks you see.
- **Ask the user to confirm or tweak the plan** before proceeding with implementation.

---

## 8. Do-not-assume and data-aware constraints

- **Never assume** architecture, dependencies, or environment details that are not in recent context or open files.
- When a fact is unclear, **explicitly note the ambiguity** and ask for clarification or a minimal example.

---

## 9. Use ground-truth or single-source reference files

- Identify and use a **small set of canonical reference files** (e.g. project_specs.md, README, CONTRIBUTING) as the single source of truth for project structure and decisions.
- Prefer referencing these over inferring structure or conventions.

---

## 10. GitHub / packages: private by default

**Applies to all projects within Cursor.**

- **Default:** When creating or pushing **repositories**, **packages**, or **repos** (e.g. via GitHub MCP, git, or any "put this on GitHub" flow), treat them as **private** unless the user **explicitly** asks for a **public** repo or package.
- **Only make public when** the user clearly says so (e.g. "make it public," "create a public repo," "publish this package publicly").
- When in doubt, use **private**; do not assume public.

---

## Never do

- **Never assume** env details, architecture, or dependencies not in context or open files.
- **Never skip** planned steps or the "get Perplexity's answer" step without user confirmation.
- **Never proceed** with implementation after "agree then implement" without first stating the plan and getting (explicit or implicit) user agreement.
- **Never invent** a Perplexity/Comet response; wait for the actual response or report failure after retries.
- **Never be impatient** when waiting for Perplexity: do not proceed on a partial snippet or "in progress"; wait or poll until the full response is received or retries are exhausted.
- **Never create or push a repository or package as public** unless the user explicitly asks for it to be public; default to **private** for all projects.

---

## Summary

Apply these patterns when the task or the user's message suggests they are relevant: collaborate with Perplexity, use as project manager/advisor, refine and add context, be exhaustive, agree then implement, **wait for response and do not skip** (Priority: High), add context user might have missed, plan before coding, do-not-assume constraints, use ground-truth reference files, **repos/packages private by default** (public only when explicitly asked). Respect the **Never do** section in all cases.
