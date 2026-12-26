# Worked Example — §2 Agentic Workflow Architecture (ClearBank Support Assistant)

> **Purpose:** Shows how to apply the diagnostic menu with **YAGNI discipline**—adopting only what the product needs and explicitly excluding unnecessary complexity.

---

## 2. Agentic Workflow Architecture

### 2.1 Autonomy Decision & Architectural Rationale
- **Selected Level:** **Level 3 — Single-Loop Agent**
- **Why This Level:** Customers frequently combine intents in one message (*"Why was I charged USD 35 yesterday, and can you freeze my card until I find it?"*). A fixed pipeline breaks on multi-intent chat, while a single loop with 6 tightly scoped tools handles branching cleanly without multi-agent overhead.
- **Orchestration Approach:** Custom `while (true)` loop backed by Postgres conversation + `pending_approvals` tables (no heavy graph framework needed; durable pause/resume handled via approval-token table).

### 2.2 End-to-End Workflow Diagram
```mermaid
flowchart TD
    U["Customer Chat Message"] --> L["Support Agent Loop"]
    L --> R["Read Tools (Parallel / Auto-Allow): Transactions, Card Status, Waiver Policy"]
    L --> W["Write Tools: Freeze Card, Submit Fee Waiver, File Dispute"]
    W --> V["Pre-UI validateInput() (Eligibility & State Checks)"]
    V -->|"Invalid"| ERR["Return Structured Error to Agent"]
    V -->|"Valid"| P{"Permission Gate"}
    P -->|"Tier 2 Ask"| HITL["Editable Approval Card in Chat"]
    P -->|"Tier 3 SafetyCheck"| OTP["Confirmation + Biometric / OTP"]
    HITL -->|"Approved (with optional updatedInput)"| EX["Execute with Idempotency Key"]
    OTP -->|"Verified"| EX
    R --> L
    ERR --> L
    EX --> L
    L --> OUT["Grounded Response / Result Card"]
```

### 2.3 Applicable vs. Excluded Architecture Layers (v1 Scope)
| Layer | Status in v1 | Rationale |
| :--- | :--- | :--- |
| **Core Loop & Parallel Reads** | Included | Cuts wait time when checking transactions + card status together |
| **Deferred Tool Discovery (`ToolSearch`)** | Not needed for v1 | Only 6 tools total — all stay `alwaysLoad: true` |
| **Reusable Workflow Skills** | Included (2 SOPs) | `dispute_intake_sop` and `fee_waiver_sop` keep step order consistent |
| **Cross-Session Memory** | Not needed for v1 | Support sessions are ticket-scoped; live core-banking DB is source of truth |
| **Multi-Agent / Subagents** | Not needed for v1 | Single loop with 6 tools has low context bloat |
| **Proactive Triggers** | Not needed for v1 | Strictly customer-initiated support chat |

### 2.4 Capability & Tool Contract Table
| Tool Name | Source | Load Tier | Read / Write / Destructive | Concurrency & Interrupt | Pre-UI `validateInput` | Model Output Cap |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| `get_recent_transactions` | Custom | Always | Read | Parallel / `cancel` | Date window <= 90 days; limit <= 50 | Max 4K chars (summary + top rows) |
| `get_card_status` | Custom | Always | Read | Parallel / `cancel` | Verify card belongs to session `user_id` | Max 1K chars |
| `check_waiver_eligibility` | Custom | Always | Read | Parallel / `cancel` | Verify transaction is a bank fee | Max 1K chars |
| `freeze_debit_card` | Custom | Always | Write (reversible) | Serial / `block` | Reject if card already frozen/closed | Max 1K chars |
| `submit_fee_waiver` | Custom | Always | Write (financial) | Serial / `block` | Verify amount <= USD 50 & 12-mo rule | Max 1K chars |
| `file_transaction_dispute` | Custom | Always | Destructive (creates legal case) | Serial / `block` | Verify posted (not pending) & no open dispute | Max 2K chars |

### 2.5 Layered Permission & Guardrail Matrix
- **Tier 1 — Auto-Allow (Silent):** `get_recent_transactions`, `get_card_status`, `check_waiver_eligibility`, `ask_user_question`.
- **Tier 2 — Ask User (Editable Approval Card via `updatedInput`):** `freeze_debit_card` (confirm card last-4), `submit_fee_waiver` (confirm fee & reason), `file_transaction_dispute` (user can edit dispute category & notes inline before submitting).
- **Tier 3 — Bypass-Immune `safetyCheck`:** Any dispute > USD 250 or permanent card cancellation (requires step-up biometric/OTP; cannot be auto-approved). Hard-blocked in code: fee waivers > USD 50 (must escalate to human agent).
- **Idempotency & Circuit Breakers:** Every write tool passes `toolUseID` as idempotency key; 3 consecutive denials or validation failures halt autonomous retries and offer human handoff.
- **Prompt-Injection Boundary:** Merchant names/memos returned by `get_recent_transactions` are untrusted external strings; server strips privileged fields and derives `user_id` strictly from auth session.

### 2.6 Prompt, Context & Memory Contract
- **Prompt Cache Split:** Static prefix (banking support rules, safety principles, formatting) → Session-frozen context (customer tier, active card masked IDs) → Per-turn tail `<system-reminder>` (current date, open ticket status).
- **Compaction Strategy:** Microcompact stale transaction lookup payloads after 6 turns; full summary rarely needed for short support tickets.
- **Persistent Memory Policy:** Disabled for v1 (no cross-session memory files; avoids stale financial state and simplifies privacy compliance).

### 2.7 Budgets & Fallbacks
- **Budgets:** Target p95 latency <= 4s (excluding human approval wait); `maxTurns: 12`; max cost <= USD 0.08/ticket; fallback to human live-chat queue on LLM outage.

### 2.8 Cross-Functional Handoffs
- **For `§3 Design & UX`:** Editable approval cards for `submit_fee_waiver` and `file_transaction_dispute`; 1-tap confirm card for `freeze_debit_card`; choice chips when customer has multiple recent fees; distinct *Submitted / Pending* vs. *Credited* status badges.
- **For `§4 GRC, Evals & Launch`:** Prompt-injection tests on malicious merchant memos; immutable audit log on all Tier 2/3 writes; 100% pass bar on never waiving > USD 50 or disputing pending charges.

---

## Quality Calibration (Good vs. Bad)

- **Bad YAGNI Decision:** Adding a 4-agent swarm and vector-DB memory for a 6-tool bank support bot.
- **Good YAGNI Decision:** Explicitly marking `ToolSearch`, Cross-Session Memory, and Multi-Agent as *"Not needed for v1"* with 1-line reasons.
- **Bad Guardrail:** *"Tell the LLM in the system prompt not to waive fees over USD 50."*
- **Good Guardrail:** Enforced deterministically in `validateInput()` + hard-blocked in the permission layer before any UI card appears.
