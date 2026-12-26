# my-skills

Personal repository of reusable Agent Skills for Product Management and personal/creative workflows (writing, socials, video, design, productivity), designed to work across platforms (Antigravity / Gemini, Kimi Code, Claude, and other Agent Skills-compatible tools).

## Repository Structure

```text
my-skills/
├── README.md
├── sync.sh                     # Symlinks skills into Antigravity & Kimi Code
└── skills/
    ├── skill-creator/          # Guide for creating, testing, and refining skills
    │   ├── SKILL.md
    │   └── references/
    │       ├── best-practices.md
    │       ├── pm-patterns.md
    │       └── personal-creative-patterns.md
    ├── website-linkedin-writer/ # Website (adeolafolarin.com) & LinkedIn writing
    │   ├── SKILL.md
    │   └── references/
    │       ├── voice-guide.md
    │       └── format-templates.md
    ├── faith-ig-writer/        # Scripture-grounded Instagram devotionals
    │   ├── SKILL.md
    │   └── references/
    │       └── devotion-voice-guide.md
    └── ai-prd-suite/           # 6-skill Living AI PRD, Prompt Design & Audit Suite
        ├── prd-1-problem-scope/           # §1 Problem, Persona, Solution, Scope & KPIs
        │   ├── SKILL.md
        │   └── references/
        │       ├── problem-scope-template.md
        │       └── worked-example.md
        ├── prd-2-workflow-architecture/  # §2 Agentic AI Workflow & Guardrails
        │   ├── SKILL.md
        │   └── references/
        │       ├── framework-menu.md
        │       ├── workflow-spec-template.md
        │       └── worked-example.md
        ├── prd-3-prompts/          # Versioned prompts/ companion to §2
        │   ├── SKILL.md
        │   └── references/
        │       ├── prompt-taxonomy.md
        │       ├── prompt-templates.md
        │       └── worked-example.md
        ├── prd-4-conversational-ux/    # §3 AI UI Surfaces, Approvals & Streaming UX
        │   ├── SKILL.md
        │   └── references/
        │       ├── ux-spec-template.md
        │       └── worked-example.md
        ├── prd-5-grc-evals-launch/         # §4 Security, Legal, Evals & Phased Rollout
        │   ├── SKILL.md
        │   └── references/
        │       ├── grc-evals-launch-template.md
        │       └── worked-example.md
        └── prd-6-adversarial-review/     # Independent pre-build PRD & pre-ship UAT audit
            ├── SKILL.md
            └── references/
                ├── audit-rubric.md
                └── worked-example.md
```

## Quick Setup (Mac / Linux)

Clone once and run `./sync.sh` to symlink every skill into both **Antigravity** (`~/.gemini/config/skills/`) and **Kimi Code** (`~/.kimi/skills/`):

```bash
git clone https://github.com/Adekokoka/my-skills.git ~/my-skills
cd ~/my-skills
chmod +x sync.sh
./sync.sh
```

Whenever you add or update skills on GitHub, sync all platforms with one command:

```bash
~/my-skills/sync.sh --pull
```

## Available Skills

| Skill | Purpose |
| :--- | :--- |
| [`skill-creator`](./skills/skill-creator/SKILL.md) | Create, audit, test, and refine reusable skills (PM, personal, creative, or general) following cross-platform best practices. |
| [`website-linkedin-writer`](./skills/website-linkedin-writer/SKILL.md) | Draft, refine, and repurpose articles for `adeolafolarin.com` and LinkedIn/social posts in Adeola's practitioner voice. |
| [`faith-ig-writer`](./skills/faith-ig-writer/SKILL.md) | Write scripture-grounded Instagram devotionals (250–380 words, KJV default, present-tense declarations) in Adeola's pastoral voice. |
| [`prd-1-problem-scope`](./skills/ai-prd-suite/prd-1-problem-scope/SKILL.md) | Define Problem Statement, Target Persona, Proposed Solution, KPIs, and Explicit Non-Goals for `§1` of a shared living PRD (`prd.md`). |
| [`prd-2-workflow-architecture`](./skills/ai-prd-suite/prd-2-workflow-architecture/SKILL.md) | Design the Agentic AI workflow, autonomy level, tool contracts, permission guardrails, memory strategy, and cross-functional handoffs for `§2` of `prd.md`. |
| [`prd-3-prompts`](./skills/ai-prd-suite/prd-3-prompts/SKILL.md) | Design versioned system, tool, subagent, classifier, maintenance, and error-feedback prompts into a separate `prompts/` folder linked from `§2`. |
| [`prd-4-conversational-ux`](./skills/ai-prd-suite/prd-4-conversational-ux/SKILL.md) | Design UI surfaces, streaming/progress states, editable approval cards, clarification chips, interruption/undo UX, and memory controls for `§3` of `prd.md`. |
| [`prd-5-grc-evals-launch`](./skills/ai-prd-suite/prd-5-grc-evals-launch/SKILL.md) | Define Security, Prompt-Injection Defenses, Privacy/PII, Legal/Compliance, AI Eval Suites, Fallbacks, and Phased Rollout for `§4` of `prd.md`. |
| [`prd-6-adversarial-review`](./skills/ai-prd-suite/prd-6-adversarial-review/SKILL.md) | Independently audit a completed AI PRD (`prd.md` + `prompts/`) or staging build for contradictions, unguarded risks, missing edge cases, and weak evals. |

> **Architectural Inspiration (`ai-prd-suite`):** The agentic design patterns codified in `skills/ai-prd-suite/` (single-loop orchestration, fail-closed tool contracts, layered permission tiers, KV-cache-aware prompt boundaries, multi-tier memory hygiene, and independent adversarial verification) were distilled from studying the public architectural case-study archive at [Anthropic-Leaked-Source-Code](https://github.com/Adekokoka/Anthropic-Leaked-Source-Code). All skill instructions, templates, and worked examples are clean-room PM frameworks.

## Cross-Platform Compatibility

Every skill in `skills/<skill-name>/` follows the Agent Skills open standard:

- **Antigravity / Gemini**: Workspace `.agents/skills/<skill-name>/` or global `~/.gemini/config/skills/<skill-name>/`
- **Kimi Code**: Workspace `skills/<skill-name>/` or global `~/.kimi/skills/<skill-name>/` (or `~/.agents/skills/<skill-name>/`)
- **Claude (Claude Code / Claude.ai)**: `~/.claude/skills/<skill-name>/` or zipped with `<skill-name>/` as the root folder for Claude.ai upload
