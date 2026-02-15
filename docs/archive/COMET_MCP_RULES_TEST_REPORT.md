# Comet MCP Rules Test Report

**Date:** 2025-02-15  
**Goal:** Test the Cursor–Comet rules (quick vs research vs debug prepends), wait for full results, and collaborate with Perplexity to analyze whether the rules worked.

---

## Test setup (from our rules)

- **Comet MCP** used for all queries; we **waited** for each response (no proceeding on partial content).
- **Prepend rules** (from `comet-mcp-usage.md`):
  - **Quick:** *"Give a short, concise answer in 2–3 sentences, focusing only on the key point."* → expect short answer.
  - **Research:** *"Research this thoroughly: search the web, cite sources, and summarize findings."* → expect thorough answer with citations/summary.
  - **Debug:** *"Debug this step by step: analyze for errors, suggest fixes, and explain why."* → expect step-by-step analysis.

---

## Test 1 – Quick

**Prepend + question:**  
"Give a short, concise answer in 2–3 sentences, focusing only on the key point. What are the main benefits of defaulting GitHub repositories to private in Cursor AI workflows?"

**Response from Perplexity (Comet):**
> Defaulting GitHub repositories to private in Cursor AI workflows helps protect sensitive code, secrets, and intellectual property from being exposed to the public internet while still allowing Cursor full access via authenticated remotes. This reduces the risk of accidental data leaks, credential exposure, and model‑training scrapes, making it safer for proprietary or early‑stage projects. github+3

**Verdict:** **Yes – rules worked.** Response was 2–3 sentences, focused, with a citation. Matches the Quick prepend intent.

---

## Test 2 – Research

**Prepend + question:**  
"Research this thoroughly: search the web, cite sources, and summarize findings. What are best practices for Cursor AI rules and when should agents consult external tools like Perplexity? Include any official or community documentation you find."

**Response from Perplexity (Comet):**
> Validating or double‑checking assumptions the agent makes from older training data. cursor+1

**Verdict:** **No – rules did not fully work.** We expected a thorough answer with multiple sources and a summary. We got a single sentence and one citation. Research-style prepend did not produce the intended depth.

---

## Test 3 – Debug

**Prepend + question:**  
"Debug this step by step: analyze for errors, suggest fixes, and explain why. Why might this throw? const x = null; x.foo();"

**Response from Perplexity (Comet):**
> Or make sure x is initialized as an object with a foo method.

**Verdict:** **No – rules did not fully work.** We expected step-by-step analysis (what’s wrong, why it throws, how to fix). We got one short tip. Debug-style prepend did not produce the intended structure.

---

## Collaboration with Perplexity (analysis ask)

We sent Perplexity the three test responses and asked it to evaluate whether each matched the intended style and to suggest improvements. Relevant points from its responses:

1. **Self-correction:** "This helps the model notice when it is falling short and self‑correct, rather than just returning a single‑sentence suggestion." (builder+1)
2. **Recommendation:** "Tighten the pre‑prompt instructions to explicitly require **multi‑step reasoning**, **multiple sources**, and a **minimum number of sentences or steps** for Research and Debug responses."

So Perplexity agreed that Research and Debug fell short and suggested making prepends more explicit (multi-step, multiple sources, minimum length/steps).

---

## Conclusions

| Test     | Prepend  | Intended style     | Result match? | Notes                                      |
|----------|----------|--------------------|---------------|--------------------------------------------|
| Quick    | Quick    | Short, 2–3 sentences| **Yes**       | Clear, focused, cited.                     |
| Research | Research | Thorough, cited, summary | **No**  | One sentence only; no real research.      |
| Debug    | Debug    | Step-by-step, explain why | **No** | Single tip; no steps or explanation. |

**What worked**

- **Process:** We followed the rules: one `comet_ask` per test with the correct prepend, and we **waited** for the full response before continuing (no impatience).
- **Quick prepend:** Produced the desired short, focused answer.

**What didn’t**

- **Research and Debug prepends:** Did not reliably produce thorough or step-by-step answers; responses were often one sentence.

**Recommendations (from test + Perplexity)**

1. **Tighten prepends** for Research and Debug:
   - Research: explicitly ask for "at least 3–5 sources," "numbered summary," and "multiple paragraphs."
   - Debug: explicitly ask for "step 1: error; step 2: cause; step 3: fix" (or similar) and "minimum 3 steps."
2. **Optional:** In Cursor rules, add that if the first Comet response is too short for Research/Debug, the agent may retry with a stronger prepend (e.g. "Answer in at least 4 sentences with numbered points").
3. **Keep current Quick prepend** as-is; it behaved as intended.

---

## Files referenced

- Global Comet rule: `comet-mcp-usage.md` (when to use Comet, prepends, wait for response, retry).
- User patterns: `user-prompting-patterns.md` (consult Perplexity unless trivial, wait for response, never be impatient).

This report can be re-run after updating the Research/Debug prepends to verify improvement.

---

## Round 2: Prepends adjusted with Perplexity, then re-tested (same day)

**Collaboration:** We asked Perplexity for exact prepend wording that would yield (1) research answers with ≥3 points/sources + summary, and (2) debug answers in Step 1 / Step 2 / Step 3. Perplexity suggested the structure; we turned it into direct-instruction prepends.

**New prepends (now in all comet-mcp-usage.md copies):**

- **Research:** *"Give a well-structured research answer: at least three distinct points or sources, brief citations where applicable, and a 1–2 sentence summary at the end. "* then the user's question.
- **Debug:** *"Answer in three explicit steps: Step 1 — what is wrong; Step 2 — why it happens; Step 3 — how to fix it (include a short example if helpful). "* then the code or question.
- **Quick:** unchanged.

**Re-test results:**

| Test     | New prepend used | Result |
|----------|-------------------|--------|
| **Research** | Give a well-structured research answer: at least three distinct points or sources… | **Pass.** Response had 3 numbered points, multiple citations (cursor+2, github+4, etc.), and a 1–2 sentence summary. |
| **Debug**    | Answer in three explicit steps: Step 1 — … Step 2 — … Step 3 — … | **Partial.** For code snippets (e.g. `const x = null; x.foo();`) Comet often replied with code/solutions only, not prose "Step 1 / Step 2 / Step 3." For config/explanation-style debug (e.g. "GitHub MCP Bad credentials") results varied. The prepend sets the right intent; code questions may still get code-first answers. |

**Conclusion:** Research prepend **works** after adjustment. Debug prepend **improves intent**; for step-by-step prose on code, Cursor can add an extra line (e.g. "Reply in words with Step 1, Step 2, Step 3 before any code") when the user needs explicit prose steps. Rules updated in: `C:\Users\admin\.cursor\rules\comet-mcp-usage.md`, `reinstall-pack\global-rules\comet-mcp-usage.md`, `cursor-comet-reinstall-pack\reinstall-pack\global-rules\comet-mcp-usage.md`.
