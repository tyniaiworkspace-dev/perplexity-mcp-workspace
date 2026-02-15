# Comet MCP + Cursor: Using Perplexity Pro Claude Models

**Purpose:** Exhaustive research and collaboration (Cursor + Perplexity via Comet) on using Claude Sonnet 4.5 and Claude Opus 4.6 from Cursor through the Comet browser when Cursor Pro has exhausted access to those models.

---

## 1. Improved Project Brief (Project Manager Rewrite)

*Structured from your original request and refined with Perplexity (via Comet) as project manager.*

### A. Clear objectives

1. **Primary:** Determine whether Perplexity Pro provides usable (and ideally generous or “unlimited”) access to **Claude Sonnet 4.5** and **Claude Opus 4.6** within the **Comet browser** (sidebar / “Ask Comet to do anything”).
2. **Secondary:** Design and document **pathways** so **Cursor** can use those models indirectly by sending work through the **Comet MCP** (e.g. `comet_ask`) rather than Cursor’s native model selector.
3. **Operational:** Establish a **collaboration loop**: Cursor reasoning + Comet browser (research, scroll, interaction) + Perplexity (research/answers), with **retry on Comet failure** until communication is re-established (no skipped steps).

### B. Key questions to answer

**Model availability and limits**

- What access to Claude Sonnet 4.5 and Claude Opus 4.6 does Perplexity Pro provide across Web, Comet, and other clients (including reasoning mode and any Pro vs Max differences)?
- Within Comet, does the “Ask Comet to do anything” / sidebar assistant use the **same** model entitlements as Perplexity Pro on the web, or are there separate constraints?
- Are there explicit rate limits, daily caps, or hidden throttles on Claude Sonnet 4.5 and Claude Opus 4.6 usage for Pro when used through Comet, and can those be inferred from documentation, changelogs, or observed behavior?

**Integration with Cursor via Comet/MCP**

- Can Cursor call Perplexity/Comet indirectly via MCP, browser automation, or HTTP APIs that are permitted by Perplexity’s terms and technical setup?
- Is there an official or community-supported way to expose Comet/Perplexity as an MCP server or HTTP endpoint that Cursor can treat as a tool?

**Terms and automation**

- Are there terms-of-service constraints on automating requests from Cursor through Comet/Perplexity that might affect how aggressively you can offload work?

### C. Constraints and context

- **Cursor Pro:** Your Cursor Pro allocation for Claude Sonnet 4.5 / Claude Opus 4.6 is exhausted; Cursor is prompting for additional payment to use those models directly.
- **Perplexity Pro:** You have an active Perplexity Pro subscription ($20/month or equivalent).
- **Comet:** Comet is Perplexity’s “personal AI assistant” browser; the Comet MCP connects Cursor to that browser (e.g. `comet_connect`, `comet_ask`, `comet_screenshot`, `comet_poll`).
- **Acceptable trade-off:** A “janky” but working flow (e.g. Cursor → Comet MCP → Perplexity in browser) is acceptable if it reliably uses your Perplexity Pro entitlements.

### D. Success criteria

- A clear answer on **whether** and **how much** you can use Claude Sonnet 4.5 and Claude Opus 4.6 in Comet with Perplexity Pro (limits, caps, “unlimited” or not).
- At least one **documented, reproducible pathway** for Cursor to route requests through Comet so that Perplexity (and thus those models) do the work.
- **Retry/recovery procedure** when Comet MCP or the browser fails (reconnect and continue without skipping steps).
- **Best-practice and limitation notes** for long-term use (ToS, rate limits, when to prefer Cursor native vs Comet).

### E. Step-by-step execution plan

1. **Clarify entitlements:** Use Comet + Perplexity (and official docs/help) to confirm which models Pro includes in Comet and whether Comet Pro usage is “unlimited” or capped.
2. **Map Comet MCP capabilities:** Enumerate Comet MCP tools (ask, screenshot, poll, etc.) and how they map to “using” a specific model in the Comet UI (e.g. model dropdown).
3. **Design Cursor→Comet pathway(s):** Define flows (e.g. “user asks in Cursor → Cursor calls `comet_ask` with a prompt → Comet/Perplexity responds using selected model → Cursor surfaces answer”).
4. **Document limitations:** Usage caps, ToS, latency, reliability, and when to fall back to Cursor’s built-in models.
5. **Implement retry logic:** In Cursor rules or agent instructions: if Comet doesn’t respond (e.g. browser crash), reattempt connection (e.g. `comet_connect` / `comet_ask`) until results and communication are re-established; do not skip steps.
6. **Validate and iterate:** Test the pathway end-to-end; refine prompts and tool usage based on Comet/Perplexity behavior.

---

## 2. Research: Perplexity Pro and Comet Usage Limits

### 2.1 Perplexity Pro (web product)

