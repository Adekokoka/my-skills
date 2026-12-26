---
name: prd-1-problem-scope
description: Define Problem, Target User, Proposed Solution, KPIs, MVP Scope, and Non-Goals for §1 of a living PRD (prd.md). Use when starting a PRD or sharpening an idea before designing AI workflows or UX.
---

# PRD Problem & Scope (`§1` of the Living PRD)

This skill owns **Section 1 (`Problem & Scope`)** of a shared living `prd.md` document. Its job is to ensure the **problem, user, and proposed solution** are crystal clear before any AI architecture, UX design, or engineering begins.

It is designed to work standalone or as Step 1 of the 5-skill AI PRD suite (`skills/ai-prd-suite/`):
1. `prd-1-problem-scope` (`§1` — **this skill**)
2. `prd-2-workflow-architecture` (`§2` — reads `§1`)
3. `prd-3-prompts` (`prompts/` — reads `§1` + `§2`)
4. `prd-4-conversational-ux` (`§3` — reads `§1` + `§2`)
5. `prd-5-grc-evals-launch` (`§4` — reads `§1`–`§3`)

---

## Core Principles

- **Problem before solution, solution before AI:** Never jump into LLMs, prompts, tools, or agent frameworks in `§1`. Focus strictly on user pain, desired outcome, and business value.
- **Read first, ask only what is missing:** If the user pastes rough notes, a pitch, or an existing draft `prd.md`, extract everything already clear and only ask targeted questions for genuine gaps.
- **Sharp non-goals prevent scope creep:** Every `§1` MUST include explicit **Non-Goals (Out of Scope for v1)** so downstream architecture and design stay lean.
- **Align before writing:** Never generate the full `§1` section without first getting explicit sign-off on a concise 1-page Strategy Brief.
- **Less is more:** Keep every draft and final section crisp, scannable, and high-signal — cut repetition and prose filler, use tight bullets/tables, and preserve every relevant fact, constraint, metric, and non-goal.

---

## Workflow

### Phase 0: Check Existing Context
1. Check whether a `prd.md` (or target PRD path specified by the user) already exists. If so, read it to avoid overwriting existing sections (`§2`–`§4`).
2. Extract whatever the user has already provided (problem, target persona, rough solution, constraints, business goals).

### Phase 1: Targeted Discovery Interview (2–3 Short Rounds)
Ask at most **3–4 focused questions per round**. Skip anything already answered.

- **Round 1 — Problem, User & Pain:**
  - Who is the primary user/persona, and what exact job are they trying to get done?
  - How do they solve this today, and why is that painful, slow, or error-prone?
  - What is the concrete trigger moment that makes them reach for this product/feature?
- **Round 2 — Proposed Solution & Core Journey:**
  - In plain user terms (no tech jargon), what is the proposed experience from start to finish?
  - What is the single most valuable outcome the user walks away with?
  - What constraints matter most (trust/risk sensitivity, speed, mobile-first, regulatory domain)?
- **Round 3 — Scope, Non-Goals & Success Metrics:**
  - What MUST be in v1 (MVP) vs. explicitly deferred to v2+ (**Non-Goals**)?
  - How will we know v1 succeeded? (1–3 primary user/business KPIs + 1–2 guardrail metrics.)

### Phase 2: 1-Page Problem & Scope Brief — Alignment Gate (STOP & CONFIRM)
Before writing into `prd.md`, present a concise **Problem & Scope Brief** in chat:
- **Problem Statement** (2–3 crisp sentences)
- **Target Persona & Trigger Moment**
- **Proposed Solution** (plain-English summary + 3–5 step core user journey)
- **Primary KPIs & Guardrail Metrics**
- **v1 MVP Scope vs. Explicit Non-Goals**

**STOP here.** Ask the user to confirm, edit, or challenge the brief. Do **not** write `§1` to `prd.md` until they approve.

### Phase 3: Write `§1` to `prd.md`
Once approved:
1. Confirm the target file path (default: `prd.md` in the current project root) and load `references/problem-scope-template.md` (plus `references/worked-example.md` for quality calibration).
2. Create or update the target PRD file (preserving any existing `§2`–`§4` content).
3. Update the top progress bar to mark `[x] §1 Problem & Scope`.
4. Confirm the file path and tell the user they are ready to run **`prd-2-workflow-architecture`** next to design `§2` directly from `§1`.
