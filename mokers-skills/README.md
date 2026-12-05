# 🏭 mokers-skills: 24/7 Autonomous AI Factory ($0 Budget)

> **Build apps 24/7 with 10 specialized AI agents, deadline-driven execution, and Hibernation Protocol — running entirely on free tiers ($0 budget).**
>
> Created by **Bramantara** — MIT License.
> Audit requires prior written approval: **komangbramantara@proton.me**

---

## What is mokers-skills?

**mokers-skills** is an open-source skill package that turns your AI coding tool into a 24/7 software factory.

Instead of 1 AI doing everything — burning 1M tokens, losing context, getting slow — mokers-skills splits work to **10 specialized AI agents**. Each agent has 1 job, 1 STATE file, and knows when to sleep and wake up.

It was built from real experience: building apps with MiMo free tier, burning 1M tokens, and learning how to survive on free quotas without losing progress.

---

## What Does It Do? (Functions)

### Core Functions

1. **Build apps 24/7** — Factory keeps running even when you sleep. Agents pick tickets, work, hibernate, wake up, continue.
2. **Deadline-driven execution** — Every project has a strict deadline (e.g. 7 days). No deadline = AI loops forever trying to be perfect.
3. **Hibernation Protocol** — When token quota hits ~10%, agent writes `STATE.md` (Done / Touched Files / Next Action), sleeps until quota resets (e.g. 1 hour), then wakes up reading ONLY that STATE file.
4. **10-agent orchestration** — Architect plans, Backend / Frontend / Database build, QA finds bugs, Fixer fixes, Security reviews, DevOps keeps factory alive, Optimizer saves tokens.
5. **File-based Kanban** — No database, no complex setup. Just `ROADMAP.md` → `BACKLOG.md` → `IN_PROGRESS.md` → `DONE.md` / `BUGS.md`.
6. **Multi-provider rotation** — Split agents across Groq, Cerebras, Gemini, MiMo, OpenRouter so they never all sleep at once.

### 10 Agents - Who Does What?

| # | Agent | Job |
|---|---|---|
| 01 | **Architect / PM** | Roadmap, deadline, break epics into tickets. No coding. |
| 02 | **Backend** | APIs, business logic, auth, server routing. |
| 03 | **Frontend** | UI components, pages, client state. |
| 04 | **UI / Design** | Colors, layout, Tailwind/CSS, visual polish. |
| 05 | **Database** | Schema, migrations, queries, indexing. |
| 06 | **QA / Bug Hunter** | Test, find bugs, log to `BUGS.md`. Does NOT fix. |
| 07 | **Fixer** | Fix bugs from `BUGS.md` only. No new features. |
| 08 | **Security / Reviewer** | Audit SQLi, XSS, auth bypass, secret leaks. |
| 09 | **DevOps** | 24/7 keeper, builds, deploys, wakes sleeping agents. |
| 10 | **Optimizer** | Clean dead code, summarize STATE, save tokens. |

---

## Why Use This? (Advantages / Kelebihan)

- **$0 Budget** — Designed from day 1 to survive on free tiers. No credit card needed.
- **No Context Loss** — Hibernation + STATE file means you never start from zero after token reset.
- **Fast** — 10 agents work in parallel (with different providers) instead of 1 AI doing everything sequentially.
- **Small Context** — Each agent reads only its own STATE + touched files. No 100MB context.
- **Deadline = Ships** — Forces MVP first. No endless polishing.
- **Beginner Friendly** — Just Markdown + bash. No Docker, no DB, no complex setup. Copy, init, run.
- **Universal** — Works on Opencode, Claude Code, Cursor, Windsurf, Gemini CLI, Codex, OpenClaw, or any AI that can read Markdown.
- **Auditable** — Every decision is in files. You can see what each agent did, when, and why.

### vs Single AI

| Single AI | mokers-skills |
|---|---|
| 1 AI does everything | 10 agents, 1 job each |
| Context blows up to 100MB+ | Each agent: small STATE only |
| Token dies → start from zero | Token 10% → hibernate → wake with STATE |
| 1 key → all sleep at once | Multi-provider → factory stays alive |
| No deadline → never ships | Deadline enforced → MVP ships |

### vs Other Swarm / Factory Projects

Other projects have pieces of this (swarm, hibernation, factory). mokers-skills combines ALL of them in one skill package built for free-tier survival: deadline + hibernation + 10 agents + provider rotation + file Kanban + ready-to-paste prompts for every major AI tool.

---

## Quick Start

```bash
# 1. Clone / download
git clone https://github.com/YOUR_USERNAME/mokers-skills.git
cd mokers-skills

# 2. Init factory
bash scripts/init-factory.sh

# 3. Set deadline + goal
# Edit factory/ROADMAP.md - set Project Name, Deadline, Goal

# 4. Check factory
bash scripts/factory-runner.sh

# 5. Tell your AI:
# "Read SKILL.md and run mokers-skills. Pick TCK-001."
```

---

## How to Use on Different AI Platforms

Full step-by-step: see [`docs/USAGE.md`](docs/USAGE.md)

### Opencode (Recommended)

