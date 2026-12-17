# Personal & Creative Skill Patterns

Use this reference during **Stage 1 (Capture Intent)** and **Stage 3 (Draft the Skill)** when building personal, content, media, or creative skills. It provides tailored discovery questions, guardrails, and trigger patterns.

---

## 1. Personal Website Articles & Long-Form Writing

**Typical skills**: `blog-article-writer`, `newsletter-drafter`, `essay-editor`

- **Key discovery questions to ask**:
  - What is your personal writing voice (conversational, analytical, storytelling, punchy)? Do you have 1–2 sample posts we should store in `references/voice-guide.md`?
  - What is the target length, structure (hook, core argument, takeaways), and SEO/frontmatter format for your website (e.g., Markdown/MDX metadata, tags, meta description)?
  - Should the skill draft from scratch, expand rough voice notes/bullet points, or act as a sharp editor?
- **Essential guardrails**:
  - Match the user's **authentic voice** — explicitly ban generic AI clichés, filler intros (*"In today's fast-paced world..."*), and overly polished corporate tone.
  - Preserve the user's real opinions, anecdotes, and point of view instead of diluting them into neutral summaries.
  - Keep a separate `references/voice-guide.md` for tone, favorite phrasing, and "never say" lists so `SKILL.md` stays lean.
- **Example trigger phrasing**: *"Use when the user wants to draft, outline, or polish an article, blog post, essay, or newsletter for their personal website from rough notes or a topic idea."*

---

## 2. Social Media Posts & Content Repurposing

**Typical skills**: `social-post-writer`, `article-to-socials`, `linkedin-thread-crafter`

- **Key discovery questions to ask**:
  - Which platforms (LinkedIn, X/Twitter, Instagram captions, Threads) and what format constraints apply (character limits, carousel slides, hook lines, hashtags or no hashtags)?
  - Are you writing standalone posts or repurposing an article/video/idea into platform-native angles?
  - What call-to-action or engagement style fits your brand (thoughtful question, link in comments, no hard sell)?
- **Essential guardrails**:
  - Write **platform-native** copy — don't just copy-paste the same paragraph across LinkedIn and X.
  - Front-load the **first 1–2 lines (the hook)** so the post earns a "see more" click without feeling like clickbait.
  - Offer 2–3 distinct angle variations (e.g., story-led, contrarian insight, tactical breakdown) when the user hasn't picked an angle yet.
- **Example trigger phrasing**: *"Use when the user wants to write or repurpose content into social media posts, threads, captions, or short-form hooks."*

---

## 3. Video Editing, Scripting & Production Workflows

**Typical skills**: `video-edit-planner`, `short-form-video-editor`, `youtube-script-writer`, `ffmpeg-clip-helper`

- **Key discovery questions to ask**:
  - What kind of video (YouTube long-form, Reels/TikTok/Shorts, product demo, event recap) and target aspect ratio (`16:9`, `9:16`, `1:1`)?
  - Is the skill producing an **edit plan / cut list / script** (timestamps, B-roll, captions, pacing) OR running **deterministic editing scripts** (e.g., `ffmpeg` commands for trimming, resizing, burning subtitles, audio normalization)?
  - What pacing, caption style, and intro/outro conventions should stay consistent?
- **Essential guardrails**:
  - If the skill edits files via CLI tools (like `ffmpeg`), bundle tested helper commands in `scripts/` and **never overwrite original raw footage** — always write to a new output filename.
  - For scripts and edit plans, structure output with clear **timecodes / beats**, visual cues (A-roll vs. B-roll/on-screen text), and audio/music notes.
  - Clarify platform tool dependencies upfront (e.g., whether `ffmpeg` or a specific editor like CapCut/Premiere/DaVinci is expected).
- **Example trigger phrasing**: *"Use when the user wants to plan a video edit, trim/format clips, write a video script or shot list, or turn raw footage/transcripts into short-form cuts."*

---

## 4. Flyers, Posters & Visual Design

**Typical skills**: `event-flyer-designer`, `social-graphic-creator`, `thumbnail-brief-writer`

- **Key discovery questions to ask**:
  - What output format is expected — an **HTML/SVG/PNG deliverable**, an **image-generation prompt**, or a **structured design brief** (for Canva/Figma)?
  - What dimensions/aspect ratio (e.g., A4 print, Instagram `4:5` or `9:16` story, `16:9` banner) and print vs. digital requirements (bleed, safe margins, QR code)?
  - Do you have recurring brand colors, fonts, or logos to store in `references/brand-kit.md` or `assets/`?
- **Essential guardrails**:
  - Enforce **visual hierarchy**: one clear focal headline, essential logistics (What / When / Where / CTA) scannable in 3 seconds, and generous whitespace — never cram paragraphs onto a flyer.
  - Verify **exact spelling of names, dates, times, venues, and URLs** before generating final visuals or HTML/image outputs.
  - Check legibility and contrast (text over busy backgrounds needs overlays or solid containers).
- **Example trigger phrasing**: *"Use when the user wants to design a flyer, poster, event graphic, social banner, or visual layout brief."*

---

## 5. Personal Productivity & Everyday Workflows

**Typical skills**: `weekly-life-review`, `meeting-notes-cleaner`, `travel-itinerary-planner`, `book-notes-synthesizer`

- **Key discovery questions to ask**:
  - What recurring cadence or trigger kicks this off (daily, weekly, per-trip, per-book)?
  - What personal preferences, constraints, or templates should be remembered in `references/`?
  - What makes the output immediately usable (checklist, calendar-ready schedule, concise summary)?
- **Essential guardrails**:
  - Optimize for **low friction** — accept messy brain-dumps and turn them into clean, actionable structure without interrogating the user with 10 questions first.
  - Keep personal details, private contacts, or sensitive info out of shared/public skill files (store private context separately or pass it at runtime).

---

## Creative & Personal Quality Bar (Default Self-Check)

Most personal and creative skills benefit from including a concise version of these checks at the end of `SKILL.md`:
1. **Voice & style fidelity**: Does it sound/look like the user rather than generic AI output?
2. **Clarity & hook**: Is the main message or focal point unmistakable in the first 3 seconds?
3. **Format accuracy**: Does it match the target platform's length, dimensions, or file specs?
4. **Detail verification**: Are dates, names, links, and raw source details preserved accurately without fabrication?
