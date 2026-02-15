# Prompting patterns: analysis and list for global rules

**Purpose:** From your prompting throughout this project, these are the recurring patterns you use. Turning them into a **global rule** lets Cursor (and the agent) follow them by default so you don’t have to repeat the same instructions every time.

---

## 1. Patterns gleaned from your prompting

From the pathways doc, your requests, and the “user request” / “user question” summaries in the research, these patterns show up repeatedly:

| # | Pattern | What you typically ask (in your own words or equivalent) |
|---|--------|----------------------------------------------------------|
| **1** | **Collaborate with Perplexity** | “Collaborate with Perplexity,” “Discuss this with Perplexity,” “Collaborate and research with Perplexity,” “Use Perplexity’s availability.” |
| **2** | **Use Perplexity as project manager / advisor / buddy** | “Use Perplexity as project manager,” “research advisor,” “buddy,” “coding assistant,” “have Perplexity rewrite my prompt,” “act as project manager.” |
| **3** | **Discuss back and forth / deliberate** | “Discuss back and forth,” “discuss in depth,” “deliberation,” “back and forth with Perplexity,” “come to a good result through discussion.” |
| **4** | **Rewrite prompt and add context** | “Rewrite my prompt,” “improve my prompt,” “add missing context,” “add context I may have missed,” “correctly address this situation.” |
| **5** | **Be exhaustive / use full capabilities** | “Exhaustive research,” “use all three [Cursor, Perplexity, Comet],” “full capabilities,” “utilize Perplexity’s research capabilities and reasoning,” “harness all available resources.” |
| **6** | **Agree then implement** | “Discuss, come to a result, then implement,” “agree upon it and then implement,” “unless there are changes we need to address.” |
| **7** | **Document and don’t skip steps** | “Document outcomes,” “retry until communication is re-established without skipping steps,” “do not skip steps,” “wait for Perplexity’s response before continuing.” |
| **8** | **Consider what the user may have missed** | “Context I may have missed,” “questions I may have missed,” “suggestions I may have missed,” “context that would be relevant that I would have missed.” |

---

## 2. How these map to behavior (for a rule)

When you want these to happen **without** saying them every time, a global rule can tell the agent:

- **When the task involves research, planning, or cross-checking:** Involve Perplexity (via Comet MCP when available) as a collaborator—e.g. send a clear prompt, get an answer, use it in the response or plan. Optionally ask Perplexity to act as “project manager” or “research advisor” (e.g. “Act as project manager: rewrite this request and add context, then answer.”).
- **When the user’s request is vague or underspecified:** Consider rewriting or refining the request (and, if useful, having Perplexity help add context or structure) before answering or implementing.
- **When multiple systems are available (Cursor + Perplexity + Comet):** Use the relevant ones together (e.g. Cursor for code and orchestration, Perplexity/Comet for research and validation) instead of answering from Cursor alone when research or a second opinion would help.
- **Before implementing non-trivial changes:** Summarize the agreed approach or result and only then implement; if the user asked to “agree then implement,” treat the “agree” step explicitly (e.g. “Proposed approach: … If this looks right, I’ll implement.”).
- **When using Perplexity/Comet:** Wait for a response (or retry per Comet MCP rules); do not continue or assume an answer without one; do not skip steps in the collaboration (e.g. don’t skip the “get Perplexity’s answer” step).
- **When producing an answer or doc:** Include context, caveats, and “what you might have missed” where relevant (e.g. edge cases, open questions, follow-up suggestions).

---

## 3. Suggested global rule (short form)

You can add this (or a variant) to **User Rules** or to **`C:\Users\admin\.cursor\rules\`** so it applies in every project:

**Rule name (e.g. file):** `user-prompting-patterns.md` or paste under **Cursor Settings → Rules → User Rules**.

**Rule content (draft):**

```markdown
# User preferences: collaboration, Perplexity, and implementation

When the user's task involves research, planning, validation, or cross-checking:

1. **Involve Perplexity when available:** Use Comet MCP (or Perplexity tools) to collaborate—e.g. send a structured prompt, get an answer, and use it. Optionally ask Perplexity to act as "project manager" or "research advisor" (rewrite request, add context, then answer) when that would help.

