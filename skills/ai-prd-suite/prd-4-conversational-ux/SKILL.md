---
name: prd-4-conversational-ux
description: Design AI UI surfaces, streaming states, editable approval cards, clarification chips, undo/interrupts, and memory controls for §3 of prd.md. Use when translating AI workflows and guardrails into UX.
---

# Design & Conversational UX (`§3` of the Living PRD)

This skill owns **Section 3 (`Design & Conversational UX`)** of a shared living `prd.md` document. It translates the product goals (`§1`) and agentic capability/guardrail model (`§2`) into concrete, high-trust user interfaces and conversational interaction patterns.

It works standalone or as part of the 5-skill AI PRD suite (`skills/ai-prd-suite/`):
1. `prd-1-problem-scope` (`§1`)
2. `prd-2-workflow-architecture` (`§2` — reads `§1`)
3. `prd-3-prompts` (`prompts/` — reads `§1` + `§2`)
4. `prd-4-conversational-ux` (`§3` — **this skill**, reads `§1` + `§2`)
5. `prd-5-grc-evals-launch` (`§4` — reads `§1`–`§3`)

---

## Core Principles

1. **Read `§1` + `§2` First — Zero Repeated Questions:** Extract the target persona, core user journey (`§1`), tool contracts, permission tiers, memory policy, and `§2.8` UX handoffs directly from `prd.md`. Never re-ask what is already defined.
2. **Match Friction to Risk:** Do not put a confirmation modal on every action.
   - Read-only / Auto-Allow actions → silent or lightweight inline progress states.
   - Tier 2 writes → **inline editable approval cards** (`updatedInput` pattern: let users tweak parameters directly inside the card before approving).
   - Tier 3 `safetyCheck` / destructive actions → high-friction confirmation + step-up auth UI.
3. **Design the Wait, Not Just the Answer:** Specify streaming text, tool-in-progress activity labels, parallel-tool grouping, async completion notifications, and mid-flight user interruption UX (`cancel` vs. `block`/queued).
4. **Structured Choices Over Prose Walls:** For predictable ambiguities, design tappable choice chips (with a `(Recommended)` default first and an `"Other"` free-text option) rather than open-ended back-and-forth prose.
5. **Healthy Pushback to `§2`:** If a `§2` guardrail creates excessive UX friction (e.g., asking confirmation on a harmless reversible edit), explicitly flag a recommended adjustment (such as `Auto-Allow + Undo Toast`) during Phase 2 alignment.
6. **Align Before Writing `§3`:** Present a concise UX Flow & Component Map and wait for explicit approval before writing `§3` into `prd.md`.
7. **Less Is More:** Keep `§3` crisp and scannable — prefer compact flows, wireframes, and tables over prose walls, removing repetition while preserving every state, approval control, error path, and constraint.

---

## Workflow

### Phase 0: Intake & Context Extraction
1. Read `prd.md` (`§1` and `§2`, especially `§2.4`, `§2.5`, `§2.6`, and `§2.8`).
2. Briefly summarize the UX-relevant inputs you extracted (primary persona, surface constraints, Tier 2/3 actions needing approval cards, long-running/async tools, and whether cross-session memory is enabled).
   - If run standalone without `prd.md`: ask for the core user journey and key AI actions/approvals first.

### Phase 1: Targeted UX Discovery Interview (2–3 Short Rounds)
Ask at most **3–4 focused questions per round**, skipping anything already clear from `§1`/`§2`:

- **Round 1 — Surface, Entry Points & Modality:**
  - Where does this experience live (chat-first mobile/web, embedded copilot panel, inline action button, or hybrid)?
  - How does the user start a session (blank prompt + suggested starter chips, contextual trigger from a screen, or proactive notification)?
  - Should tool outputs render as rich structured cards/charts/tables inline in chat, or mostly concise prose?
- **Round 2 — Approvals, Ambiguity, Interrupts & Recovery:**
  - For Tier 2 approval cards: which fields should users be able to **edit inline** before tapping Approve, and what happens if they tap Reject (silent cancel vs. optional "tell the AI why" feedback)?
  - If the user sends a new message while tools are still running, how should the UI communicate queued vs. cancelled work?
  - How should Undo / Rollback work for reversible Auto-Allow actions?
- **Round 3 — Tone, Transparency & Memory Controls (Only Ask What Applies):**
  - What voice/tone fits the persona (e.g., concise executive, warm coach, technical peer)? Any strict formatting rules (no emojis, numeric brevity, source citations)?
  - If `§2` includes cross-session memory: how can users inspect, edit, or delete what the AI remembers?

### Phase 2: UX Flow & Component Map — Alignment Gate (STOP & CONFIRM)
Before writing `§3`, present a concise **UX Architecture Preview** in chat:
1. **Interaction & State Flow Diagram** (Mermaid `flowchart` showing Entry → Streaming/Progress → Clarification / Editable Approval Card → Result / Undo / Error state).
2. **Core UI Component Inventory Table** (exact cards, chips, progress states, and controls mapped 1:1 to `§2` tools).
3. **Any UX Pushback on `§2` Guardrails** (e.g., friction tradeoffs to resolve before locking `§3`).

**STOP here.** Ask the user to confirm or adjust the UX map. Do **not** write `§3` to `prd.md` until approved.

### Phase 3: Write `§3` to `prd.md`
Once approved:
1. Load `references/ux-spec-template.md` (and `references/worked-example.md` for quality calibration).
2. Write `§3. Design & Conversational UX` into the target PRD file (default `prd.md`, preserving `§1`, `§2`, and any existing `§4` content). If running standalone and no `prd.md` exists yet, create it with the Living PRD header and mark `[x] §3 Design & UX`.
3. If the user approved any `§3.6` UX pushback that changes a permission tier or tool behavior from `§2`, update `§2.5` in `prd.md` at the same time so `§2` and `§3` never contradict each other.
4. Update the top progress bar in `prd.md` to `[x] §3 Design & UX`.
5. Confirm completion and recommend running **`prd-5-grc-evals-launch`** next to complete `§4` directly from `§1`–`§3`.