```bash
# Copy skill to Opencode skills dir, or keep in project
cp -r mokers-skills ~/.config/opencode/skills/mokers-skills/
# Copy opencode.json example to your project, or merge
cp opencode.json ./opencode.json
```

Then in Opencode:
```
Read SKILL.md, init factory, pick TCK-001 and work as backend agent.
Follow hibernation protocol: if token ~10%, write factory/state/backend-state.md and sleep.
```

Opencode is best because you can switch agents with 1 command: `architect`, `backend`, `frontend`, etc. See `opencode.json` for full mapping.

### Claude Code / Claude CLI

```bash
claude "Read SKILL.md in mokers-skills. You are Agent 01-architect. Break ROADMAP into BACKLOG tickets."
claude "Read SKILL.md. You are Agent 02-backend. Pick TCK-002 from factory/BACKLOG.md and implement it."
```

Tip: 1 session = 1 agent. Don't mix agents in one session.

### Cursor

- Copy `mokers-skills/` into project
- In Composer / Agent mode, paste: `Read SKILL.md. You are 03-frontend. Pick TCK-003 from factory/BACKLOG.md. Follow hibernation protocol.`

### Windsurf

- Copy folder into project
- Cascade Agent: `Read SKILL.md. You are 05-database. Pick TCK-001. Work, then write factory/state/database-state.md.`

### Gemini CLI

```bash
gemini "Read SKILL.md. You are Agent 06-qa. Test DONE tickets and log bugs to factory/BUGS.md"
```

Gemini Flash is great for Architect / QA / Security (fast + generous free tier).

### OpenAI Codex

```bash
codex "Read SKILL.md. You are Agent 07-fixer. Fix BUG-001 from factory/BUGS.md. Do not add new features."
```

### OpenClaw / Hermess / Other Skill Tools

Copy `mokers-skills/` to your skills dir (e.g. `~/.openclaw/skills/`), then same prompt: `Read SKILL.md. You are <agent>. Pick <ticket>.`

### Any AI Chat (ChatGPT / Gemini / Meta AI / Grok)

Even without a coding tool:
1. Paste `SKILL.md`
2. Paste your `factory/ROADMAP.md`
3. Ask: `Break this into BACKLOG tickets like mokers-skills does.`
4. Copy result back to `factory/BACKLOG.md`

You get 10-agent planning + hibernation, even without auto-run.

---

## Factory Workflow (How It Runs)

```
ROADMAP.md (Deadline + Goal)
    ↓ Architect breaks into tickets
BACKLOG.md (TCK-001, TCK-002...)
    ↓ Agent picks 1 ticket
IN_PROGRESS.md
    ↓ Agent works
DONE.md  OR  BUGS.md (QA finds bug → Fixer fixes)
    ↓ Token ~10%?
STATE.md (factory/state/<agent>-state.md) → HIBERNATE → Wait quota reset → WAKE with STATE only → Continue
```

**Rules:**
- 1 ticket = 1 agent at a time
- 1 agent = 1 STATE file: `factory/state/<agent>-state.md`
- Never paste full chat history on wakeup. STATE only.

## Multi-Provider Rotation ($0)

Full table: [`docs/PROVIDERS.md`](docs/PROVIDERS.md)

| Agents | Provider (Free) |
|---|---|
| Architect / QA / Security | Gemini Flash |
| Backend / Database / Fixer / DevOps | Groq |
| Frontend / UI / Optimizer | Cerebras / MiMo |

Never use 1 key for all 10 agents. When one sleeps, others keep working.

## Repository Structure

```text
mokers-skills/
├── README.md
├── LICENSE (MIT - Bramantara)
├── skill.json
├── SKILL.md
├── opencode.json
├── agents/
│   ├── 01-architect.md
│   ├── 02-backend.md
│   ├── 03-frontend.md
│   ├── 04-ui-design.md
│   ├── 05-database.md
│   ├── 06-qa.md
│   ├── 07-fixer.md
│   ├── 08-security.md
│   ├── 09-devops.md
│   └── 10-optimizer.md
├── templates/
│   ├── ROADMAP.md
│   ├── BACKLOG.md
│   ├── IN_PROGRESS.md
│   ├── DONE.md
│   ├── BUGS.md
│   └── STATE.md
├── scripts/
│   ├── init-factory.sh
│   └── factory-runner.sh
└── docs/
    ├── USAGE.md
    └── PROVIDERS.md
```

## Demo (What It Looks Like)

> Agent works → Token 10% → Writes STATE → Sleeps 😴 → Quota resets (1h) → Wakes → Reads STATE only → Continues 💪 → Ticket DONE ✅

Add your own demo GIF / video here after first run. It helps stars a lot.

## License + Audit

**MIT License - Created by Bramantara**

See [`LICENSE`](LICENSE) for full text.

**Audit Notice:** Any audit (security audit, code audit, compliance audit, formal review) requires prior written approval from Bramantara.

Contact for audit approval: **komangbramantara@proton.me**

Include: who you are, purpose, scope, timeline, what you will publish. For normal use, bug reports, and PRs, no approval needed — this applies only to audits.

---

Built for indie hackers who want to ship fast with $0. If this helped you, give it a ⭐ and share your factory run.
