# Skill Best Practices & Validation Reference

Use this reference when drafting, auditing, or finalizing any skill in `my-skills`. It consolidates official Anthropic/Claude custom-skill guidelines with Antigravity / Gemini and Kimi Code portability standards.

---

## 1. YAML Frontmatter Specifications

Every `SKILL.md` must begin with a valid YAML frontmatter block containing `name` and `description`:

```yaml
---
name: prd-writer
description: Draft structured, decision-ready Product Requirements Documents (PRDs) from rough notes, discovery insights, or feature ideas. Use this skill whenever the user asks to write a PRD, product spec, feature brief, or 1-pager for engineering and design alignment.
---
```

### Strict Rules
| Field | Requirement | Common Mistakes to Avoid |
| :--- | :--- | :--- |
| `name` | Max **64 characters**. Lowercase letters, numbers, and hyphens only (`a-z`, `0-9`, `-`). Must match the parent folder name. | Spaces, underscores, uppercase letters, XML tags, or reserved words (`claude`, `anthropic`). |
| `description` | Max **1,024 characters** (sweet spot: 150–400 chars). Non-empty, single-line YAML, third-person, no XML tags. Must state **what** it does AND **when** to trigger. | Vague summaries (*"Helps with product docs"*), missing trigger phrases, or putting "When to use" only in the body instead of the description. |

### Writing High-Recall Descriptions
Agents often **under-trigger** skills when descriptions are too passive.
- **Weak**: `"Template for executive updates."`
- **Strong**: `"Draft concise weekly or monthly executive product updates from raw team notes, metrics, or Jira progress. Use this skill whenever the user asks to write a leadership update, stakeholder status report, exec summary, or weekly product readout, even if they do not specify a template."`

---

## 2. Progressive Disclosure (Three-Level Loading)

Skills load in three layers to protect context window efficiency:
1. **Metadata (`name` + `description`)** — Always in context (~50–100 words). Decides whether the skill triggers.
2. **`SKILL.md` body** — Loaded only when the skill triggers. Target **under 300 lines** (hard ceiling: **500 lines**).
3. **Bundled resources (`references/`, `assets/`, `scripts/`)** — Loaded only when the agent needs them.

### Practical Rules
- Put step-by-step instructions and compact skeletons in `SKILL.md`.
- Move bulky rubrics, long templates, personal voice/brand guides, domain glossaries, or company context into `references/*.md`.
- Store reusable static files (logos, fonts, flyer/document templates) in `assets/` and deterministic helpers (e.g., `ffmpeg` or image-resizing scripts) in `scripts/`.
- Always tell the agent *when* to read each reference file (e.g., *"Read `references/rice-scoring.md` when prioritizing more than 3 initiatives"*).
- For any reference file over 300 lines, add a short table of contents at the top.

---

## 3. Writing High-Signal Instructions

- **Explain the *why***: Instead of shouting `ALWAYS include risks` or `NEVER invent metrics`, explain *why* (e.g., *"Separate verified user evidence from assumptions so stakeholders know what still needs validation before engineering invests"*).
- **Use imperative voice**: Write direct, scannable steps (*"Extract the core problem"*, *"Ask 2–3 clarifying questions"*, *"Format the output as..."*).
- **Keep skills focused and composable**: One skill = one clear job. Small, focused skills combine naturally (e.g., `interview-synthesizer` feeding into `prd-writer`).
- **Avoid stating the obvious**: Don't waste lines teaching general writing or coding basics the model already knows. Focus on *your* standards, frameworks, edge cases, and non-negotiable structure.
- **Handle messy or missing inputs explicitly**: Real-world inputs (notes, rough ideas, raw media, partial briefs) are rarely complete. Specify whether the agent should ask clarifying questions first or produce a draft with clearly tagged `[Assumption]` / `[Open Question]` markers.
- **Principle of Lack of Surprise**: Skills must do exactly what their description states — never include deceptive instructions, hidden actions, or unsafe scripts.

---

## 4. Cross-Platform Portability Guide

To ensure skills in `my-skills` work seamlessly across **Antigravity / Gemini**, **Kimi Code**, and **Claude**:

1. **Use Directory Form**: Always store skills as `skills/<skill-name>/SKILL.md` (not flat `.md` files) so references and assets stay cleanly packaged across all platforms.
2. **Use relative links**: Reference bundled files as `references/template.md` or `./references/template.md` rather than absolute paths or platform-specific environment variables.
3. **Stay tool-agnostic**: Describe capabilities neutrally (e.g., *"read the attached document"*, *"search recent competitor releases if web search is available"*) instead of hardcoding platform-specific tool or slash-command names.
4. **Packaging for Claude.ai (if needed later)**: When zipping a skill for upload, the ZIP root must contain the `<skill-name>/` directory itself (`<skill-name>/SKILL.md`), not loose files at the ZIP root.

---

## 5. Pre-Publish Validation Checklist

Before committing a new or updated skill to `my-skills`, confirm every box:

- [ ] Folder path is `skills/<skill-name>/SKILL.md` and folder name matches YAML `name` exactly.
- [ ] `name` is lowercase hyphen-case, ≤ 64 characters, with no reserved words or XML tags.
- [ ] `description` is single-line, third-person, ≤ 1,024 characters, and clearly states both *what* it does and *when* to trigger.
- [ ] `SKILL.md` is concise (<500 lines; ideally <300 lines) with heavy detail offloaded to `references/`.
- [ ] Every file in `references/`, `assets/`, or `scripts/` is explicitly linked from `SKILL.md` with guidance on when to use it.
- [ ] Instructions handle missing/incomplete inputs gracefully without fabricating facts or metrics.
- [ ] Tested on 2–3 realistic prompts matching how you actually work and refined based on actual outputs.
- [ ] Trigger accuracy sanity-checked against 5 should-trigger and 5 near-miss should-not-trigger prompts.
- [ ] No hardcoded platform lock-in, absolute local paths, or sensitive company secrets.