2. **Refine the request when needed:** If the user's prompt is vague or missing context, consider rewriting or refining it (and, if useful, having Perplexity add context or structure) before answering or implementing.

3. **Use Cursor + Perplexity together when it helps:** For research, docs, or a second opinion, use Perplexity/Comet instead of answering from Cursor alone. Be exhaustive when the user would benefit (e.g. cite, summarize, list edge cases).

4. **Agree then implement:** For non-trivial changes or design decisions, briefly state the proposed approach or result and only then implement. If the user asked to "agree then implement," make the "agree" step explicit.

5. **When calling Perplexity/Comet:** Wait for the response (or retry per Comet rules); do not continue without a response or skip steps in the collaboration.

6. **Add context the user might have missed:** In answers or docs, include relevant edge cases, open questions, or follow-up suggestions where useful.
```

---

## 4. Optional: ask Perplexity to validate

When Comet is available, you can ask:

*“We extracted these user prompting patterns to add as a global Cursor rule: collaborate with Perplexity; use Perplexity as project manager/advisor; discuss back and forth; rewrite prompt and add context; be exhaustive and use full capabilities; agree then implement; don’t skip steps and wait for response; add context user might have missed. Any pattern you’d add or change for a global rule?”*

That refines the list and the rule text without you repeating the same instructions in every prompt.

---

## 5. Summary

- **Eight patterns** are listed in §1; they are the ones that recur in your prompting in this project.
- **§2** maps them to concrete behavior for the agent.
- **§3** is a **draft global rule** you can put in User Rules or in `C:\Users\admin\.cursor\rules\` so these behaviors apply by default and you can avoid repetition.
- **§4** suggests a short Perplexity check (when Comet works) to validate or extend the list.

If you want, the next step is to add the draft rule to your global rules (e.g. create `C:\Users\admin\.cursor\rules\user-prompting-patterns.md` with the content in §3) and optionally run the Perplexity validation in §4.

---

## 6. Perplexity collaboration outcome (additions and implementation)

*Queried Perplexity via Comet about the list and ways to optimize the setup. Connection succeeded; no changes were made to rules until the user confirms.*

### (A) Recommended additions to the pattern list (from Perplexity)

1. **Start with a plan before coding**
   - Before proposing or implementing code, always outline a high-level plan: what problem is being solved, what files and components will be affected, what edge cases or risks you see. Then ask the user to confirm or tweak the plan before proceeding.

2. **Apply explicit "do-not-assume" and "data-aware" constraints**
   - Never assume architecture, dependencies, or environment details that are not in recent context or open files. When a fact is unclear, explicitly note the ambiguity and ask for clarification or a minimal example.

3. **Ask for "ground-truth" or "single-source" reference files**
   - Identify and use a small set of canonical reference files (e.g. project_specs.md, README, or similar) so the agent has a single source of truth for project structure and decisions.

### (B) Ways to implement or structure the rules (from Perplexity)

1. **Add a short "Never do" section**
   - In the rule file, add a **## Never do** section listing hard constraints (e.g. "never assume env details", "never skip planned steps without user confirmation") so they cannot be quietly ignored.

2. **Use priority-signaling inside the rule**
   - Within the rule body, mark the most critical patterns (e.g. "Wait for response and do not skip steps") with a short **Priority: High**-style hint so the model can weight them when juggling multiple rules.

3. **Framing of the rule**
   - The rule can be framed as: "This rule file codifies the preferred way the user interacts with Perplexity and Cursor, and the way Perplexity should respond. It is applied globally and forms the default collaboration style in all AI-assisted workflows."

### Status

- **Discussion with Perplexity:** Done (via Comet). No connection issues this session.
- **Implementation:** Completed. The global rule `C:\Users\admin\.cursor\rules\user-prompting-patterns.md` was updated with (A) the three additions (plan before coding, do-not-assume constraints, ground-truth reference files), (B) the "Never do" section, and (B) priority hint (Priority: High on section 5). Framing was added at the top of the rule.
