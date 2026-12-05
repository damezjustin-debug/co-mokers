# Multi-Provider Rotation ($0 Budget)

## Why Rotate?

If all 10 agents use 1 key, they all hit quota at the same time. Factory dies.
If you split providers, when one sleeps, others keep working. Factory stays 24/7.

## Recommended Rotation (Free Tiers)

| Agents | Provider (Free) | Why |
|---|---|---|
| 01 Architect / PM | Gemini Flash | Fast, good planning, generous free tier |
| 02 Backend | Groq (Llama 3.3 70B) | Very fast, great for code |
| 03 Frontend | Cerebras (Llama 3.3 70B) | Fast inference, free tier |
| 04 UI / Design | Cerebras / MiMo | Good for styling, layout |
| 05 Database | Groq | Precise, good for SQL / schema |
| 06 QA | Gemini Flash | Fast testing, cheap tokens |
| 07 Fixer | Groq | Fast targeted fixes |
| 08 Security | Gemini Flash | Good review, long context |
| 09 DevOps | Groq | Always-on, fast health checks |
| 10 Optimizer | Cerebras / MiMo | Summarization, cleanup |

## How to Get Free Keys

- **Groq:** groq.com - free tier, very fast, no credit card for basic
- **Cerebras:** cerebras.ai - free tier, fast inference
- **Gemini:** aistudio.google.com - free API key, Gemini Flash
- **MiMo:** mimo.ai / via OpenRouter free - used for building apps, proven 1M tokens in real use
- **OpenRouter:** openrouter.ai - aggregates free models, good backup
- **Ollama:** Local, $0 forever, no quota. Good for Optimizer / QA if you have GPU/CPU.

## Rules

1. Never share 1 key across all agents. At least 3 different providers.
2. Keep keys in `.env`, never commit to GitHub. See `.gitignore`.
3. If a provider hits quota, that agent hibernates. Others continue.
4. DevOps monitors who is sleeping and wakes them after reset.

## Example .env (DO NOT COMMIT)

```
GROQ_API_KEY=...
CEREBRAS_API_KEY=...
GEMINI_API_KEY=...
MIMO_API_KEY=...
OPENROUTER_API_KEY=...
```

## Token Saving Tips

- Architect writes short tickets, not essays
- Each agent reads ONLY its STATE + touched files on wakeup
- Optimizer summarizes STATE files every day
- Don't paste full chat history into new session - ever
