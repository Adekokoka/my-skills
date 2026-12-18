## 2. Agentic Workflow Architecture

### 2.1 Autonomy Decision & Architectural Rationale
- **Selected Level:** [Single Prompt / Deterministic AI Workflow / Single-Loop Agent / Multi-Agent]
- **Why This Level (and Not More Complex):** [2–3 sentences grounded in `§1` user job, latency, reliability, and cost]
- **Orchestration Approach:** [Native loop vs. framework e.g., LangGraph — state why, especially if durable pause/resume checkpointing is needed]

### 2.2 End-to-End Workflow Diagram
```mermaid
flowchart TD
    U["User / Trigger"] --> L["Core Orchestrator"]
    L --> R["Read Tools (Parallel / Auto-Allow)"]
    L --> W["Write Tools (Validated + Guarded)"]
    W --> P{"Permission Gate"}
    P -->|"Allow"| EX["Execute + Idempotency Key"]
    P -->|"Ask"| HITL["Human Approval (Editable Input)"]
    P -->|"Deny / SafetyCheck"| BLK["Blocked / Circuit Breaker"]
    R --> L
    EX --> L
    L --> OUT["User Response / Structured UI"]
```
*(Replace diagram nodes with the product's concrete flow approved in Phase 2.)*

### 2.3 Applicable vs. Excluded Architecture Layers (v1 Scope)
| Layer | Status in v1 | Rationale |
| :--- | :--- | :--- |
| **Core Loop & Streaming** | [Included / Simplified] | [Brief reason] |
| **Deferred Tool Discovery (`ToolSearch`)** | [Included / Not needed for v1] | [e.g., Only 7 tools in v1 — all always-loaded] |
| **Reusable Workflow Skills** | [Included / Not needed for v1] | [Brief reason] |
| **Cross-Session Memory** | [Included / Not needed for v1] | [Brief reason] |
| **Multi-Agent / Subagents** | [Included / Not needed for v1] | [Brief reason] |
| **Lifecycle Hooks / Proactive Triggers** | [Included / Not needed for v1] | [Brief reason] |

### 2.4 Capability & Tool Contract Table
*(List only tools required for v1. All tools default fail-closed: `isReadOnly: false`, `isConcurrencySafe: false`.)*

| Tool Name | Source | Load Tier | Read / Write / Destructive | Concurrency & Interrupt | Pre-UI `validateInput` | Model Output Cap |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `[tool_name]` | Custom / MCP | Always / Deferred | Read / Write / Destructive | Parallel or Serial / `cancel` or `block` | [Key domain checks before UI] | [e.g., max 4K chars / summary only] |

*(Optional: If repeatable multi-step SOPs are packaged as **Skills** instead of tools, list them briefly here.)*

### 2.5 Layered Permission & Guardrail Matrix
- **Tier 1 — Auto-Allow (Silent):** [List read-only or reversible low-risk tools]
- **Tier 2 — Ask User (Editable Approval Card via `updatedInput`):** [List state-changing actions; specify which fields the user can edit inline before approving]
- **Tier 3 — Bypass-Immune `safetyCheck` / Hard-Block:** [List high-stakes/irreversible actions requiring step-up auth or strictly prohibited from autonomous execution]
- **Headless / Background Policy:** [Confirm `shouldAvoidPermissionPrompts: true` auto-denies any Tier 2/3 action]
- **Idempotency & Circuit Breakers:** [Idempotency key strategy on mutating tools; denial cap e.g., 3 consecutive denials → halt/escalate]
- **Prompt-Injection Boundary:** [Identify untrusted external text sources returned by tools and deterministic protections]

### 2.6 Prompt, Context & Memory Contract
- **Prompt Cache Split:**
  - *Static Global Prefix:* [Core role, tone, safety rules, tool rules]
  - *Session-Frozen Context:* [User profile, preferences, non-volatile metadata]
  - *Per-Turn Tail Attachments:* [Current timestamp, live state/alerts — never placed in static prefix]
- **Compaction Strategy:** [Microcompact stale tool outputs / structured summary / N/A for short sessions]
- **Persistent Memory Policy** *(if included in v1)*:
  - *What to Save:* [Allowed memory types + `Why` / `How to apply` rule]
  - *What NEVER to Save:* [Live derivable data, secrets, restricted PII]
  - *Drift & Verification Rule:* [Verify recalled claims against live data before acting]

### 2.7 Multi-Agent, Hooks, Triggers & Budgets *(Keep Brief — Mark N/A Where Excluded)*
- **Subagents / Verification:** [Only if justified by context isolation, model tiering, or independent verification; otherwise "Not needed for v1"]
- **Lifecycle Hooks & Proactive Triggers:** [Any `PreToolUse`, `StopHook`, cron, or webhook triggers; otherwise "Reactive user-initiated only"]
- **Latency & Spend Budgets:** [Target p50/p95 latency, max turns per request, max cost per task/session, fallback model behavior]

### 2.8 Cross-Functional Handoffs (Auto-Feeds `§3` & `§4`)
- **For `§3 Design & Conversational UX`:**
  - [Approval cards needed + which fields must be inline-editable]
  - [Streaming progress / long-running async states & cancel/undo affordances]
  - [Structured clarification (`AskUserQuestion`) scenarios]
  - [Memory visibility / user "forget" controls, if applicable]
- **For `§4 Security, Legal, Evals & Launch`:**
  - [Untrusted data sources requiring prompt-injection testing]
  - [High-stakes tools requiring immutable audit logs & step-up auth]
  - [PII/retention constraints for logs & memory]
  - [Top 5–10 critical failure modes that must become core eval cases]

### 2.9 Prompt Artifacts *(Populated by `ai-prompt-designer`)*
- **Prompt Inventory:** [`prompts/README.md`](./prompts/README.md) *(link created once prompt files are drafted)*
