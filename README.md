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
    └── faith-ig-writer/        # Scripture-grounded Instagram devotionals
        ├── SKILL.md
        └── references/
            └── devotion-voice-guide.md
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

## Cross-Platform Compatibility

Every skill in `skills/<skill-name>/` follows the Agent Skills open standard:

- **Antigravity / Gemini**: Workspace `.agents/skills/<skill-name>/` or global `~/.gemini/config/skills/<skill-name>/`
- **Kimi Code**: Workspace `skills/<skill-name>/` or global `~/.kimi/skills/<skill-name>/` (or `~/.agents/skills/<skill-name>/`)
- **Claude (Claude Code / Claude.ai)**: `~/.claude/skills/<skill-name>/` or zipped with `<skill-name>/` as the root folder for Claude.ai upload
