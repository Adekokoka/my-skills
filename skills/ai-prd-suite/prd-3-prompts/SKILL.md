---
name: prd-3-prompts
description: Design versioned system, tool, subagent, classifier, maintenance, and error-feedback prompts into a prompts/ folder from §2 of prd.md. Use when drafting or auditing prompts for an AI workflow.
---

# AI Prompt Designer (`prompts/` Companion to the Living PRD)

This skill translates the architecture in `§2. Agentic Workflow Architecture` of `prd.md` into clean, versioned, engineer-ready prompt files stored in a separate `prompts/` folder (and linked from `§2`).

It works standalone or as the prompt-implementation step inside the 5-skill AI PRD suite (`skills/ai-prd-suite/`):
1. `prd-1-problem-scope` (`§1`)
2. `prd-2-workflow-architecture` (`§2` — reads `§1`)
3. `prd-3-prompts` (**this skill** — reads `§1` + `§2`, writes `prompts/` + links from `§2`)
4. `prd-4-conversational-ux` (`§3` — reads `§1` + `§2`)
5. `prd-5-grc-evals-launch` (`§4` — reads `§1`–`§3`)

---

## Core Principles

1. **Prompt Inventory Follows `§2` (YAGNI):** Only draft prompts that the approved architecture in `§2` actually uses. If `§2` excluded subagents, classifiers, or background compaction, do **not** invent prompts for them.
2. **Design Around the KV-Cache Boundary:** Split every main system prompt cleanly into a **Static Global Prefix** (cacheable across all sessions), **Session-Frozen Context**, and **Per-Turn Tail Injections** (volatile timestamps, live state, reminders). Never put per-turn state in the static prefix.
3. **Principles + Concrete Examples + Anti-Patterns:** Teach models *how to judge* edge cases (reversibility, blast radius, ambiguity) with concrete good/bad examples and explicit **"When NOT to use"** boundaries—never rely on vague adjectives like *"be concise"* or *"be safe."*
4. **Prompts Guide Behavior; Code Enforces Safety:** Never treat a prompt rule as a substitute for `§2` deterministic validation, permission tiers, or circuit breakers. Always align prompt instructions with the code-enforced guardrails.
5. **Treat Errors and Injections as First-Class Prompts:** Tool validation errors, permission denials, and runtime reminders are prompts too—write them so the model knows exactly how to recover instead of looping blindly.
6. **Align on the Prompt Inventory Before Writing Files:** Present a concise Prompt Plan & Cache Map and wait for explicit approval before generating files in `prompts/`.
7. **Less Is More:** Keep prompts, READMEs, and plans concise and high-signal — remove redundant phrasing while preserving every behavioral rule, example, anti-pattern, and guardrail that changes model output.

---

## Workflow

### Phase 0: Intake & Prompt Inventory Extraction
1. Read `prd.md` (`§1` and `§2`, especially `§2.1` Autonomy Verdict, `§2.4` Tool Contracts, `§2.5` Permission Matrix, `§2.6` Context & Memory Contract, and `§2.7` Subagents/Triggers).
2. Load `references/prompt-taxonomy.md` and map which of the **7 prompt types** are actually required for v1:
   - Type 1: Main System Prompt
   - Type 2: Tool Prompts (only for active tools in `§2.4`)
   - Type 3: Subagent Role Prompts (only if `§2.7` includes subagents)
   - Type 4: Delegation & Handoff Prompts (only if `§2.7` includes multi-agent/coordinator)
   - Type 5: Side-Query & Classifier Prompts (only if needed for routing, memory selection, or safety classification)
   - Type 6: Background Maintenance Prompts (only if `§2.6` includes compaction or memory extraction/consolidation)
   - Type 7: Runtime Injections & Error-Recovery Feedback (validation errors, denial messages, `<system-reminder>` formats)
3. If run standalone without `prd.md`: ask for the product goal, active tools/subagents, and target output folder (default: `prompts/`).

### Phase 1: Targeted Prompt Design Interview (1–2 Short Rounds)
Ask at most **3–4 sharp questions per round**, skipping anything already settled in `§1`/`§2`:
- **Round 1 — Voice, Brevity & Hard Behavioral Rules:**
  - What persona/tone and numeric length anchors fit the user (e.g., max words between tool calls, formatting constraints, citation rules)?
  - Are there specific model failure habits you want to guard against upfront (e.g., guessing missing parameters, claiming pending actions are done, retrying rejected actions)?
- **Round 2 — Model Tiering, Output Contracts & File Layout:**
  - Will any side-queries/subagents run on a smaller/faster model (requiring stricter JSON schemas or shorter instructions)?
  - Confirm the target output directory (default: `prompts/` in the project root) and whether to link the generated files back into `§2` of `prd.md`.

### Phase 2: Prompt Plan & Cache Map — Alignment Gate (STOP & CONFIRM)
Before writing any files, present a concise **Prompt Architecture Plan** in chat:
1. **Prompt File Tree** (exact files to create under `prompts/` — omitting unused types).
2. **System Prompt Cache Split** (what stays in the Static Prefix vs. Session-Frozen vs. Per-Turn Tail).
3. **Key Behavioral & Recovery Contracts** (top guardrails, `"When NOT to use"` rules, and strict output schemas for classifiers/verifiers).

**STOP here.** Ask the user to confirm or adjust the plan. Do **not** write files to `prompts/` until approved.

### Phase 3: Write `prompts/` Files & Link From `prd.md`
Once approved:
1. Load `references/prompt-templates.md` for clean, versioned file layouts (and `references/worked-example.md` for quality calibration).
2. Create only the approved files under `prompts/` (e.g., `prompts/README.md`, `prompts/system-prompt.md`, `prompts/tools/<tool>.md`, `prompts/subagents/<role>.md`, `prompts/classifiers/<name>.md`, `prompts/maintenance/<job>.md`, `prompts/runtime-feedback.md`).
3. If `prd.md` exists, add a brief **Prompt Artifacts** link list at the bottom of `§2` pointing to `prompts/README.md` (without bloating `prd.md` with raw prompt bodies).
4. Summarize the created files and remind the user that every prompt should be tested against the eval suite defined in `§4` (`prd-5-grc-evals-launch`).
