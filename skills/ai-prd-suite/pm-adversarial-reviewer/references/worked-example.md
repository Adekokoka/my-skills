# Worked Example — Pre-Build Adversarial Audit (ClearBank Support Assistant Draft)

> **Purpose:** Demonstrates a real, evidence-backed adversarial review that catches concrete cross-section defects instead of rubber-stamping a polished draft.

---

# Adversarial Audit Report — ClearBank Support Assistant (Draft v0.9)
**Mode:** Pre-Build PRD & Prompt Audit
**Artifacts Reviewed:** `prd.md` (`§1`–`§4`), `prompts/system-prompt.md`, `prompts/tools/submit_fee_waiver.md`

## Summary
The core product scope (`§1`) and YAGNI single-loop architecture (`§2`) are well-calibrated, but the draft has **3 concrete build blockers**: a broken prompt-cache boundary in `prompts/system-prompt.md`, a missing permission-tier sync between `§2.5` and `§3.6`, and no idempotency protection specified on `file_transaction_dispute`.

## Lens-by-Lens Check
| Lens | Result | Citation / Evidence |
| :--- | :---: | :--- |
| 1. Problem-to-Autonomy Fit | PASS | `§1.1` names 14m queue baseline; `§2.3` cleanly excludes Multi-Agent & Memory for v1 |
| 2. Cross-Section Traceability | FAIL | `§3.6` downgraded `freeze_debit_card` to 1-tap confirm, but `§2.5` still lists multi-field approval |
| 3. Blast-Radius & Guardrails | FAIL | `prompts/system-prompt.md` line 6 injects `Current time: {{now}}` above the cache boundary; `§2.4` lacks idempotency key on `file_transaction_dispute` |
| 4. Edge Cases & Interrupt UX | PASS | `§3.3` defines Rejected pills and `§3.4` defines `cancel` vs. `block` interrupt behavior |
| 5. Evals & Observability | PASS | `§4.3` defines 100-case eval suite with 100% zero-tolerance on unauthorized writes |
| 6. Rollout & Compliance | PASS | `§4.4` names two kill-switches with On-Call Support Platform Lead as owner |

## Blockers (Must Fix Before Sign-Off)
1. **Cross-Section Contradiction on `freeze_debit_card` (`§2.5` vs. `§3.6`):** `§3.6` specifies a 1-tap Confirm + instant Unfreeze button, while `§2.5` still requires a multi-field editable form. **Fix:** Update `§2.5` to match the 1-tap confirm contract before handing to engineering.
2. **Prompt-Cache Busting in Static Prefix (`prompts/system-prompt.md`):** `Current time: {{now}}` appears in the Static Global Prefix, invalidating the KV-cache on every turn and violating `§2.6`. **Fix:** Move `{{now}}` out of `system-prompt.md` into the per-turn `<system-reminder>` tail attachment.
3. **Missing Idempotency Key on `file_transaction_dispute` (`§2.4`, `§4.1`):** Double-tapping Submit on a slow mobile connection could open duplicate legal dispute cases. **Fix:** Require `toolUseID` as an idempotency key on all Tier 2/3 write tools and add a replay test to `§4.1`.

## Major Gaps & Observations
- **Observation (`§4.5`):** Stage 1 Beta runs at 5% traffic — consider explicitly splitting Week 1 (read-only) and Week 2 (writes enabled) to de-risk live ledger actions.

VERDICT: FAIL

---

## Quality Calibration (Good vs. Bad)

- **Bad Review:** *"Great PRD! Very thorough and well-organized. Maybe think more about edge cases. VERDICT: PASS"* (Zero citations, rationalizes away gaps, rubber-stamps.)
- **Good Review:** Cites exact sections (`§2.5` vs. `§3.6`, `prompts/system-prompt.md`), separates Blockers from Observations, gives concrete fixes, and refuses to pass until blockers are resolved.
