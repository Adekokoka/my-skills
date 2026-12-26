# The 7 Prompt Types in Production Agentic Systems (Reference)

> **How to use this taxonomy:** Only create the prompt types your architecture in `§2` actually uses. Every prompt is a versioned contract that should be paired with automated evals.

---

## Type 1: Main System Prompt
- **Job:** Establishes the agent's role, decision principles, tool-usage posture, tone, and safety philosophy.
- **Structure (Cache-Aware):**
  1. **Static Global Prefix (100% cacheable across all users/turns):** Role/identity, core task rules, reversibility & blast-radius principles (with concrete examples), tool-selection discipline, formatting/tone, numeric length anchors, and prompt-injection vigilance.
  2. **Dynamic Cache Boundary (`__DYNAMIC_BOUNDARY__`):** Everything below varies per user/session.
  3. **Session-Frozen Context:** User profile, enabled capabilities/skills index, workspace/account metadata.
  4. **Per-Turn Tail Injections (NOT in system prompt):** Current timestamp, live balances/alerts, dynamic reminders—attached at the tail of user messages so the system prompt prefix cache never busts.
- **Pitfall to avoid:** Adding vague rules (*"be concise"*, *"be careful"*) instead of concrete anchors (*"≤25 words between tool calls"*, *"never claim an action completed when its status is pending"*).

## Type 2: Tool Prompts (Per-Tool Descriptions)
- **Job:** Teaches the model *when* to call a tool, *how* to populate arguments accurately, and **when NOT to call it**.
- **What makes them work:**
  - Explicit **"When to use"** AND **"When NOT to use"** lists (prevents tool-selection overlap).
  - Parameter semantics & edge cases (especially date formats, IDs, pagination, limits).
  - 1–2 concise worked examples (plus 1 anti-pattern example for high-stakes or easily misused tools).
- **Pitfall to avoid:** Duplicating tool-specific rules inside the main system prompt—keep tool rules co-located with the tool so disabled/deferred tools don't waste tokens.

## Type 3: Subagent Role Prompts
- **Job:** Gives a narrow, specialized worker a single well-bounded responsibility (e.g., fast read-only researcher, adversarial verifier, planner).
- **What makes them work:**
  - Always paired with **code-enforced tool restrictions** (`disallowedTools`)—never rely on the prompt alone to keep a read-only agent read-only.
  - Strict, machine-parseable output contract (e.g., `VERDICT: PASS | FAIL | PARTIAL` or required evidence fields).
  - For **verifiers/reviewers:** Explicitly name the model's own rationalization failure modes (*"reading code is not testing"*, *"test suite mocks are context, not proof"*) and require concrete evidence before passing.

## Type 4: Delegation & Handoff Prompts
- **Job:** Passes work cleanly between an orchestrator/coordinator and worker subagents (or forked workers).
- **Two modes:**
  - **Fresh Worker Brief (zero inherited context):** Self-contained background, why the task matters, what is already ruled out, exact target scope, and what "done" looks like. **Never delegate synthesis** (*"based on your findings, fix it"*).
  - **Cache-Sharing Fork Directive (inherits parent history):** Short, strict directive stating scope, what is out of scope, silent tool execution, and a fixed structured report format (`Scope:`, `Result:`, `Issues:`) plus a non-negotiable ban on recursive forking.

## Type 5: Side-Query & Classifier Prompts
- **Job:** Fast, narrow decisions made outside the main conversation (memory relevance selection, safety/risk classification, intent/summary tagging).
- **What makes them work:**
  - Optimized for a **fast/cheap model**, tight `max_tokens` (e.g., 128–512), and **strict JSON Schema output**.
  - Explicit selectivity rule (*"if unsure, return empty — do not pad with weak matches"*).
  - Clear fail-closed vs. fail-open fallback behavior defined in code if the classifier errors or times out.

## Type 6: Background Maintenance Prompts
- **Job:** Runs asynchronously with no human watching—conversation compaction, memory extraction, and periodic memory consolidation.
- **What makes them work:**
  - **Explicit tool restrictions upfront AND at the end** (e.g., `NO_TOOLS_PREAMBLE` + `NO_TOOLS_TRAILER` for summarizers so they don't burn their single turn calling tools).
  - **Drafting scratchpad:** Use an `<analysis>` block (stripped by code afterward) before the final `<summary>` to boost accuracy without bloating saved context.
  - **Anti-drift anchors:** Require verbatim quotes of the immediate in-progress user request during compaction; require `Why:` + `How to apply:` + absolute ISO dates during memory extraction.

## Type 7: Runtime Injections & Error-Recovery Feedback
- **Job:** Steers the model mid-conversation via `<system-reminder>` attachments, `<tool_use_error>` messages, and permission rejection text.
- **What makes them work:**
  - Always **actionable**: tell the model *why* a call failed and *what to do next* (e.g., `"Tool schema not loaded — call tool_search('select:X') first"` or `"User rejected this action — do not retry the identical call; ask or adjust"`).
  - Injected at the **tail** of the conversation to preserve prompt-cache hits.
