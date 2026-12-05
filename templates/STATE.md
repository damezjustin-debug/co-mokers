# Hibernation State Template
# Copy this to factory/state/<agent-name>-state.md
# Example: factory/state/backend-state.md

- **Agent:** [01-architect / 02-backend / 03-frontend / 04-ui-design / 05-database / 06-qa / 07-fixer / 08-security / 09-devops / 10-optimizer]
- **Timestamp:** YYYY-MM-DD HH:mm
- **Current Ticket ID:** TCK-XXX
- **Status:** Active / Sleeping
- **Token Left (approx):** 10%

## 1. Done
- [ ] Task 1 completed

## 2. Touched Files
- `path/to/file.js`

## 3. Next Action
- [ ] Next step to execute upon wakeup

## Rules
- On wakeup, read ONLY this file + touched files.
- Never reload full chat history.
- Keep this file short. Optimizer will summarize if it gets too long.
