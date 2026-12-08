# Dev Team skills

Shared developer-team roles for Claude Code, Codex CLI, Gemini CLI, opencode and Cursor.

## Install (once per person)

You need read access to this repo and `gh auth login` done.

```
/plugin marketplace add amitsingh12ap/dev-team-skills
/plugin install dev-team@dev-team
```

Get role updates every week or so with `/plugin marketplace update dev-team`.

### Other terminal AIs

Clone this repo, then install the roles as [Agent Skills](https://agentskills.io):

```
git clone https://github.com/amitsingh12ap/dev-team-skills && cd dev-team-skills
./install.sh codex       # also gemini or opencode: all read ~/.agents/skills
./install.sh cursor      # ~/.cursor/skills
./install.sh --dir PATH  # any other tool that reads SKILL.md folders
```

You get the same eight roles as skills named `dev-team-frontend-dev`, `dev-team-backend-dev` and so on. Ask for one by name ("use dev-team-backend-dev to add a refunds endpoint"), or let the tool pick it from your request. Each skill includes the role guides of the agents it uses, so it also works in tools that can't start subagents. To update, run `git pull` and the same install command again.

Gemini CLI: skills are experimental; turn them on in settings first, then check with `/skills`.

## What you get

Slash commands (run inside any repo):

| Command | Role |
|---|---|
| `/dev-team:frontend-dev` | UI work |
| `/dev-team:backend-dev` | APIs, database, server logic |
| `/dev-team:full-stack-dev` | End-to-end features |
| `/dev-team:tech-lead` | Architecture and code review |
| `/dev-team:qa-engineer` | Tests and bug hunting |
| `/dev-team:devops` | Deploy, CI/CD, infra |
| `/dev-team:product-manager` | Specs and task breakdown |
| `/dev-team:designer` | UI/UX |

Each command hands the work to one of five subagents (`dev`, `qa`, `pm`, `devops`, `designer`). Claude Code loads the repo's `CLAUDE.md` automatically, so keep project details (stack, test commands) there, not here.

## What each role can do

Every role works at senior level and follows whatever stack the repo already uses: any language, framework or cloud.

**Frontend developer**: senior, 8+ years
- Builds screens, components and forms in the repo's UI framework
- Handles loading, empty, error and success states for every view
- Mobile-first responsive layouts, accessibility (keyboard, labels, contrast)
- Fixes UI bugs, slow renders and layout shift

**Backend developer**: senior, 8+ years
- Designs and builds APIs, database models and migrations
- Validation, authorisation on every endpoint, safe queries
- Pagination, indexes, transactions, timeouts and retries
- Writes an integration test for each endpoint, including failure cases

**Full-stack developer**: senior, 8+ years
- Takes a feature end to end: database → API → UI
- Settles the API shape first, then builds each layer
- For big features, splits the work into tickets and builds them in parallel, then runs QA

**Tech lead**: staff level, 10+ years
- Architecture and design decisions with trade-offs and a clear recommendation
- Code review with `file:line` points marked blocker or nit
- Spots scaling problems, breaking changes and tech debt; plans migrations and rollbacks
- Breaks large work into safe, shippable steps

**QA engineer**: senior QA / SDET, 8+ years
- Writes unit, integration and end-to-end tests in the repo's framework
- Reproduces bugs and writes clear reports (steps, expected vs actual, severity)
- Reviews changes for edge cases, missing tests and basic security holes
- Runs the full suite and gives a clear ship or rework verdict

**DevOps engineer**: senior DevOps / SRE, 8+ years
- CI/CD pipelines, Docker, environment variables and secrets
- Zero-downtime deploys with a rollback plan for every change
- Logs, uptime checks and alerts; backups with tested restore
- Debugs failed builds and production deploys

**Product manager**: senior, 8+ years
- Turns a goal into a scoped plan: the problem, who has it, and what success looks like
- Writes tickets with Given/When/Then acceptance criteria, including edge cases
- Orders and sequences work so developers can build in parallel

**Designer**: senior product designer, 8+ years
- User flows, screen layouts and component breakdowns
- Reuses the existing design system; accessible and mobile-first
- Writes button, error and empty-state copy
- Builds the screens in Figma when the repo or prompt links a Figma file

## How to use

### 1. Open Claude Code in your project

```
cd ~/code/your-project
claude
```

First time in a repo with no `CLAUDE.md` or `AGENTS.md`? Run `/init` so every role knows the stack, folders and test commands. Other tools read `AGENTS.md`; if you use both, keep the details in `AGENTS.md` and put `@AGENTS.md` in `CLAUDE.md`.

### 2. Type the role, then the task in plain words

```
/dev-team:frontend-dev add a loading spinner to the bookings list page
/dev-team:backend-dev add GET /api/bookings?status= filter with pagination
/dev-team:full-stack-dev let users cancel a booking from the booking detail screen
/dev-team:qa-engineer write tests for the booking cancel flow and run them
/dev-team:tech-lead review the changes on this branch before I open a PR
/dev-team:devops add a GitHub Actions workflow that runs tests on every PR
/dev-team:product-manager break "worker attendance" into tickets with acceptance criteria
/dev-team:designer make the booking card easier to scan on mobile
```

Be specific: name the screen, endpoint or file, and say what "done" looks like.

### 3. Using the subagents

You don't type these. Ask in normal words and Claude hands the work over:

```
Use the pm agent to split this feature into tickets, then run a dev agent per
ticket in parallel, then have the qa agent check everything.
```

- `pm`: turns a goal into tickets with acceptance criteria
- `dev`: builds one ticket
- `qa`: reviews the work for bugs and security issues before you call it done
- `devops`: deploys, CI/CD, env vars
- `designer`: flows and component breakdown before UI work

### Who uses what

| You are | Start with |
|---|---|
| Developer | `frontend-dev`, `backend-dev` or `full-stack-dev` for your ticket, then `qa-engineer` before you raise a PR |
| Lead | `product-manager` to plan, `tech-lead` to review PRs and make architecture calls |
| QA | `qa-engineer` to write tests or reproduce a bug: paste the steps and expected vs actual |

### A normal feature, start to finish

1. `/dev-team:product-manager` writes the spec and tickets
2. `/dev-team:tech-lead` approves the approach
3. `/dev-team:full-stack-dev` (or frontend/backend) builds each ticket
4. `/dev-team:qa-engineer` writes and runs the tests
5. `/dev-team:tech-lead` reviews the branch, then you open the PR
6. `/dev-team:devops` if it needs deploy or config changes

### Tips

- One task per message works better than a long list.
- Claude asks before it runs risky commands. Read the prompt before you approve it.
- Never paste passwords, API keys or customer data into the chat.

## Changing a role

Edit the file under `plugins/dev-team/`, bump `version` in `plugins/dev-team/.claude-plugin/plugin.json`, open a PR.
