# Agentic System Diagnostic Menu (Reference)

> **How to use this menu:** This is a **diagnostic checklist**, NOT a mandatory implementation list. Select only the patterns justified by the product workflow in `§1`. Explicitly mark unneeded patterns as *"Not needed for v1"* to prevent over-engineering.

---

## Gate 0: The Autonomy Spectrum (Always Pick the Lowest Viable Level)

| Level | Control Flow | Best Used When |
| :--- | :--- | :--- |
| **0. No AI** | Pure deterministic code | Rules are fixed and inputs are structured. |
| **1. Single LLM Call** | 1 prompt → 1 response | Classification, extraction, summarization, drafting. |
| **2. Deterministic AI Workflow** | Fixed code pipeline (`A → B → C`) with LLM steps | Predictable multi-step flows, strict compliance/audit steps, low variance. |
| **3. Single-Loop Agent** | `while (true)` LLM loop + tools + deterministic harness | Open-ended, multi-intent user tasks where step order depends on intermediate results. |
| **4. Multi-Agent System** | Coordinator + specialized/isolated subagents | Massive context isolation needs, parallel fan-out research, or independent adversarial verification. |

---

## The 4 Core Pillars (Pick Only What Applies)

### Pillar 1: Core Execution Loop
- **Loop style:** Fixed pipeline vs. single `while (true)` loop (framework optional—only use LangGraph/Workflow engines when durable pause/resume checkpointing or rigid DAGs are genuinely required).
- **Concurrency & Latency:** Run `isReadOnly && isConcurrencySafe` tools in parallel (or mid-stream); serialize mutating/write tools.
- **Error Self-Repair:** Return structured validation/tool errors (`is_error: true`) back to the model so it can recover instead of crashing; withhold recoverable errors from UI while retrying.
- **Interrupt Semantics:** Define per-tool `interruptBehavior`: `'cancel'` (safe to abort mid-flight on new user message) vs. `'block'` (must settle cleanly to avoid corrupted state).

### Pillar 2: Tools, Skills, Prompts & Guardrails
- **Custom Built-In vs. External (MCP):** Custom-build core latency/state-sensitive domain tools in-process; use MCP for third-party integrations—wrapped behind the same internal permission & output-cap middleware.
- **Fail-Closed Tool Contracts:** Default `isReadOnly: false`, `isConcurrencySafe: false`, `isDestructive: false`.
- **Two-Stage Pre-Execution Validation:** (1) Structural schema parse (`Zod`/`Pydantic`) → (2) Domain precondition check (`validateInput`) *before* showing any human approval prompt.
- **Output Budgeting & Dual Views:** Cap model-facing tool outputs (`maxResultSizeChars`) separately from rich UI payloads so large queries never poison the context window.
- **Catalog Scaling (only if >15–20 tools):** Keep 6–8 core tools `alwaysLoad: true`; defer long-tail tools via `ToolSearch`; package repeatable multi-step SOPs as on-demand **Skills** rather than new backend tools.
- **Layered Permissions (Deterministic Code, Never Prompt-Only):**
  - Priority order: `Hard Deny → Bypass-Immune safetyCheck → Tool-Specific Check → Mode/Allow`.
  - Support **`updatedInput`** on human approvals (let users edit parameters in the confirmation card before execution) and atomic single-claim/idempotency keys (`toolUseID`).
  - **Headless Safety:** Background/scheduled jobs auto-deny any `'ask'` action (`shouldAvoidPermissionPrompts: true`).
  - **Denial Circuit Breaker:** Halt autonomous retries after N consecutive denials (e.g., 3 consecutive / 20 total).
- **Structured Clarification:** Dedicated `AskUserQuestion` tool for high-ambiguity decisions instead of sprawling open-ended prose.

### Pillar 3: Context Hygiene & Multi-Tier Memory
- **Prompt-Cache Boundary:** Freeze static system instructions at the top; put session-scoped context next; inject per-turn volatile state (timestamps, live balances, alerts) at the **tail** of the message array so prefix KV-caches stay hot.
- **Context Compaction (only for long sessions):** Progressive cleanup—cap tool results → clear stale bulky tool outputs (`microcompact`) → full structured summarization (with verbatim current-task quotes to prevent drift) only as a last resort.
- **Persistent Cross-Session Memory (only if user continuity matters):**
  - Prefer inspectable, structured memory records over opaque vector dumps when facts change frequently.
  - Constrain to **non-derivable** types (`user`, `feedback` [corrections + confirmations], `project`, `reference`), storing **`Why:` + `How to apply:`** and converting relative dates to absolute ISO dates.
  - Explicitly define **What NOT to Save** (live derivable state, sensitive secrets/PII).
  - **Memory Drift Rule:** Treat memory as a historical claim; verify against live state before taking action.
  - Optional async extraction & periodic consolidation ("dreaming") only when memory volume grows large.

### Pillar 4: Multi-Agent & Verification (Use Sparingly!)
- **Valid Reasons to Add a Subagent:**
  1. **Context Protection:** Offload noisy search/analysis so the main agent only sees a short synthesis.
  2. **Model/Cost Tiering:** Run fast read-only lookups on a smaller/cheaper model with write tools physically removed.
  3. **Adversarial Independence:** Use a fresh read-only verifier to check high-stakes work without the implementer's confirmation bias.
- **Coordinator Discipline:** Never delegate understanding (*"based on your findings, do X"*); the coordinator synthesizes specs. Never poll or peek into raw subagent transcripts mid-flight.

---

## The 3 Cross-Cutting Operational Layers

1. **Lifecycle Hooks:** Deterministic middleware at key boundaries (`PreToolUse`, `PostToolUse`, `PermissionRequest`, `StopHook` to verify completion criteria before the agent exits).
2. **Triggers:** Reactive (user chat/action) vs. Proactive/Event-driven (cron schedules, webhooks, async background workers).
3. **Observability & Spend Controls:** Per-session/task cost & token budgets, cache-hit monitoring, and split latency tracing (model time vs. human-approval wait time vs. tool execution time).
