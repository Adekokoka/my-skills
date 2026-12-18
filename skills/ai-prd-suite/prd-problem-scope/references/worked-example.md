# Worked Example — §1 Problem & Scope (ClearBank Support Assistant)

> **Purpose:** Use this sample to calibrate conciseness, specificity, and quality bar. Match this level of rigor—never copy domain details blindly.

---

## 1. Problem & Scope

### 1.1 Problem Statement
ClearBank retail checking customers wait an average of 14 minutes on phone/live-chat queues to resolve routine card and transaction issues (unrecognized charges, temporary card freezes, overdraft fee waivers). Most of these inquiries follow predictable rules, yet customers currently bounce between a rigid FAQ bot and overwhelmed human agents, driving high abandonment and support cost.

### 1.2 Target User & Trigger Moment
- **Primary Persona:** Retail banking customer on the ClearBank mobile app (non-technical, often stressed about a missing card or unexpected charge).
- **Trigger Moment:** Customer spots an unfamiliar transaction or misplaces their debit card and taps **"Get Help"** in the mobile app.
- **Stakes / Sensitivity:** **High** — regulated retail banking, PII/account data, and financial ledger actions (fee waivers, disputes, card state).

### 1.3 Proposed Solution
A chat-first mobile support assistant that answers account/transaction questions instantly, guides customers through structured troubleshooting, and executes routine low-to-medium risk actions (temporary card freeze, eligible fee waivers, dispute intake) with explicit in-chat confirmation—escalating seamlessly to a human specialist with full context when out of scope.

#### Core User Journey (Happy Path)
1. Customer taps **"Get Help"** on a USD 35 overdraft fee or opens Support Chat.
2. Assistant inspects recent transactions and fee-waiver eligibility automatically.
3. Assistant explains the fee clearly and presents an editable **Request Fee Waiver** confirmation card.
4. Customer taps **Confirm**; assistant submits the waiver and shows the exact reference ID and settlement timeline (1–2 business days).

### 1.4 Scope & Explicit Non-Goals (v1)
**In Scope (MVP):**
- Transaction lookup, pending-charge explanation, and card status checks.
- Temporary debit card freeze/unfreeze.
- Eligible courtesy fee-waiver requests (up to USD 50, max 1 per 12 months).
- Fraud/billing dispute intake (draft & submit to back-office disputes queue).
- Warm handoff to human support with conversation summary.

**Explicit Non-Goals (Out of Scope for v1):**
- Outgoing wire transfers, P2P payments, or account closures (too high blast radius for v1).
- Credit-limit increases or loan underwriting (requires regulated credit decisioning).
- Voice/phone channel integration (mobile in-app chat only in v1).

### 1.5 Success Metrics & Guardrails
| Type | Metric | Target | Notes |
| :--- | :--- | :--- | :--- |
| **Primary KPI** | Self-service resolution rate (no human transfer) | >= 45% of routine inquiries | Measured across card, fee, and charge-lookup intents |
| **Primary KPI** | Median time-to-resolution | <= 90 seconds | Down from 14 min baseline |
| **Guardrail** | Unauthorized or erroneous action rate | 0% (Zero Tolerance) | Audited weekly via Tier 2/3 action logs |
| **Guardrail** | Customer escalation / thumbs-down rate | <= 12% | Tracks frustration or dead-end loops |

### 1.6 Key Constraints & Assumptions
- **Constraints:** Mobile-first latency (first response <= 3s); strict banking PII & audit-log compliance; must fall back cleanly to human chat if LLM API is degraded.
- **Open Assumptions to Validate:** Customers trust an in-chat approval card for fee waivers and disputes as much as speaking to a human agent.

---

## Quality Calibration (Good vs. Bad)

- **Bad Problem Statement:** *"Users want an AI chatbot to improve banking customer support using LLMs."* (Jumps to solution, no concrete pain or metric.)
- **Good Problem Statement:** Names the exact user, the 14-minute queue pain, the specific routine intents, and why the current FAQ bot fails.
- **Bad Non-Goal:** *"Advanced features."* (Too vague to stop scope creep.)
- **Good Non-Goal:** *"Outgoing wire transfers, P2P payments, or account closures (too high blast radius for v1)."* (Concrete boundary + clear reason.)
