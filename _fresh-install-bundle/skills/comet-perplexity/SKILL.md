---
name: comet-perplexity
description: Optimizes use of Comet MCP tools for Perplexity browser automation. Use when needing real-time research via Comet, full response capture, multi-step research, or project-specific Perplexity Spaces.
---

# Comet MCP Optimization

Intelligently route research and browser tasks to the appropriate Comet tool.

## When to Use Comet MCP vs Built-in Knowledge

**Use Comet MCP when:**
- Real-time web research needed (news, prices, docs, APIs)
- Full response capture with archiving (comet_ask_full_response)
- Multi-step research with follow-up questions (comet_research_chain)
- Project-specific Perplexity Spaces for organized research
- Browser automation (screenshots, mode switching)
- Information beyond knowledge cutoff

**Use built-in knowledge when:**
- General programming concepts
- Established patterns and best practices
- No real-time data required

## Tool Selection Guide

### comet_connect
**Use for:** Ensuring Comet browser is running and connected. Call before other tools if unsure of connection state.

### comet_ask
**Use for:**
- Quick single-turn queries
- Simple fact checks
- When you don't need full response saved to files
- Default 15s timeout; use comet_poll for longer tasks

### comet_ask_full_response
**Use for:**
- Research that should be saved and archived
- Project-specific Space (auto-created per Cursor project)
- Full DOM extraction with citation stripping
- archiveMode: "timestamp" (default), "session", or "none"
- Set newChat: true for fresh conversation

### comet_research_chain
**Use for:**
- Multi-step research with follow-up questions
- Breaking complex research into sub-queries
- When one answer informs the next question

### comet_poll
**Use for:** Checking status of long-running agent tasks. Call repeatedly when comet_ask times out.

### comet_screenshot
**Use for:** Capturing current page state for visual verification.

### comet_mode
**Use for:** Switching Perplexity mode: "search", "research", "labs", "learn".

## Best Practices

1. **Full response capture:** Prefer comet_ask_full_response when saving to .cursor/perplexity_current.md matters.
2. **Prompt clarity:** For cleaner extraction, ask "one sentence per point" or "list briefly" when appropriate.
3. **Reload after changes:** Use Developer: Reload Window (Ctrl+Shift+P) after MCP server updates.
4. **Project isolation:** Each Cursor project gets its own Perplexity Space named after the folder.