- **Consumer Pro** ($20/month) typically includes **300+ Pro queries per day** on the web product (cited in comparisons; exact number can vary by region and time).
- Pro includes access to **advanced models** such as GPT-5.2 and **Claude 4.5**-series models (e.g. Sonnet 4.5, Opus 4.5/4.6 when available), with deep research capabilities.
- **Official help:** [What advanced AI models are included in my subscription?](https://intercom.help/perplexity-ai/en/articles/10354919-what-advanced-ai-models-are-included-in-a-perplexity-pro-subscription) — definitive source for which models are “included” and any product-level caps.

**Conclusion (web):** Pro is **not** “unlimited” on the main Perplexity web product; it’s on the order of hundreds of Pro queries per day. Exact caps for Claude Sonnet 4.5 / Opus 4.6 are best confirmed in that help article or in-app.

### 2.2 Comet browser with Pro

- **Comet** is a separate client (browser) that uses your **Perplexity account**; when signed in with **Perplexity Pro**, Comet’s AI assistant (sidebar / “Ask Comet to do anything”) gets **Pro model access**.
- **Comet FAQ (Oct 2025):** For **Pro users**, Comet explicitly states **“unlimited”** for:
  - GPT-4  
  - **Claude 3.5 Sonnet**  
  - Gemini Pro  
  plus file upload (PDFs), advanced research mode, etc.
- **Model names in UI:** You reported seeing **Claude Sonnet 4.5** and **Claude Opus 4.6** in the Comet model dropdown. That suggests Comet has been updated to newer Claude versions; the **entitlement idea** is the same: with Pro, those options are available in Comet. Multiple third-party summaries state that **Comet Pro users get unlimited queries** for those advanced models (no daily limit stated for Comet itself).

**Conclusion (Comet):** With Perplexity Pro, Comet’s AI assistant is described as **unlimited** for the listed Pro models (including Claude). So in practice, **within Comet**, you likely have **no strict per-day cap** like the ~300 on the web; the main limit may be fair-use or backend rate limits rather than a published “X queries per day” for Comet. For Claude Sonnet 4.5 and Opus 4.6 specifically, treat Comet as “Pro-included and effectively unlimited” unless you hit an in-app message or throttle.

### 2.3 API vs product

- **Perplexity API** (docs.perplexity.ai, rate limits, usage tiers) applies to **API keys and programmatic access**, not to the **consumer Pro subscription** used in the Comet or web UI. So API tier limits do **not** directly define your Comet Pro usage.

---

## 3. Pathways: Using Those Models from Cursor via Comet MCP

### 3.1 How Cursor can “use” Comet’s models

- **Cursor** does **not** replace its own model with Claude-over-Comet at the Cursor UI level. There is no built-in “choose Comet as provider” in Cursor.
- **What you can do:** Use **Comet MCP** so that **this agent (in Cursor)** sends prompts to the Comet browser; Comet (and thus Perplexity with your chosen model) answers. So “using those models” means: **Cursor agent → Comet MCP → Comet browser (Perplexity with Claude Sonnet 4.5 / Opus 4.6) → answer back to Cursor.**

### 3.2 Practical pathway (recommended)

1. **Ensure Comet is running** and signed in with your Perplexity Pro account.
2. **In Cursor**, when you want **Claude Sonnet 4.5 or Claude Opus 4.6** (e.g. for heavy reasoning, code, or research):
   - **You** (or the agent on your behalf) **call Comet MCP**:
     - `comet_connect` if needed (or rely on existing connection).
     - `comet_ask` with a **clear, self-contained prompt** that states the task and, if the Comet UI allows, you can **pre-select the model** in the Comet sidebar (Sonnet 4.5 or Opus 4.6) before or after; the MCP may not set the model itself—so the **model in use is whatever is currently selected in Comet**.
   - Wait for the answer (use `comet_poll` if the tool is async).
   - If **no response** (e.g. timeout, browser crash): **retry**: `comet_connect` then `comet_ask` again until you get a response; do not skip steps or assume failure permanently.
3. **Use the returned text** in Cursor: the agent can summarize, edit code, or continue the conversation based on Comet’s reply.

**Janky part:** The “model selection” is in the **browser UI**. So either:
- You (or a one-time setup) set the Comet dropdown to Claude Sonnet 4.5 or Opus 4.6 and leave it there for the session, or  
- Future Comet MCP or Perplexity API might support model selection in the request; today, treat it as “whatever model is selected in Comet.”

### 3.3 Alternative ideas (for later)

- **Perplexity API:** If you had an API key and the right tier, Cursor could call Perplexity’s API from a custom tool or MCP server; that would be a different path (API quota, not Comet UI). Not required for the Comet path.
- **Browser automation beyond MCP:** Theoretically you could automate “click model dropdown → choose Opus 4.6” then “ask,” but that’s fragile and not needed for the basic “use whatever’s selected” flow above.
- **Expose Comet as MCP/HTTP:** There is no standard “Comet-as-MCP-server” that Cursor talks to; the **Comet MCP** is the one that **drives** the Comet browser. So the only supported path today is: Cursor → Comet MCP → Comet browser.

### 3.4 Retry and recovery (no skipped steps)

- **If `comet_ask` or `comet_poll` fails or times out:**
  1. Call `comet_connect` to re-establish the browser connection (and start Comet if needed).
  2. Retry `comet_ask` with the **same** (or equivalent) prompt so the task is not dropped.
  3. Repeat until you get a usable response or a clear, unrecoverable error.
- **Agent instructions / Cursor rules:** Document this as: “When using Comet MCP for Perplexity/Claude, on failure or timeout reattempt connection and the same query until communication is re-established; do not skip steps or report success without a response.”

---

### 3.5 Can we prompt Comet to pick the specific model? (Three-way research)

**Research question (rewritten with context):** Is there any supported or reliable way—using Comet MCP or by querying/controlling the Comet browser—to cause Comet to pick a specific model (e.g. Claude Sonnet 4.5 vs Claude Opus 4.6) for a given query? In particular, can we use Comet's ability to click and use its own browsing capabilities to select the model in the UI before or as part of answering?

**Collaboration:** Cursor, Perplexity (via Comet), and Comet's in-browser capabilities were used together:

- **Perplexity (via Comet):** Rewrote the user prompt into a structured research brief; confirmed that Comet MCP does not expose low-level browser control (no direct click/DOM APIs); Cursor can only send high-level natural-language goals; the open question was whether Comet's "agentic" behavior could operate on Comet's **own** sidebar UI (the model dropdown).
- **Cursor:** Enumerated Comet MCP tools (`comet_ask`, `comet_connect`, `comet_screenshot`, `comet_poll`, `comet_mode`) and confirmed there is no `comet_click` or model parameter—only high-level prompts.
- **Comet's abilities:** Comet can navigate, click, scroll, and interact with **web pages**; the model dropdown is part of the **browser chrome / assistant UI**, not the page content.

**Findings:**

1. **You cannot prompt Comet to change the model.** Including instructions in the prompt like "First select Claude Opus 4.6 from your model dropdown, then answer..." does **not** result in Comet changing the model. Perplexity (in Comet) stated explicitly: *"This is a deliberate security and product design boundary"* and *"Chain calls, take screenshots, etc., but not change the model directly."*
2. **Reason:** The model dropdown is part of the **browser/assistant UI** and is **not exposed** to the in-page assistant. Prompts have no permission to alter it—by design.
3. **Recommended way to ensure a specific model is used:** **Manually select** that model in Comet's model picker (the dropdown next to the input bar or in agent settings) **before** or **while** starting the conversation. Confirm the chosen model label is shown in the input bar or assistant settings.

**What Cursor can do instead:** Cursor can **chain** multiple `comet_ask` calls and use `comet_screenshot` to capture the current Comet UI. So Cursor could, in principle, (1) take a screenshot, (2) infer or remind which model is currently selected (if visible), and (3) ask the user to switch the model in Comet if a different one is desired—but Cursor **cannot** change the model via prompt or MCP.

### 3.6 Can prompt wording trigger or influence which model is used? (Language-based triggering)

**Research question (rewritten with context):** Can the prompt sent to Perplexity through Comet MCP be **worded** in a way that triggers or influences which model handles the query? For example: if the prompt is about **coding**, might the system pick **Sonnet**; if about **reasoning**, might it pick **Opus**? The goal is to use **language**—how we phrase the query—so that Comet's own capabilities (understanding the query and selecting the best model for the task) result in a specific model being used, without touching the UI.

**Collaboration:** Cursor, Perplexity (via Comet), and external research were used:

- **Perplexity (via Comet):** Was asked whether it has automatic model-selection logic based on prompt content; suggested hypothetical phrasing for "deep reasoning" (e.g. "senior reasoning assistant", "exhaustive step-by-step analysis") and was asked directly whether the answering model depends on prompt wording or only the dropdown.
- **Cursor:** Ran test prompts (coding-style vs reasoning-style), then asked a direct documentation question: "Does the model that answers depend on (a) prompt content or (b) only the Comet dropdown?"
- **Web research:** No documented "Comet automatic model selection router" for consumer Comet; Perplexity API supports model fallback chains but that is API-side, not Comet UI. OpenRouter has content-based auto-routing elsewhere—not in Comet.

**Definitive finding (from Perplexity in Comet):**

**"The model that answers is determined only by which model is selected in Comet's model dropdown, not by the wording or content of the prompt."**

So **language-based triggering does not work** in Comet's current design. Phrasing the prompt for "coding" vs "reasoning" does **not** cause Comet to switch between Sonnet and Opus. The only control is **manual selection in the dropdown**.

**What still helps:** Prompt wording can improve the **quality** of the answer from whichever model is already selected. For example, if **Opus** is already selected in Comet, asking for "exhaustive step-by-step logical analysis and justify every conclusion" can elicit stronger reasoning from that same model. That does not *select* the model—it only shapes how the selected model responds. For **Cursor → Comet** workflows: choose the model once in Comet's dropdown for the session (e.g. Opus for reasoning-heavy work, Sonnet for code/speed), then phrase prompts to get the best out of that model.

### 3.7 Which single model to set in Comet for Cursor→Comet MCP (Opus vs Sonnet)

**Question:** In "Ask Comet to do anything," the user can manually select Claude Sonnet 4.5 or Claude Opus 4.6. If they must **pick one** and leave it set for all back-and-forth queries from Cursor through Comet MCP, which model is best? Does selecting Opus mean Opus "uses" Sonnet internally for efficiency, or are they separate?

**Clarification (from Perplexity in Comet):**

- **Opus and Sonnet are separate models.** When the user selects "Claude Opus 4.6" in Comet's model dropdown, Opus runs as the chosen model and **does not delegate to or call Claude Sonnet internally**. Selecting Sonnet means only Sonnet runs. There is no hidden "Opus uses Sonnet" behavior—so there is no benefit from selecting Opus in the hope that Opus will "use Sonnet's capabilities" for efficiency; you get the model you select, only.

**Recommendation (from Perplexity in Comet + external comparison):**

- **For mixed use (coding + reasoning + research) from Cursor→Comet with only one model set:** **Set Claude Opus 4.6.** Opus is Anthropic's flagship, most advanced reasoning model and is designed for the most demanding analytical and agentic tasks, including complex coding workflows. You get the best overall capability for back-and-forth dialogue that may include both code and deep reasoning.
- **When to prefer Sonnet instead:** Set **Claude Sonnet 4.5** only if the main constraint is **speed/latency** on many quick, lightweight queries (e.g. lots of short factual lookups). Sonnet is faster and excellent for routine coding; use it when "mostly fast, simple questions" and you want snappier responses.
- **Rule of thumb:** If mostly heavy reasoning, coding, or research → set **Opus**. If mostly fast, simple questions and speed matters most → set **Sonnet**.

**Note:** In Comet, **Claude Opus 4.6 may require a Perplexity Max** subscription; with **Pro only**, the dropdown may prompt to upgrade when selecting Opus. So Pro users effectively have **Sonnet 4.5** for Claude in Comet. See §3.8 for what you get with Sonnet on Pro.

### 3.8 Pro vs Max in Comet; Sonnet + Perplexity’s full stack (Pro user)

**Context:** With **Perplexity Pro** (not Max), selecting **Claude Opus 4.6** in Comet’s model dropdown prompts an upgrade to Perplexity Max. So with **Pro only**, the user effectively has access to **Claude Sonnet 4.5** for the Claude models in Comet, not Opus.

**Question:** When a Pro user selects **Sonnet 4.5** in Comet, are they limited to “just” Sonnet’s raw capability, or do they get Sonnet **plus** Perplexity’s full reasoning, research, and product capabilities?

**Answer (from Perplexity in Comet, back-and-forth):**

- **Selecting Sonnet in Comet with Pro is not limiting to just Sonnet.** You get **Sonnet 4.5 plus Perplexity’s full capabilities.** Sonnet is the underlying reasoning engine; Perplexity’s complete infrastructure augments it.

**What Perplexity adds on top of Sonnet in Comet:**

- Real-time **web search and retrieval**
- **Inline citations**
- **Multi-step reasoning orchestration**
- **Cross-tab intelligence** (e.g. analyzing content across open tabs)
- **Task automation** (autonomous navigation, form-filling, clicking, typing)
- **File analysis**
- **Calendar and email integration** (where available)
- **Personalization through memory**
- **Comet’s full agentic framework** (browser automation, multi-step task execution)

**One-sentence summary:** When you select Sonnet in Comet as a Pro user, you get **Sonnet plus Perplexity’s full reasoning, search, and agentic capabilities**—you are not limited to Sonnet’s capability in isolation; you get Sonnet as the decision-making engine inside Perplexity’s full product stack.

---

## 4. Summary of Findings

| Topic | Finding |
|-------|--------|
| **Perplexity Pro (web)** | ~300+ Pro queries/day; includes Claude 4.5-series (e.g. Sonnet 4.5, Opus 4.5/4.6). Not “unlimited” on web. |
| **Comet with Pro** | Comet FAQ and third-party sources describe **unlimited** use of Pro models (GPT-4, Claude 3.5/4.x, Gemini Pro) in the Comet assistant. So **in Comet**, you effectively have unlimited access to those models subject to fair use. |
| **Claude Sonnet 4.5 / Opus 4.6 in Comet** | You see them in the model dropdown; with Pro they are available. Treat as “unlimited in Comet” unless you observe throttling or a limit message. |
| **Cursor → Comet** | Cursor uses **Comet MCP** (`comet_connect`, `comet_ask`, `comet_poll`, etc.) to send prompts to the Comet browser; the **model used** is the one selected in the Comet UI. No way in Cursor to “switch” the main editor model to Comet; you use Comet as a **tool** from this agent. |
| **ToS / automation** | Perplexity/Comet ToS should be checked for “automation” or “bot” use. Using Comet MCP from Cursor is a form of automation; staying within normal “one user, one session” usage and retrying on failure is a conservative approach. For “aggressive” offloading, confirm with Perplexity. |

---

## 5. Recommended Next Steps

1. **Confirm in Comet:** In the Comet sidebar, set the model to Claude Sonnet 4.5 or Opus 4.6 and run several long queries; see if you ever get a “limit reached” or throttle message. That validates “unlimited in Comet” in practice.
2. **Use the pathway daily:** When Cursor’s native Claude allocation is used up, phrase the next task as a prompt and send it via `comet_ask`; use the reply in Cursor. Add a short **Cursor rule or project note** that says: “For Claude Sonnet 4.5 / Opus 4.6 when Cursor Pro is exhausted, use Comet MCP (comet_ask); retry on failure until response.”
3. **Add retry to your workflow:** In your agent instructions or .cursor rules, add the retry/reconnect procedure above so every Comet use follows it.
4. **Optional:** Check Perplexity Help and Comet FAQ periodically for updates on model names (4.5 vs 4.6) and any new “unlimited” or cap wording.

---

## 6. Comet model comparison: which model to select (Pro user, Cursor→Comet MCP)

*From collaboration with Perplexity via Comet + web research. Comet dropdown (Pro) includes: Sonar, Gemini 3 Flash, Gemini 3 Pro, GPT-5.2, Claude Sonnet 4.5 (with Thinking toggle), Claude Opus 4.6 [Max], Grok 4.1, Kimi K2.5.*

### 6.1 Benefits and best use per model

| Model | Best use / benefit |
|-------|---------------------|
| **Sonar** | Perplexity’s **native** model; **automatic real-time web search**. For **research-heavy** workflows, Sonar gives the **tightest integration** with Perplexity. |
| **Gemini 3 Flash** | Fast, efficient; good for quick answers and lightweight tasks. |
| **Gemini 3 Pro** | Strong reasoning and coding; large context; good for complex analysis. |
| **GPT-5.2** | Top-tier reasoning and coding; adaptive routing; strong all-rounder. |
| **Claude Sonnet 4.5** | Excellent coding and routine reasoning; **balanced speed–quality**: fast in standard mode, thorough with **Thinking** ON. Gets **Perplexity’s full stack** (search, citations, orchestration) on top. |
| **Claude Opus 4.6** | Max-tier; flagship reasoning and complex coding; requires **Perplexity Max**. |
| **Grok 4.1** | Strong reasoning; large context; agentic-style workflows. |
| **Kimi K2.5** | **Hosted in the US** by Perplexity (own inference stack): better latency/reliability; good for long code analysis; cost-effective. |

### 6.2 Thinking toggle (Claude Sonnet 4.5)

- **What it does:** When **ON**, it enables **extended thinking** (reasoning mode): the model spends more time breaking down problems and exploring approaches before answering. You can see a “Thinking” indicator and sometimes expand the thought process.
- **Best for:** Complex problem-solving, multi-step analysis, coding challenges, detailed planning.
- **Trade-off:** More thorough when ON; faster when OFF. No separate “usage cap” for Thinking in Comet beyond normal Pro usage.
- **In Comet:** Same model (Sonnet 4.5); toggle only changes whether extended reasoning is used for that conversation/session.

### 6.3 Limitations when using Comet via Cursor MCP

- **Queries from Cursor go through Comet’s API**, not the full interactive browser UI. So you get **model responses** but **may not** get:
  - **Tab-aware context** (Comet seeing your open tabs)
  - **Browser agent actions** that need UI interaction (e.g. composing in Gmail, scheduling in calendar, making purchases through web interfaces)
- **Pro vs Max:** Opus 4.6 shows a **Max** badge; Pro users select from the other models (e.g. Sonnet 4.5, Sonar, Gemini, GPT-5.2, Grok, Kimi).

### 6.4 Single-model recommendation (Pro user, one setting)

- **If you must pick one model and leave it** for mixed use (coding + research) from Cursor→Comet MCP with **Pro only**:
  - **Recommendation: Claude Sonnet 4.5** (with **Thinking OFF** by default for speed; turn **Thinking ON** when you need deeper reasoning for a task).
  - **Why:** Sonnet 4.5 gives you strong coding and reasoning **plus** Perplexity’s full stack (search, citations, orchestration). It’s the best single choice on Pro without Max. Thinking toggle lets you trade speed vs depth without switching model.
- **Alternative for research-first use:** **Sonar** — tightest integration with Perplexity’s native search and research; choose it if most queries are web/research-heavy.
- **Optional (Comet UI only):** In the Comet **browser**, you can use **Comet Shortcuts** (custom prompts with a pre-configured model) to avoid manual switching, e.g. `/research` → Sonar, `/debug` → Sonnet 4.5 Thinking ON, `/quick` → Sonnet 4.5 Thinking OFF. **When using Cursor→Comet MCP, these slash commands are not triggered** (see §6.6).

### 6.5 Context and caveats

- **Sonar vs others:** Sonar is Perplexity’s native model with built-in search; other models (GPT, Claude, Gemini, Grok, Kimi) are third-party LLMs and get **Comet’s search added on top**. For research-heavy workflows, Sonar = tightest integration.
- **Kimi K2.5 “Hosted in US”:** Perplexity hosts Kimi on their own US inference stack → better control over latency, reliability, and security; can be better for long-running code analysis.
- **Model selection strategy:** Consider Comet Shortcuts for different workflow types so you optimize for both speed and quality without manually changing the dropdown every time.

### 6.6 Comet Shortcuts when using Cursor→Comet MCP (slash commands, content-aware tagging, one vs multiple prompts)

*From collaboration with Perplexity via Comet. Rewritten user goal: use /research, /debug, /quick (or equivalent) when sending queries via MCP to switch capabilities or models; set Cursor up to tag the right command per query; determine whether one prompt can combine "research this, debug this" or we must split.*

**Do slash commands work when the prompt is sent via MCP?**

**No.** When Cursor sends a prompt to Comet via `comet_ask` (MCP), the text is routed to the Comet assistant as an **API-style message**, not inserted into Comet’s chat input bar. Shortcut parsing is driven by the **Comet UI input bar and shortcut selector**, not by the text in MCP payloads. So a leading `/research`, `/debug`, or `/quick` in the prompt **does not** invoke the shortcut or switch model/settings. The only thing that applies for MCP-sent prompts is the **model currently selected in the Comet dropdown** (and any global Comet settings).

**What are /research, /debug, /quick?**

They are **user-defined** (or library) shortcuts, not built-in reserved commands. You create them in Comet’s shortcut settings and assign a trigger name, default prompt, and associated model/search mode. Their behavior depends on how you configured them in the browser; they are not hard-coded by Comet.

**One prompt vs multiple (research + debug in one go)?**

- **Prefer separate MCP calls** when the work is clearly different (e.g. one research task, one debug task). Send one `comet_ask` with a research-style request, then another with a debug-style request. That gives Comet (and the selected model) a clear single intent per call and better results.
- **Use one prompt only** when the user explicitly wants a single combined response (e.g. “Research best practices for X and then debug this code: [snippet]”). The model can handle both in one answer, but for clarity and best use of “research” vs “debug” behavior, splitting is usually better.

**Content-aware tagging from Cursor when using MCP**

We **cannot** trigger Comet Shortcuts via MCP. We **can** get the **effect** of research-like, debug-like, or quick-like behavior by **wording the prompt** and having Cursor **prepend the right instruction** based on its reasoning about the user’s request:

- **Research-like:** Prepend instructions such as: *“Research this thoroughly: search the web, cite sources, and summarize findings.”* or *“Find and summarize the latest information on: …”*
- **Debug-like:** Prepend instructions such as: *“Debug this step by step: analyze for errors, suggest fixes, and explain why.”* or *“Analyze this code for bugs and suggest corrections.”*
- **Quick-like:** Prepend instructions such as: *“Give a short, concise answer in 2–3 sentences, focusing only on the key point.”*

Cursor can use its own reasoning to decide which style to prepend (e.g. “find documentation” → research-like, “fix this error” → debug-like, “quick summary” → quick-like). The **model** in Comet stays whatever is selected in the dropdown; only the **behavior** of that model is steered by the prompt.

**Edge cases and limits**

- **Ambiguous queries:** If the user’s message mixes research and debug (e.g. “research React 19 and fix this snippet”), Cursor can either (a) split into two MCP calls (one research-style, one debug-style) or (b) send one prompt that explicitly asks for both (“First research … then debug …”). Splitting is usually cleaner.
- **Slash in the question:** If the user’s text contains a slash (e.g. “path/to/file”), there is no conflict: we are not relying on Comet to parse slashes as shortcuts when using MCP; we are only prepending natural-language instructions.
- **Changing model for a query:** The only way to change the **model** for an MCP-sent query is for the user to **manually select** the model in Comet’s dropdown before the session (or between sessions). There is no MCP parameter or prompt prefix that switches the model.

**Summary**

- **Shortcuts (/research, /debug, /quick):** Work only in the Comet **browser** input bar; **not** triggered when the prompt is sent via Cursor MCP.
- **Best approach for Cursor→Comet MCP:** (1) Set one model in Comet’s dropdown for the session (e.g. Sonnet 4.5 or Sonar). (2) Have Cursor prepend a short, natural-language instruction (research-like, debug-like, or quick-like) to each prompt based on the user’s intent. (3) Prefer separate `comet_ask` calls for distinct research vs debug tasks; use one combined prompt only when the user explicitly wants a single multi-part response.

---

### 6.7 Optimal setup: no Comet/Perplexity slash setup needed; default model and who decides the prepend

*From collaboration with Perplexity via Comet. User question: Does any slash or setup need to be implemented in Perplexity or Comet so the prepended prompt is "placed in the Comet search bar" when sent via MCP? What default model (Sonar vs Sonnet 4.5)? Should Cursor decide the prepend or ask Perplexity first? Optimal setup recommendation.*

**1. Is any setup required in Perplexity or Comet for prepending via MCP?** No. When Cursor sends a prepended prompt via `comet_ask`, it sends a single chat-style message to the assistant; no Comet slash or UI shortcut is invoked, and nothing is "placed in the search bar." No new setup is required in Perplexity or Comet. Prepending is entirely on the Cursor side.

**2. Default model: Sonar vs Sonnet 4.5.** Recommendation: **Sonar as default.** For mixed use with prepended instructions, Sonar is search-first, instruction-following, fast, and factuality-optimized. Use Sonnet 4.5 only for heavier reasoning threads (manually switch and turn Thinking ON).

**3. Who decides the prepend?** Recommendation: **Cursor alone** decides and sends once. Avoid a two-step "ask Perplexity to classify, then send"—adds latency and cost without materially improving prepend quality given Cursor's context.

**4. Optimal setup.** Default model in Comet: **Sonar.** Cursor decides prepend (e.g. error context → "Debug …", docs question → "Research …", short question → "Quick …") and sends one `comet_ask`. No Comet/Perplexity setup needed. Use Sonnet 4.5 + Thinking ON manually for heavy reasoning when needed.

**5. Rewritten user goal.** Lock in Cursor→Comet MCP with Cursor prepending instruction prefixes. No slash/setup needed in Perplexity or Comet. Best default: Sonar. Cursor alone decides prepend and sends once. Keep Sonar as set.

---

### 6.8 Cursor instructions: where, what, wait-for-response, crash recovery, test prompts

*User request: Set up Cursor so it uses Perplexity/Comet optimally; instructions for prepend, waiting for response, and handling Comet crash/hang; test prompts to verify; improve prompt and collaborate with Perplexity.*

**Where to set instructions in Cursor**

- **Location:** `.cursor/rules/comet-mcp-usage.md` in this project. Cursor loads rules from `.cursor/rules/` automatically. The file **comet-mcp-usage.md** contains the full instructions for Comet MCP usage.
- **What it covers:** When to use Comet MCP; prepend logic (research/debug/quick) with Cursor deciding in one call; **mandatory wait for Perplexity’s response**; retry and recovery when Comet crashes or hangs; test prompts; summary.

**What the instructions say (summary)**

1. **When to use Comet:** For web research, current docs, fact-checking, or when the user asks for Perplexity/Comet as a research advisor or project manager.
2. **Prepend:** Cursor decides research-like, debug-like, or quick-like from the user’s intent and prepends one short instruction, then sends a **single** `comet_ask` with the full prompt. No separate “ask Perplexity to classify” step.
3. **Wait for response (mandatory):** Do **not** continue the task until a usable response is received from `comet_ask`/`comet_poll` or retries are exhausted. The sub-step “get answer from Perplexity via Comet” is complete only when there is a response or a confirmed failure after retries. Do not assume or invent an answer.
4. **Crash/hang recovery:** On failure or timeout, call `comet_connect` then `comet_ask` again with the **same** prompt. Repeat until a response is received or a reasonable retry limit (e.g. 3). This effectively “restarts” or reconnects the browser via MCP without the user having to do it manually.
5. **Collaborative role:** Perplexity is used as a buddy/project manager/research advisor when the task benefits from it. Cursor does not need to “discuss with Perplexity” before every decision—Cursor decides prepend and sends; Perplexity answers. Follow-up `comet_ask` is available if a second opinion is needed.

**Test prompts to verify the setup**

Use these (with the prepend logic in the rule) to confirm prepending, waiting, and retry:

| Test | Example (prepend + question) | Expected |
|------|------------------------------|----------|
| **Quick** | Quick-style + “What is the capital of France?” | Short, 2–3 sentence answer. |
| **Research** | Research-style + “What are the latest React 19 features and where are they documented?” | Answer with search, citations, summary. |
| **Debug** | Debug-style + “Why might this throw? `const x = null; x.foo();`” | Step-by-step analysis and fix. |

After each test, wait for Comet’s response before concluding. If Comet hangs or errors, run `comet_connect` then `comet_ask` again with the same prompt.

**Improved user prompt (full context)**

*“Set up Cursor so that when it uses Perplexity via the Comet browser (Comet MCP), it does the following: (1) Instructions are defined in Cursor (where and what). (2) Cursor decides the prompt precursor/instruction (research, debug, or quick) and prepends it to the user’s question, then sends one request to Comet—no separate classification call to Perplexity. (3) Cursor must wait for Perplexity’s response before continuing; it must not proceed without a response or assume one. (4) If the Comet browser crashes or hangs, Cursor should use the MCP to reconnect (comet_connect) and retry the same query (comet_ask) until a response is received or retries are exhausted, so the interaction is handled correctly and efficiently. (5) Use Perplexity as a buddy, project manager, research advisor, or coding assistant where it helps; the fastest and best usage is for Cursor to decide the prepend in one step and send once. (6) Provide test prompts that can be used to verify the setup and analyze results. Discuss with Perplexity to validate and optimize this setup.”*

**Outcome:** Instructions are in `.cursor/rules/comet-mcp-usage.md`; wait-for-response and crash recovery are specified there and in §8; test prompts are in the rule and in this section; the user prompt above captures the full intent for documentation and future reference.

---

### 6.9 Global setup: Comet MCP instructions in every project

*User request: Make the Comet MCP instructions global so they apply in every project; discuss with Perplexity; then implement and agree.*

**Ways to make rules global in Cursor**

1. **User-level rules directory (implemented):** Cursor can load rules from a **user-level** `.cursor/rules/` folder in your home directory. On this machine that is **`C:\Users\admin\.cursor\rules\`**. A rule file placed there can be available in **every project** (depending on Cursor version and settings). The **Comet MCP usage** rule has been written to **`C:\Users\admin\.cursor\rules\comet-mcp-usage.md`** so it applies globally. The same content as the project rule is used, with scope set to "every project" and no project-specific path.
2. **Cursor Settings → User Rules (alternative):** In **Cursor Settings → Rules → User Rules** (or **General → Rules for AI**), you can paste the same instruction text. User Rules are stored by Cursor in its internal state and apply to all projects. If the file-based global rule is not loaded in some contexts, paste the content of `comet-mcp-usage.md` into User Rules so it is always applied.

**What was implemented**

- **File created:** `C:\Users\admin\.cursor\rules\comet-mcp-usage.md` with the full Comet MCP instructions (prepend, wait for response, retry on crash, test prompts). This is the **global** copy.
- **Index updated:** `C:\Users\admin\.cursor\rules\RULES_INDEX.md` was updated to list **comet-mcp-usage.md** as a global rule for Comet MCP.
- **Project rule:** The project-level copy in `c:\Users\admin\Perplexity mcp\.cursor\rules\comet-mcp-usage.md` remains; it can reference the project doc `COMET_CURSOR_CLAUDE_PATHWAYS.md`. For other projects, the **global** rule in `C:\Users\admin\.cursor\rules\` provides the same behavior.

**Collaboration with Perplexity**

- Comet MCP was unavailable during this session (connection error), so live back-and-forth with Perplexity was not possible. The design follows the prior collaboration: Cursor decides prepend in one call, waits for response, retries on crash. If you later ask Perplexity (via Comet), "We made Comet MCP instructions global via the user .cursor/rules folder; any change you recommend?" you can refine further.
- **Optimization already agreed (from earlier):** Fastest interaction = Cursor decides prepend and sends once; no separate classification call; Sonar as default in Comet; wait for response and retry on failure.

**What you should do**

1. **Confirm Cursor loads the global rule:** Open a **different** project (not Perplexity mcp) that has Comet MCP available, and run a test (e.g. "Use Comet to answer: What is the capital of France?"). The agent should prepend a quick-style instruction, send one `comet_ask`, and wait for the response. If the global rule is not applied in that project, use **Cursor Settings → Rules → User Rules** and paste the content of `C:\Users\admin\.cursor\rules\comet-mcp-usage.md` there so it applies everywhere.
2. **Keep Comet default model:** Leave Comet's default model set to **Sonar** (or Sonnet 4.5 if you prefer) so the prepended prompts are handled by the same model across sessions.

**Summary**

- **Global setup:** Rule file at **`C:\Users\admin\.cursor\rules\comet-mcp-usage.md`**; RULES_INDEX updated. Use **User Rules** in Cursor Settings if you need the same text to apply in every context regardless of rule loading.
- **Always follow:** The rule states prepend (research/debug/quick), wait for response, retry on crash. Cursor should follow it whenever Comet MCP is used.

---

## 7. Open Questions (for you or Perplexity)

- **Exact Perplexity Pro cap** on the **web** for Claude Sonnet 4.5 / Opus 4.6 (e.g. 300/day or per-model).
- **ToS:** Explicit allowance or restrictions on **automating** the Comet or Perplexity UI (e.g. from Cursor via MCP). When in doubt, stay within "one user, one session" usage and avoid aggressive bot-like volume.
- **Comet model selection via MCP:** Whether a future Comet MCP or API could accept a “model” parameter so Cursor could choose Sonnet 4.5 vs Opus 4.6 without touching the browser dropdown.

---

## 8. Cursor Agent: Comet MCP Retry (no skipped steps)

When using Comet MCP to access Perplexity/Claude (e.g. when Cursor Pro Claude access is exhausted):

1. **On `comet_ask` or `comet_poll` failure or timeout:** Do not treat the task as failed yet. Assume the Comet browser may have crashed or disconnected.
2. **Re-establish connection:** Call `comet_connect` to reconnect (and start Comet if needed).
3. **Retry the same intent:** Call `comet_ask` again with the **same** (or equivalent) prompt. Do not skip the step or report success without a response.
4. **Repeat** until either: (a) a usable response is received, or (b) a clear, unrecoverable error is confirmed after several attempts.
5. **Do not skip steps** in the overall task; if a sub-step was "ask Perplexity via Comet," that sub-step is only complete when Comet has responded or retries are exhausted.

---

*Document produced from Cursor + Comet MCP collaboration and web/docs research. Comet/Perplexity provided the project-manager structure and key questions; Cursor assembled limits research and pathways.*
