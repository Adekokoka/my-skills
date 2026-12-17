---
name: skill-creator
description: Create, audit, improve, and test reusable agent skills for Product Management and personal/creative workflows (such as articles, social posts, video editing, flyers, or productivity) following cross-platform best practices for Antigravity, Kimi Code, and Claude. Use this skill whenever the user wants to build a new skill from scratch, turn any workflow or template into a reusable skill, edit or optimize an existing skill, review a SKILL.md for quality, or refine a skill's trigger description.
---

# Skill Creator

A structured guide for designing, drafting, testing, and refining reusable skills — covering both **Product Management** workflows and **personal/creative** workflows (e.g., articles, social media, video editing, flyers/visuals, personal productivity) — that work cleanly across AI platforms (Antigravity / Gemini, Kimi Code, Claude, and other Agent Skills-compatible tools).

Your job is to figure out where the user is in the process and jump in seamlessly:
- **Starting from scratch** ("I want a skill for writing PRDs" or "I want a skill for editing short-form videos") → start at Stage 1.
- **Capturing an existing workflow** ("Turn what we just did into a skill") → extract the workflow from conversation history first, confirm gaps, then draft.
- **Improving or auditing an existing skill** → read the existing `SKILL.md`, diagnose gaps against `references/best-practices.md`, and jump to Stage 3–5.

Keep communication clear and approachable. Avoid unnecessary developer jargon; if you mention terms like *YAML frontmatter* or *progressive disclosure*, briefly explain what they mean in plain language.

---

## Stage 1: Capture Intent & Domain Context

Before drafting anything, clarify what the skill needs to do. If the workflow already happened in this conversation, pre-fill your answers from the conversation and ask the user to confirm or adjust.

First, identify the skill's domain and load the matching pattern guide if applicable:
- **Product Management** (PRDs, discovery, strategy/OKRs, stakeholder comms, metrics/experiments) → read `references/pm-patterns.md`.
- **Personal / Creative / Media** (articles, personal website/socials, video editing, flyers/design, personal productivity) → read `references/personal-creative-patterns.md`.
- **Other / Hybrid** → use the general questions below and borrow relevant guardrails from either reference.

Ask concise, targeted questions covering:
1. **Job to be done**: What specific task should this skill handle, and what makes a *great* output vs. a generic AI response?
2. **Trigger moments**: What real phrases or messy requests will the user type when they want this skill? (e.g., *"turn these interview notes into themes"*, *"draft a LinkedIn post from this idea"*, *"make a flyer for my event"*)
3. **Inputs & assets**: What will the user typically provide (rough notes, transcripts, raw clips, images, brand colors, links), and what should the agent do when key inputs are missing?
4. **Audience, style & output format**: Who is this for, what voice/visual style fits, and what exact deliverable or file format is expected?
5. **Boundaries (Non-goals)**: What adjacent tasks should this skill *not* handle so it stays focused and composable?

---

## Stage 2: Design the Skill Architecture

Apply **progressive disclosure** — keep the core instructions lean so the agent only loads heavy details when needed:

```text
skills/<skill-name>/
├── SKILL.md              # Required: frontmatter + core workflow (<500 lines; ideal <300)
├── references/           # Optional: templates, voice guides, rubrics, frameworks, brand rules
├── assets/               # Optional: static files used in outputs (logos, fonts, flyer/doc templates)
└── scripts/              # Optional: helper scripts for deterministic steps (e.g., video/image processing)
```

Before writing, decide:
- **Single-purpose check**: If the request bundles multiple distinct jobs (e.g., *both* video editing *and* social copy distribution, or *both* research synthesis *and* GTM planning), recommend splitting them into separate, composable skills that can work together.
- **What stays in `SKILL.md` vs. bundled folders**: Keep the step-by-step workflow, decision rules, and concise output skeleton in `SKILL.md`. Move long templates, personal voice/style guides, brand palettes, or scoring rubrics into `references/`, static files into `assets/`, and repetitive processing commands into `scripts/`. Link each file from `SKILL.md` with clear guidance on *when* to use it.
- **Cross-platform portability**: Write instructions in platform-neutral language. Refer to supporting files using relative paths (`references/style-guide.md`). Avoid hardcoding platform-specific tool names unless the skill strictly depends on a specific tool.

---

## Stage 3: Draft the Skill

Read `references/best-practices.md` before finalizing the draft to ensure every technical constraint and quality standard is met.

