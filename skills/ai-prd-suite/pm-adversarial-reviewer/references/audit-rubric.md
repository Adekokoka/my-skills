# 6-Lens Adversarial Audit Rubric (Reference)

> Evaluate every lens against actual text in `prd.md`, `prompts/`, or observed UAT evidence. Mark a lens `PASS`, `FAIL`, or `N/A` (only when genuinely out of scope).

---

## Lens 1: Problem-to-Autonomy Fit (YAGNI)
- Is the Problem Statement (`§1.1`) concrete and measurable, or a disguised feature request?
- Does the Autonomy Level (`§2.1`) match the actual job, or is the team over-building (e.g., multi-agent swarm or vector-DB memory when a 5-tool single loop or deterministic pipeline suffices)?
- Are Non-Goals (`§1.4`) specific enough to stop scope creep?

## Lens 2: Cross-Section Traceability (`§1` -> `§2` -> `prompts/` -> `§3` -> `§4`)
- Does **every** Tier 2/3 write tool in `§2.4`/`§2.5` have:
  - A corresponding approval/confirmation card in `§3.3`?
  - A matching tool prompt (if `prompts/` exists) with *"When NOT to use"* rules?
  - A matching audit log + 100% zero-tolerance safety eval in `§4.2`/`§4.3`?
- If `§3.6` adjusted a `§2` permission tier, was `§2.5` updated so they don't contradict?
- If cross-session memory is enabled in `§2.6`, does `§3.5` have a view/delete UI and does `§4.2` cover retention & right-to-forget?

## Lens 3: Blast-Radius & Deterministic Guardrails
- Are high-stakes limits enforced in **deterministic code** (`validateInput`, permission gate, server-derived `user_id`), or dangerously left to prompt instructions alone?
- Do all mutating tools define an **idempotency key** (preventing double-execution on double-taps/retries)?
- Is there a **denial/retry circuit breaker** (e.g., 3 consecutive failures -> halt/escalate)?
- Are untrusted external text sources (emails, memos, web pages, MCP payloads) explicitly identified in the prompt-injection threat model (`§4.1`)?
- If `prompts/system-prompt.md` exists: is volatile per-turn state (timestamps, live balances) kept **out** of the static prefix so KV-caching isn't busted?

## Lens 4: Edge Cases, Failure Modes & Interrupt UX
- What happens when a user **rejects** an approval card, sends a **mid-flight correction**, or hits an **empty/error tool response**?
- Does the UI status language distinguish **Submitted / Pending** from **Completed / Settled**?
- Is there a clear **human escape hatch** or degraded fallback when the LLM provider times out or goes down?

## Lens 5: Eval Pass Bars & Observability Rigor
- Are `§4.3` evals concrete (category, sample count, quantitative pass bar) rather than vague (*"responses should be accurate"*)?
- Do safety/guardrail and prompt-injection evals require **100% zero tolerance** on unauthorized writes?
- Does telemetry (`§4.4`) separate **model latency**, **human approval wait time**, and **tool execution latency**?

## Lens 6: Rollout, Ownership & Compliance
- Are emergency kill-switches explicitly named and assigned a real **Owner**?
- Are regulatory/legal sign-offs and PII masking rules aligned with the Stakes level in `§1.2`?

---

## Required Report Format

```markdown
# Adversarial Audit Report — [Product / Feature Name]
**Mode:** Pre-Build PRD Audit | Pre-Ship UAT Audit
**Artifacts Reviewed:** [exact file paths / build URL]

## Summary
[2–3 crisp sentences on overall readiness and highest-leverage risk.]

## Lens-by-Lens Check
| Lens | Result | Citation / Evidence |
| :--- | :---: | :--- |
| 1. Problem-to-Autonomy Fit | PASS / FAIL | [Exact §section or file] |
| 2. Cross-Section Traceability | PASS / FAIL | [Exact §section or file] |
| 3. Blast-Radius & Guardrails | PASS / FAIL | [Exact §section or file] |
| 4. Edge Cases & Interrupt UX | PASS / FAIL | [Exact §section or file] |
| 5. Evals & Observability | PASS / FAIL | [Exact §section or file] |
| 6. Rollout & Compliance | PASS / FAIL | [Exact §section or file] |

## Blockers (Must Fix Before Sign-Off)
1. **[Blocker Title]** (`§X.Y` / `file`) — [Exact defect + concrete fix required]

## Major Gaps & Observations
- **[Gap / Observation]** — [Brief impact + recommendation]

VERDICT: PASS | FAIL | PARTIAL
```
