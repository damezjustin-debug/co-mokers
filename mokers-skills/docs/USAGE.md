# How to Use mokers-skills on Any AI Platform

mokers-skills is just Markdown + file-based Kanban. It works on ANY AI coding tool that can read files and follow instructions. You don't need a special plugin.

## Quick Start (All Platforms)

```bash
# 1. Clone / download mokers-skills
# 2. Init factory
bash scripts/init-factory.sh

# 3. Set deadline + goal
# Edit factory/ROADMAP.md

# 4. Start factory
bash scripts/factory-runner.sh
```

Then tell your AI: **"Read SKILL.md and run mokers-skills. Pick TCK-001."**

---

## 1. Opencode (Recommended)

Opencode has native agent + skill support.

**Setup:**
1. Copy `mokers-skills/` to your project, or to `~/.config/opencode/skills/mokers-skills/`
2. Copy `opencode.json` example to your project root (or merge with yours)
3. Open Opencode, pick agent: `architect`, `backend`, etc.

**Run:**
```
> Read SKILL.md, init factory, pick TCK-001 and work as backend agent.
> Follow hibernation protocol: if token ~10%, write factory/state/backend-state.md and sleep.
```

**Why Opencode is best for this:** You can switch agents with 1 command, and each agent keeps its own STATE file.

## 2. Claude Code / Claude CLI

**Setup:**
1. Copy `mokers-skills/` into your project
2. Claude Code reads Markdown skills automatically

**Run:**
```bash
claude "Read SKILL.md in mokers-skills. You are Agent 01-architect. Break ROADMAP into BACKLOG tickets."
claude "Read SKILL.md. You are Agent 02-backend. Pick TCK-002 from factory/BACKLOG.md and implement it. Follow hibernation protocol."
```

Tip: Run one Claude session per agent. Don't mix agents in one session or context will blow up.

## 3. Cursor

**Setup:**
1. Copy `mokers-skills/` into project
2. Open Cursor, open `SKILL.md` in context

**Run:**
- Use Composer / Agent mode
- Paste: `Read SKILL.md. You are 03-frontend. Pick TCK-003 from factory/BACKLOG.md. Follow hibernation protocol.`

Tip: Use Cursor Rules: copy `agents/03-frontend.md` content into a Cursor Rule for that task.

## 4. Windsurf

**Setup:** Same as Cursor - copy folder into project.

**Run:**
- Use Cascade Agent mode
- Prompt: `Read SKILL.md. You are 05-database. Pick TCK-001. Work, then write factory/state/database-state.md.`

## 5. Gemini CLI

**Setup:**
```bash
# Copy mokers-skills to project
gemini "Read SKILL.md. You are Agent 06-qa. Test DONE tickets and log bugs to factory/BUGS.md"
```

Gemini Flash is great for Architect / QA / Security because it's fast + free tier is generous.

## 6. OpenAI Codex (CLI / VS Code)

**Setup:** Copy folder into project.

**Run:**
```bash
codex "Read SKILL.md. You are Agent 07-fixer. Fix BUG-001 from factory/BUGS.md. Do not add new features."
```

## 7. OpenClaw / Hermess / Other Skill-Compatible Tools

**Setup:**
1. Copy `mokers-skills/` to your skills directory (usually `~/.openclaw/skills/` or similar)
2. Check `skill.json` - it declares compatibility

**Run:** Same prompt pattern: `Read SKILL.md. You are <agent>. Pick <ticket>.`

## 8. Any AI Chat (ChatGPT / Gemini / Meta AI / Grok) - No Coding Tool

Even without a coding tool, you can use mokers-skills as a planning system:

1. Paste `SKILL.md` into chat
2. Paste your `factory/ROADMAP.md`
3. Ask: `Break this into BACKLOG tickets like mokers-skills does.`
4. Copy result back to `factory/BACKLOG.md`

You won't get 24/7 auto-run, but you get the 10-agent thinking + hibernation planning.

## 9. Manual / Solo Mode (No AI Runner)

If you work alone:
- You are Architect + DevOps.
- Let AI do one ticket at a time.
- After each ticket, force AI to write STATE file before you close chat.
- Next chat, paste ONLY that STATE file + touched files. Don't paste full history.

This alone saves 70%+ tokens.

---

## Hibernation in Practice (All Platforms)

When AI says "token low" / you see quota ~10%:
1. Tell AI: `Hibernasi sekarang. Tulis factory/state/<agent>-state.md`
2. Close session
3. Wait for quota reset (usually 1 hour, check your provider)
4. New session: `Bangun. Baca ONLY factory/state/<agent>-state.md + touched files. Lanjut Next Action.`

Do NOT paste old chat history. That's the whole trick.

## Common Mistakes

- ❌ 1 AI does everything -> context 100MB, slow, hallucinates
- ❌ 1 API key for all agents -> all sleep at same time
- ❌ No deadline -> AI keeps polishing forever, never ships
- ❌ No STATE file -> next session starts from zero, repeats work
- ✅ 1 ticket = 1 agent = 1 STATE file
- ✅ Deadline first, features second
