# 🏭 CO-MOKERS: 24/7 Autonomous AI Factory ($0 Budget Architecture)

> **Build apps 24/7 with 10 specialized AI agents, deadline-driven execution, and an intelligent Hibernation Protocol — running entirely on free tiers ($0 budget).**

---

## 🌟 What is CO-MOKERS?

**CO-MOKERS** is an open-source multi-agent framework and skill package designed for indie hackers, developers, and creators who want to run autonomous AI teams around the clock without breaking the bank. 

Instead of relying on a single monolithic AI that gets overwhelmed and burns through millions of tokens, CO-MOKERS splits the workload across **10 specialized AI agents**, powered by a **Hibernation Protocol** and **Multi-Provider Free Tier Rotation**.

---

## 🚀 Core Innovations

### 1. ⏱️ Deadline-Driven Execution
Every project starts with a strict deadline (e.g., 7 days). Without a deadline, AI agents fall into infinite loops of perfectionism. The deadline acts as both the gas and the brake, forcing agents to prioritize MVPs, ship fast, and iterate.

### 2. 🛌 The Hibernation Protocol (`STATE.md`)
When an agent reaches ~10% remaining token quota or hits a major checkpoint:
1. It stops working gracefully.
2. It writes its current progress to `STATE.md` (Done, Touched Files, Next Action).
3. It hibernates/sleeps until token quotas reset (e.g., 1 hour).
4. Upon waking, it **only reads `STATE.md`**, saving massive amounts of token context and avoiding context drift or starting from scratch.

### 3. 👥 10 Specialized AI Roles
Instead of one AI doing everything, work is distributed across 10 modular roles:
1. **Architect / PM**: Manages roadmap, deadlines, and breaks down epics into tickets. No coding.
2. **Backend**: APIs, business logic, authentication, server-side routing.
3. **Frontend**: UI components, pages, client-side state management.
4. **UI / Design**: Color systems, layout, styling (Tailwind/CSS), visual polish.
5. **Database**: Schema design, migrations, query optimization.
6. **QA / Bug Hunter**: Runs tests, finds bugs, logs them in `BUGS.md`. Does not fix bugs.
7. **Fixer**: Fixes bugs reported in `BUGS.md`. Does not add new features.
8. **Security / Reviewer**: Code review, vulnerability audits (SQLi, XSS, auth bypass).
9. **DevOps**: 24/7 factory keeper, builds, deploys previews, health checks.
10. **Optimizer**: Code cleanup, refactoring, summarizes `STATE.md`, token economy.

### 4. 🔄 Multi-Provider Rotation ($0 Budget)
Never use a single API key for all 10 agents, or they will all exhaust quota and sleep simultaneously. CO-MOKERS rotates across free tiers:
- **Architect/PM**: Gemini Flash / Pro
- **Backend/Database**: Groq (Llama 3 / Mixtral)
- **Frontend/UI**: Cerebras / MiMo Free Tier
- **QA/Security**: Backup free models
When one provider sleeps, others keep the factory running 24/7.

---

## 📂 Repository Structure

```text
co-mokers/
├── README.md
├── LICENSE
├── skill.json
├── skills/
│   └── co-mokers/
│       ├── SKILL.md
│       ├── agents/
│       │   01-architect.md
│       │   02-backend.md
│       │   03-frontend.md
│       │   04-ui-design.md
│       │   05-database.md
│       │   06-qa.md
│       │   07-fixer.md
│       │   08-security.md
│       │   09-devops.md
│       │   10-optimizer.md
│       └── templates/
│           ├── ROADMAP.md
│           ├── BACKLOG.md
│           ├── IN_PROGRESS.md
│           ├── DONE.md
│           ├── BUGS.md
│           └── STATE.md
└── scripts/
    └── factory-runner.sh
```

---

## 🛠️ Installation & Compatibility

CO-MOKERS is built as a universal skill package compatible with **OpenCode**, **Claude CLI**, **OpenClaw**, **Hermess**, and any AI coding environment supporting custom skills.

### Installation in OpenCode:
1. Copy or clone `co-mokers` into your skills directory.
2. Initialize your project factory:
   ```bash
   cp -r skills/co-mokers/templates/* ./factory/
   ```
3. Start the factory run!

---

## 📜 License
MIT License. Built with ❤️ for indie hackers.
