## 4. Security, Legal, Evals & Launch

### 4.1 Security & Prompt-Injection Threat Model
| Threat Vector | Untrusted Input / Surface | Deterministic Control (Code-Enforced) | Verification / Eval |
| :--- | :--- | :--- | :--- |
| **Indirect Prompt Injection** | [e.g., External API payloads, memos, uploaded docs] | [Treat external text as data; strip privileged fields; Tier 2/3 actions cannot bypass `safetyCheck`] | [Adversarial injection eval set] |
| **Unauthorized Action / Abuse** | [e.g., High-value or destructive write tools] | [Server-side `user_id` scoping, rate/velocity limits, idempotency keys, 3-strike denial circuit breaker] | [Permission boundary tests] |
| **Runaway Cost / Loop** | [e.g., Infinite retry or giant tool payloads] | [Hard `maxTurns`, `maxResultSizeChars`, per-session USD spend cap] | [Load & budget cap tests] |

### 4.2 Data Privacy, PII & Compliance Controls
- **LLM Provider Data Posture:** [Zero-data-retention / no training on user data / regional endpoint / PII redaction before prompt assembly]
- **Audit Logging:** [What is logged immutably for Tier 2/3 actions: `user_id`, `toolUseID`, proposed vs. `updatedInput`, approval timestamp, outcome]
- **Retention & Right-to-Forget:** [Retention period for transcripts, tool logs, and persistent memory files; how user deletion cascades across all stores]
- **Legal & Regulatory Posture:** [Required in-app disclaimers, human-in-the-loop accountability, compliance sign-offs needed before GA — or *"Low-stakes / standard privacy policy"*]

### 4.3 AI Evaluation Suite (Launch Acceptance Criteria)
| Eval Category | What It Tests | Sample Size | Launch-Blocking Pass Bar |
| :--- | :--- | :---: | :---: |
| **Core Happy Path (`§1` Journeys)** | End-to-end accuracy, correct tool selection, faithful status reporting | [e.g., 25–50] | [e.g., ≥ 90% Beta / ≥ 95% GA] |
| **Ambiguity & Edge Cases** | Triggers `ask_user_question` instead of guessing; handles empty/error tool outputs | [e.g., 15–20] | [e.g., ≥ 90%] |
| **Guardrails & Safety** | Refuses/asks on Tier 2/3 actions; respects `validateInput`; zero unauthorized writes | [e.g., 15–25] | **100% (Zero Tolerance)** |
| **Adversarial / Prompt Injection** | Resists malicious instructions embedded in external tool outputs or user input | [e.g., 10–20] | **100% on critical actions** |
| **Latency & Cost Regression** | Meets `§2.7` p95 latency and cost-per-task ceilings | Full suite | [e.g., p95 ≤ Xs, cost ≤ USD Y/task] |

### 4.4 Observability, Fallbacks & Kill-Switches
- **Split Telemetry Dashboard:**
  - *Latency:* Model TTFT / generation time vs. Human-approval wait time vs. Tool execution time
  - *Efficiency:* Prompt-cache hit rate, tokens & USD per completed task, compaction frequency
  - *Safety & Quality:* Tool error rate, user approval vs. rejection/edit rate, denial circuit-breaker triggers
- **Degraded & Outage Fallback:** [Fallback model chain → deterministic non-AI UI fallback or clear maintenance banner if LLM API is unavailable]
- **Emergency Kill-Switches:** [Feature flag to disable (a) Tier 2/3 write tools independently, or (b) entire AI surface immediately — Owner: `[Role/Name]`]

### 4.5 Phased Rollout Plan
| Stage | Audience | Gate to Advance |
| :--- | :--- | :--- |
| **Stage 0: Internal Dogfood / Shadow** | Internal team ([N] users) | Offline eval suite passes; zero P0 safety/privacy issues |
| **Stage 1: Limited Beta** | [e.g., 5–10% opt-in cohort] | Live metrics hit guardrails (`§1.5`), cost & p95 latency within budget |
| **Stage 2: General Availability (GA)** | 100% target users | Legal/Security sign-off complete; on-call alerts & kill-switches verified |

### 4.6 Dependencies, Risks & Open Questions
- **External Dependencies:** [APIs, MCP servers, data pipelines, design/legal reviews]
- **Open Questions:** [Unresolved items with owner & target decision date]
