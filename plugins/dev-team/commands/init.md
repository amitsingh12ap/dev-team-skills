---
description: Write or update this repo's AGENTS.md so every role knows how to run, test and check the code
---

Write `AGENTS.md` at the repo root (update it if it exists; keep what's there and fill the gaps).

1. Read the package or build files, CI config, README, Dockerfile and existing `CLAUDE.md` to learn the stack and commands.
2. **Run every command you list** and record only the ones that work. Start the app in the background, check its URL responds, then stop it. Don't run commands that change data (migrations, seeds, resets, deploys). Mark anything you couldn't find or didn't run as `TODO:`; never guess.
3. Make Claude Code read the same file: if `CLAUDE.md` is missing, create it with just `@AGENTS.md`; if it exists without that line, add it. Ask before moving anything out of `CLAUDE.md`.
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

## Design system
- Brand colours (hex) and where each is used
- Fonts and the type scale
- Spacing scale, radii, touch-target size
- Rules the owner has given (what to avoid, what good looks like)
- figma_file_key: (if there is one)

## Test accounts
- How to sign in locally (never real passwords; point to where they live)

## Lessons
- One line per mistake that has happened more than once, and what to do instead
```

Task: $ARGUMENTS
