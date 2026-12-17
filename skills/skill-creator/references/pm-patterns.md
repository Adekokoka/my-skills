# Product Management Skill Patterns

Use this reference during **Stage 1 (Capture Intent)** and **Stage 3 (Draft the Skill)** when building PM skills. It provides tailored discovery questions, common frameworks, guardrails, and trigger patterns across the five core PM domains.

---

## 1. PRDs, Product Specs & User Stories

**Typical skills**: `prd-writer`, `feature-one-pager`, `user-story-splitter`, `acceptance-criteria-reviewer`

- **Key discovery questions to ask**:
  - What level of fidelity is needed (1-page pitch vs. full engineering-ready PRD)?
  - Which sections are mandatory for your team (Problem, Goals/Non-Goals, User Flows, Edge Cases, Dependencies, Rollout/Telemetry)?
  - Should user stories follow a specific format (e.g., Given/When/Then acceptance criteria, Jobs-to-be-Done)?
- **Essential guardrails**:
  - Always include an explicit **Non-Goals / Out of Scope** section to prevent scope creep.
  - Separate **validated evidence** from **assumptions** and list **open questions** with suggested owners (Eng, Design, Legal, Data).
  - Never invent baseline metrics or technical constraints — mark missing numbers as `[TBD]`.
- **Example trigger phrasing**: *"Use when the user asks to draft a PRD, product spec, feature brief, 1-pager, epic breakdown, or acceptance criteria from rough notes or ideas."*

---

## 2. Discovery, User Research Synthesis & Competitive Analysis

**Typical skills**: `interview-synthesizer`, `feedback-triager`, `competitive-teardown`, `opportunity-solution-tree`

- **Key discovery questions to ask**:
  - What raw sources will be fed in (transcripts, support tickets, NPS comments, app store reviews, competitor docs)?
  - How should insights be structured (themes with frequency/severity, verbatim quotes, Jobs-to-be-Done, or Opportunity Solution Trees)?
  - What decision should the synthesis unlock (what to build next, positioning differentiation, or research gaps)?
- **Essential guardrails**:
  - Anchor every theme in **verbatim quotes or observable behaviors** — avoid extrapolating claims not supported by the source material.
  - Distinguish between **pain frequency** (how many users mentioned it) and **pain intensity** (how blocking it is).
  - Call out sample-size limitations and potential bias (e.g., power users vs. churned users).
- **Example trigger phrasing**: *"Use when the user shares interview transcripts, survey responses, customer feedback, or competitor notes and wants themes, pain points, opportunities, or a competitive comparison."*

---

## 3. Strategy, Roadmaps, Prioritization & OKRs

**Typical skills**: `okr-drafter`, `roadmap-prioritizer`, `strategy-memo-writer`, `quarterly-planning-prep`

- **Key discovery questions to ask**:
  - What time horizon and altitude (quarterly team plan vs. annual product strategy)?
  - Which prioritization framework fits best (RICE, ICE, Value vs. Effort, MoSCoW, Cost of Delay)?
  - What strategic trade-offs or constraints must be surfaced (headcount, platform debt, revenue vs. retention)?
- **Essential guardrails**:
  - Force **explicit trade-offs**: every strategy or roadmap must state what you are choosing *not* to do and why.
  - Ensure OKRs measure **outcomes** (user/business behavior change), not **outputs** (shipping a feature).
  - Show scoring rationale transparently so stakeholders can debate the inputs rather than just the final rank.
- **Example trigger phrasing**: *"Use when the user wants to prioritize a backlog, draft quarterly OKRs, structure a product strategy doc, or turn initiatives into a themed roadmap."*

---

## 4. Stakeholder Comms, Exec Updates & GTM / Release Notes

**Typical skills**: `exec-status-update`, `launch-gtm-brief`, `release-notes-writer`, `stakeholder-alignment-email`

- **Key discovery questions to ask**:
  - Who is the exact audience (C-suite, sales/CS, engineering leads, or end customers)?
  - What is the desired action from the reader (FYI, unblock a decision, approve budget, or adopt a feature)?
  - What formatting constraints apply (BLUF / Pyramid Principle, Slack-ready bullets, red/yellow/green status)?
- **Essential guardrails**:
  - Lead with the **headline / decision needed** (BLUF — Bottom Line Up Front) in the first 2–3 lines.
  - Translate technical work into **customer or business impact** rather than listing tickets shipped.
  - Surface risks and asks directly — never bury blockers at the bottom.
- **Example trigger phrasing**: *"Use when the user wants to write an executive update, weekly product readout, stakeholder email, launch announcement, GTM brief, or customer-facing release notes."*

---

## 5. Metrics, Data Analysis & Experiment / A-B Test Design

**Typical skills**: `experiment-spec-writer`, `kpi-tree-builder`, `ab-test-readout`, `funnel-drop-off-analyzer`

- **Key discovery questions to ask**:
  - What is the primary decision metric (North Star / OEC) and what are the **guardrail metrics** (latency, churn, support load, revenue cannibalization)?
  - What hypothesis format should be used (*"If we [change], then [metric] will [move] for [segment] because [mechanism]"*)?
  - Are you designing an experiment pre-launch or interpreting results post-launch?
- **Essential guardrails**:
  - Always pair a **primary success metric** with **counter/guardrail metrics** to catch unintended regressions.
  - Clearly separate **correlation from causation** and flag sample-size, novelty-effect, or seasonality caveats.
  - End every readout with a clear **Ship / Iterate / Rollback** recommendation tied to pre-agreed decision criteria.
- **Example trigger phrasing**: *"Use when the user wants to design an A/B test, define success metrics or KPI trees, interpret experiment results, or diagnose funnel/retention changes."*

---

## Universal PM Quality Bar (Default Self-Check)

Most PM skills benefit from including a concise version of these checks at the end of `SKILL.md`:
1. **Decision-ready**: Is the recommendation, goal, or next action unmistakable within 15 seconds of skimming?
2. **Evidence-backed**: Are facts/data clearly separated from assumptions and open questions?
3. **Audience-calibrated**: Is the jargon, length, and level of detail right for the intended reader?
4. **Scoped**: Are non-goals, trade-offs, or constraints explicitly stated?