### 1. Write the YAML Frontmatter
Every `SKILL.md` starts with `name` and `description`:
- **`name`**: Lowercase letters, numbers, and hyphens only; max 64 characters; matches the folder name (e.g., `prd-writer`, `social-article-writer`, `flyer-designer`). Never include reserved words like `claude` or `anthropic`.
- **`description`**: Single-line, third-person, max 1,024 characters (aim for 150–400 characters), no XML tags. State **both** what the skill does **and** explicit trigger contexts. Because agents often under-trigger skills, be slightly proactive — include natural user phrasings and edge cases where the skill should activate even if the user does not name it explicitly.

### 2. Write the `SKILL.md` Body
Structure the body so an agent can execute it reliably without guesswork:
- **Purpose & Perspective**: 2–3 sentences explaining the outcome and point of view (e.g., PM rigor, personal editorial voice, visual hierarchy).
- **Inputs & Missing-Info Handling**: Tell the agent what to extract from user input, when to ask clarifying questions first, and how to explicitly label assumptions if the user wants a fast draft.
- **Step-by-Step Workflow**: Use clear imperative steps. Explain *why* key steps matter rather than relying on heavy-handed `ALWAYS`/`NEVER` commands — agents generalize far better when they understand the reasoning.
- **Output Structure**: Define the exact headings, deliverable format, aspect ratio/specs, or table columns expected (or point to `references/` for long templates).
- **Examples**: Include 1–2 brief, realistic examples showing strong vs. weak outputs or input → output patterns.
- **Self-Check Before Responding**: Add 3–5 concrete verification checks the agent should run before delivering output (tailored to the skill — e.g., evidence vs. assumptions for PM skills, voice & hook strength for articles, readability & contrast for flyers).

---

## Stage 4: Test & Iterate Inline

A skill is only done once it performs well on real-world prompts. Keep this loop lightweight and practical:

1. **Draft 2–3 realistic test prompts**: Write prompts the way the user actually types — rough ideas, partial notes, real constraints, or messy source material (not sterile one-liners). Share them with the user to approve or tweak.
2. **Run the prompts inline**: Follow the draft `SKILL.md` step-by-step on each test prompt and show the resulting outputs directly in chat (or save files if the skill produces documents/media).
3. **Review with a Quality Rubric**: Evaluate each output with the user on what matters for that skill type:
   - **Completeness**: Did it capture all required elements and edge cases?
   - **Audience & style fit**: Is the tone, voice, depth, or visual feel right?
   - **Actionability / craft**: Can the user publish, ship, or act on this with minimal rework?
   - **Accuracy & restraint**: Did it avoid fabricating facts/details and flag missing info clearly?
   *(Note: For subjective creative skills like articles, socials, video, or flyers, rely primarily on qualitative taste and voice alignment rather than rigid pass/fail checklists.)*
4. **Refine and generalize**: Turn user feedback into general improvements to `SKILL.md` — avoid overfitting to one test prompt. Remove any instructions that caused fluff, wasted steps, or robotic phrasing. Re-test until the user is satisfied.

---

## Stage 5: Trigger & Final Validation

Before saving the skill to the repository, verify that agents will invoke it at the right times and that it passes all structural checks:

1. **Trigger sanity check**: Draft 5 realistic **should-trigger** prompts (varied casual and formal phrasings that do not mention the skill name) and 5 tricky **should-not-trigger** near-misses (adjacent requests that share keywords but belong to a different skill or plain chat).
2. **Tune the `description`**: If any should-trigger prompt feels borderline or any near-miss could falsely trigger the skill, sharpen the `description` frontmatter to clarify scope and boundaries.
3. **Run the final checklist**: Verify the skill against the Pre-Publish Checklist in `references/best-practices.md` (frontmatter limits, directory naming, line count, relative links, portability, and Principle of Lack of Surprise).

---

## Updating an Existing Skill

When modifying a skill that already exists in `my-skills`:
- **Preserve the folder name and `name` field** (do not rename `prd-writer` to `prd-writer-v2` unless intentionally creating a separate skill).
- **Diagnose before adding**: Identify what actually broke or felt generic in real use. Prefer tightening or clarifying existing instructions over piling on extra rules.
- **Re-run at least 2 test prompts** (including one that previously failed and one that previously passed) to confirm the edit improved quality without regressions.

---

## Reference Files

- Read `references/best-practices.md` before finalizing any skill draft or auditing an existing skill for frontmatter rules, progressive disclosure standards, cross-platform compatibility, and the pre-publish checklist.
- Read `references/pm-patterns.md` during Stage 1 and Stage 3 when creating a Product Management skill.
- Read `references/personal-creative-patterns.md` during Stage 1 and Stage 3 when creating a personal, writing, social media, video, or design/flyer skill.
