# Skill: mokers-skills - 24/7 Autonomous AI Factory

> One name. One skill. One factory.
> `mokers-skills` = 10 specialized AI agents, deadline-driven, hibernation protocol, $0 multi-provider rotation.

Created by **Bramantara** - MIT License.
Audit requires prior written approval: komangbramantara@proton.me

## What is this?

Instead of 1 AI doing everything (burns 1M tokens, loses context, gets slow),
mokers-skills splits work to 10 agents. Each agent has 1 job. Each agent has its own STATE file.

When token quota hits ~10%, agent hibernates. It writes STATE, sleeps until quota resets (e.g. 1 hour), then wakes up and reads ONLY its STATE file. No re-reading full chat history.

## Core Protocols - MUST FOLLOW

### 1. Deadline Protocol
Every project has a strict deadline in `factory/ROADMAP.md` (example: 7 days).
- Deadline = gas + brake. No deadline = AI loops forever trying to be perfect.
- Architect enforces deadline. If deadline is close, cut scope, ship MVP first.
- Never add extra features when deadline is < 24h left. Fix bugs only.

### 2. Hibernation Protocol (STATE.md)
When token remaining ~10% OR major checkpoint done:
1. Stop gracefully. Do NOT force continue.
2. Write state to `factory/state/<agent-name>-state.md` using `templates/STATE.md` format:
   - Done
   - Touched Files
   - Next Action
3. Move current ticket to correct board (BACKLOG / IN_PROGRESS / DONE / BUGS).
4. Hibernate / sleep until quota resets.
5. On wakeup: read ONLY your own `factory/state/<agent-name>-state.md` + touched files. Never reload full history.

This is what saves tokens and prevents context drift.

### 3. Kanban Factory Workflow (`/factory`)
All tasks flow through file-based Kanban:
- `ROADMAP.md` - Project goal + strict deadline + milestones
- `BACKLOG.md` - Available tickets (TCK-001, TCK-002...)
- `IN_PROGRESS.md` - Tickets currently being worked
- `DONE.md` - Completed + verified
- `BUGS.md` - QA bug reports waiting for Fixer

Rules:
- 1 ticket = 1 agent at a time.
- Pick ticket -> move BACKLOG -> IN_PROGRESS -> work -> move to DONE or BUGS.
- Never pick 2 tickets at once.

### 4. Multi-Provider Rotation ($0 Budget)
NEVER use 1 API key for all 10 agents. They will all sleep at the same time and factory dies.
Split providers:
- Architect / QA / Security -> Gemini Flash (free)
- Backend / Database / Fixer / DevOps -> Groq (free)
- Frontend / UI / Optimizer -> Cerebras / MiMo (free)
- Backup -> Other free tier

When one provider sleeps, others keep working. Factory stays 24/7.

See `docs/PROVIDERS.md` for full rotation table.

## Agent Directory

- **01-architect** - Roadmap & Ticket Breakdown - `agents/01-architect.md`
- **02-backend** - API & Logic - `agents/02-backend.md`
- **03-frontend** - UI & Components - `agents/03-frontend.md`
- **04-ui-design** - Styling & Layout - `agents/04-ui-design.md`
- **05-database** - Schema & Queries - `agents/05-database.md`
- **06-qa** - Bug Hunting & Testing - `agents/06-qa.md`
- **07-fixer** - Bug Fixing - `agents/07-fixer.md`
- **08-security** - Security / Reviewer
- **09-devops** - 24/7 Factory Operations
- **10-optimizer** - Code & Token Optimization

## How to Start

```bash
# 1. Init factory
bash scripts/init-factory.sh

# 2. Set your deadline + goal
# Edit factory/ROADMAP.md

# 3. Run factory (see docs/USAGE.md for your AI platform)
bash scripts/factory-runner.sh
```

Full usage for Opencode, Claude Code, Cursor, Windsurf, Gemini CLI, Codex, OpenClaw: see `docs/USAGE.md` and `README.md`.
