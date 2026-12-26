---
name: prd-5-grc-evals-launch
description: Define Security, prompt-injection defenses, PII/compliance, AI eval pass bars, fallbacks, and phased rollout for §4 of prd.md. Use when finalizing launch readiness and quality gates for an AI feature.
---

# Security, Legal, Evals & Launch (`§4` of the Living PRD)

This skill owns **Section 4 (`Security, Legal, Evals & Launch`)** of a shared living `prd.md` document. It translates the product goals (`§1`), agentic architecture (`§2`), and UX surfaces (`§3`) into a concrete **Governance, Risk & Compliance (GRC)** posture, **AI Eval Suite**, **Observability & Fallback Plan**, and **Phased Rollout**.

It works standalone or as the final step of the 5-skill AI PRD suite (`skills/ai-prd-suite/`):
1. `prd-1-problem-scope` (`§1`)
2. `prd-2-workflow-architecture` (`§2` — reads `§1`)
3. `prd-3-prompts` (`prompts/` — reads `§1` + `§2`)
4. `prd-4-conversational-ux` (`§3` — reads `§1` + `§2`)
5. `prd-5-grc-evals-launch` (`§4` — **this skill**, reads `§1`–`§3` + `prompts/` if present)

---

## Core Principles

1. **Read `§1`–`§3` First — Synthesize, Don't Repeat:** Pull KPIs (`§1.5`), untrusted data sources, permission tiers, memory rules (`§2.5`–`§2.8`), and approval/memory UIs (`§3.3`–`§3.5`) directly from `prd.md`.
2. **Proportionate Rigor (Avoid Compliance Theater):** Match security, legal, and eval depth strictly to the **Stakes / Sensitivity** defined in `§1.2`. A low-stakes internal productivity helper does not need SOC2/fintech 2FA; a financial, healthcare, or external-action agent does.
3. **Evals Are the New Acceptance Criteria:** Never ship an AI feature with vague criteria like *"responses should be helpful."* Define concrete eval categories, sample counts, and quantitative pass bars that gate launch.
4. **Plan for LLM Failure on Day 1:** Every production AI feature must specify model-outage fallbacks, kill-switches, and split latency/cost telemetry before launch.
5. **Align Before Writing `§4`:** Present a concise Risk, Eval & Launch Readiness Summary and wait for explicit approval before writing `§4` into `prd.md`.
6. **Less Is More:** Keep `§4` lean and decision-ready — cut boilerplate and repetition, favor compact tables over prose walls, and retain every material risk, eval pass bar, fallback, and rollout gate.

---

## Workflow

### Phase 0: Intake & Context Extraction
1. Read `prd.md` (`§1`, `§2`, and `§3`, especially `§1.2` Stakes, `§1.5` KPIs, `§2.5`–`§2.8` Guardrails/Handoffs, and `§3.5` Trust/Memory UI), plus `prompts/README.md` if generated.
2. Summarize the key risk surfaces and quality targets already implied by `§1`–`§3` in 4–5 bullets.
   - If run standalone without `prd.md`: ask for the product domain, data sensitivity, key AI actions, and launch stakes first.

### Phase 1: Targeted Readiness Interview (2–3 Short Rounds)
Ask at most **3–4 sharp questions per round**, tailored to the product's actual risk tier:

- **Round 1 — Data Privacy, Security & Compliance:**
  - What sensitive data or PII touches this workflow, and what are the rules for sending it to third-party LLM providers (zero-data-retention, PII redaction/masking, regional residency)?
  - Which regulatory, legal, or policy constraints apply (e.g., financial/medical/legal disclaimers, immutable audit logs, GDPR/CCPA right-to-delete for chat logs & memory)?
  - What are the highest-risk prompt-injection or abuse vectors (e.g., malicious external text, runaway spend, unauthorized tool execution)?
- **Round 2 — AI Evals & Launch Quality Bar:**
  - What 3–5 failure modes are **launch-blocking** (e.g., wrong numbers/hallucinations, unauthorized action attempt, leaking another user's data, silent failure)?
  - Who creates/labels the golden eval dataset (PM, domain experts, historical logs), and what pass threshold gates Beta vs. GA?
- **Round 3 — Rollout, Fallbacks & Kill-Switches:**
  - What rollout stages make sense (internal dogfood / shadow mode → limited beta → % ramp → GA)?
  - If the primary LLM provider is slow, down, or rate-limited, what is the fallback experience (fallback model, deterministic UI fallback, or graceful maintenance state)?
  - Who owns the emergency kill-switch and on-call alerts (cost spike, denial circuit-breaker spike, error rate)?

### Phase 2: Risk, Eval & Launch Readiness Summary — Alignment Gate (STOP & CONFIRM)
Before writing `§4`, present a concise **Launch Readiness Preview** in chat:
1. **Top 3–5 Security, Privacy & Compliance Controls** (mapped directly to `§2`/`§3`).
2. **Eval Suite Matrix** (categories, test counts, and launch-blocking pass bars).
3. **Phased Rollout Plan + Degraded Fallback & Kill-Switch Strategy**.

**STOP here.** Ask the user to confirm or adjust before writing `§4` into `prd.md`.

### Phase 3: Write `§4` & Finalize `prd.md`
Once approved:
1. Load `references/grc-evals-launch-template.md` (and `references/worked-example.md` for quality calibration).
2. Write `§4. Security, Legal, Evals & Launch` into the target PRD file (default `prd.md`, preserving `§1`–`§3`). If running standalone and no `prd.md` exists yet, create it with the Living PRD header and mark `[x] §4 GRC, Evals & Launch`.
3. Update the top progress bar in `prd.md` to `[x] §4 GRC, Evals & Launch` and update `Status` to `Ready for Cross-Functional Review`.
4. Run a brief final consistency check across `§1`–`§4` (confirming every Tier 2/3 tool in `§2` has a matching UI card in `§3` and an eval/audit control in `§4`), report any remaining open questions, and recommend running **`prd-6-adversarial-review`** as an independent pre-build sign-off audit.
