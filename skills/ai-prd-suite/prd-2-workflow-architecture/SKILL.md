---
name: prd-2-workflow-architecture
description: Design AI autonomy level, tool contracts, permission guardrails, memory, and handoffs for §2 of prd.md before coding. Use when scoping an AI workflow vs. agent or defining tool and approval boundaries.
---

# Agentic Workflow Architect (`§2` of the Living PRD)

This skill owns **Section 2 (`Agentic Workflow Architecture`)** of a shared living `prd.md` document. It translates a clearly defined **Problem & Proposed Solution** into a disciplined, engineer-ready AI workflow architecture—*before* a single line of code is written.

It works standalone or as Step 2 of the 5-skill AI PRD suite (`skills/ai-prd-suite/`):
1. `prd-1-problem-scope` (`§1`)
2. `prd-2-workflow-architecture` (`§2` — **this skill**, reads `§1`)
3. `prd-3-prompts` (`prompts/` — reads `§1` + `§2`)
4. `prd-4-conversational-ux` (`§3` — reads `§1` + `§2`)
5. `prd-5-grc-evals-launch` (`§4` — reads `§1`–`§3`)

---

## Core Principles

1. **Problem & Solution Are Mandatory Inputs:** An agentic workflow is a *how*, never a *why*. Always read `§1` of `prd.md` (or the user's input) first. If the **Problem Statement** or **Proposed Solution** is missing or vague, pause and sharpen those 2–3 sentences before designing any AI workflow.
2. **Minimum Viable Autonomy (YAGNI):** Our 4-pillar + 3-layer framework (`references/framework-menu.md`) is a **diagnostic menu**, *not* a mandatory checklist. Always default to the **simplest viable architecture** (No AI → Single Prompt → Deterministic Workflow → Single-Loop Agent → Multi-Agent). Explicitly mark unneeded components (e.g., subagents, deferred tool search, background memory) as **"Not needed for v1"** with a 1-line reason.
3. **Never Re-Ask What `§1` Already Answered:** Extract persona, stakes, user journey, constraints, and non-goals directly from `§1`. Only interview the user on technical, trust, capability, and operational gaps.
4. **Prompts Are UX; Deterministic Code Is Security:** Never rely on prompt instructions alone to prevent destructive, irreversible, or unauthorized actions. Always enforce hard boundaries in code (validation, permission tiers, circuit breakers).
5. **Align on the Architecture View Before Writing `§2`:** Present a concise end-to-end visual architecture diagram + 1-page summary and wait for explicit user approval before generating the full `§2` specification.
6. **Less Is More:** Keep both the alignment view and final `§2` crisp and scannable — cut filler and repetition, favor diagrams/tables/tight bullets over prose walls, and never drop relevant decisions, guardrails, or open risks.

---

## Workflow

### Phase 0: Intake & Readiness Gate
1. Check if `prd.md` (or the user-specified PRD file) exists and read `§1. Problem & Scope`.
2. Verify that **Problem Statement**, **Target User**, **Proposed Solution**, and **Stakes/Constraints** are clear.
   - If clear: briefly summarize what you extracted from `§1` in 3–4 bullets so the user knows you didn't miss anything, then move straight to Phase 1.
   - If missing/vague (standalone run without `§1`): ask 2–3 quick questions to lock the Problem & Proposed Solution first.

### Phase 1: Targeted Architecture Interview (2–3 Short Rounds)
Consult `references/framework-menu.md` as your diagnostic checklist. Ask at most **3–4 sharp questions per round**, tailored strictly to what this specific product needs:

- **Round 1 — Autonomy Gate & Capability Surface ("Eyes" vs. "Hands"):**
  - Does the user's job require an open-ended reasoning loop (true agent), or can a fixed multi-step pipeline (deterministic workflow) handle it faster and cheaper?
  - What data must the AI **read** ("eyes") vs. what state can it **change** ("hands")? Are integrations internal/custom-built or external third-party (MCP/APIs)?
- **Round 2 — Trust, Blast Radius & Human-in-the-Loop:**
  - What is the worst-case mistake the AI could make?
  - Which write/external actions can **Auto-Run**, which require **Human Confirmation (and should the user be able to edit parameters inline before approving?)**, and which must be **Hard-Blocked / Bypass-Immune**?
- **Round 3 — Context, Memory & Operational Shape (Only Ask What Applies):**
  - Does the AI need to remember facts/preferences **across sessions**, or only within a single turn/session? What must *never* be stored?
  - Is the flow purely reactive (user-initiated) or also proactive/scheduled (cron, webhooks)?
  - Are there heavy research/verification steps that justify a separate subagent, or is a single agent loop sufficient for v1?
  - What are the acceptable latency and cost ceilings per user task?

### Phase 2: End-to-End Architectural View & Alignment Gate (STOP & CONFIRM)
Before writing the full `§2` specification, present a **concise End-to-End Architectural View** in chat:
1. **Autonomy Verdict:** Single Prompt / Deterministic Workflow / Single-Loop Agent / Multi-Agent — and *why*.
2. **End-to-End Flow Diagram:** A clean Mermaid `flowchart` showing User → Loop/Orchestrator → Read/Write Tools & Permission Gate → Memory/Context → Output/Verification.
3. **Included vs. Deferred Summary Table:** Which layers from `references/framework-menu.md` are **In v1** vs. **Explicitly Excluded for v1** (keeping the design lean).
4. **Top 2–3 Architectural Trade-offs / Risks** for the user to weigh in on.

**STOP here.** Explicitly ask: *"Does this end-to-end architecture match what you want? Any changes before I write the full `§2` specification into `prd.md`?"* Do **not** generate `§2` until the user confirms.

### Phase 3: Write `§2` to `prd.md`
Once the user approves the architectural view:
1. Load `references/workflow-spec-template.md` (and `references/worked-example.md` for quality and YAGNI calibration).
2. **Scale output to the Autonomy Verdict:** If the approved verdict is **Level 0 (No AI)**, **Level 1 (Single Prompt)**, or **Level 2 (Deterministic Workflow)**, keep `§2` lean — adapt the diagram to a simple pipeline and mark inapplicable subsections (e.g., Multi-Agent, Deferred ToolSearch, Compaction) as `"Not applicable"` in one line rather than forcing an agent-sized spec.
3. Write `§2. Agentic Workflow Architecture` into the target PRD file (default `prd.md`, preserving `§1` and any existing `§3`–`§4` content). If running standalone and no `prd.md` exists yet, create it with the Living PRD header and mark `[x] §2 Agentic Workflow`.
4. Ensure the **Cross-Functional Handoff Table** (`§2.8`) is populated so downstream skills (`prd-4-conversational-ux` for `§3` and `prd-5-grc-evals-launch` for `§4`) pick up every UI and compliance implication automatically.
5. Confirm completion and recommend running **`prd-3-prompts`** (to generate versioned prompt files in `prompts/`) and/or **`prd-4-conversational-ux`** next to design `§3` directly from `§1` + `§2`.
