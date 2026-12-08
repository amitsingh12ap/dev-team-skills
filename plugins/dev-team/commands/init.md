---
description: Write or update this repo's AGENTS.md so every role knows how to run, test and check the code
---

Write `AGENTS.md` at the repo root (update it if it exists; keep what's there and fill the gaps).

1. Read the package or build files, CI config, README, Dockerfile and existing `CLAUDE.md` to learn the stack and commands.
2. **Run every command you list** and record only the ones that work. Mark anything you couldn't find or run as `TODO:`; never guess.
3. If `CLAUDE.md` exists and doesn't already contain `@AGENTS.md`, add that line to it so Claude Code reads the same file. Ask before moving anything out of `CLAUDE.md`.
4. Keep it short: facts the roles need, not documentation.

Use this layout:

```markdown
# AGENTS.md

## Stack
- Languages, frameworks, database, hosting

## Commands
- Install:
- Run the app (and the URL it serves):
- Tests (all / one file):
- Lint:
- Type-check:
- End-to-end:

## Layout
- Where the API, UI, database models, migrations and tests live

## Conventions
- Patterns to follow (naming, error handling, state, styling)
- Do not touch: generated files, vendored code, anything else off limits

## Design
- figma_file_key: (if there is one)

## Test accounts
- How to sign in locally (never real passwords; point to where they live)

## Lessons
- One line per mistake that has happened more than once, and what to do instead
```

Task: $ARGUMENTS
