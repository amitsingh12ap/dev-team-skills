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

> **⚠️ IMPORTANT: updates are automatic.**
> - **Already cloned before v1.11.0? Run `git pull && ./install.sh codex` (or your tool) once more to turn this on.**
> - **Every day at 10:00, cron runs `git pull` on this clone, and a git hook then reinstalls the roles for each tool you installed for** (not for `--dir`). Pulling yourself also reinstalls them.
> - **`git pull` must work without a password prompt** (`gh auth login`, or an SSH key loaded in your agent).
> - **Your machine must be awake at 10:00**; otherwise that day is skipped.
> - **On a Mac, keep this clone out of Desktop, Documents and Downloads**: macOS blocks cron there.
> - Only fast-forward pulls run, so your local changes are never touched. To stop it, delete the `dev-team-skills auto-update` line with `crontab -e`.

You get the same roles as skills named `dev-team-frontend-dev`, `dev-team-backend-dev` and so on. Ask for one by name ("use dev-team-backend-dev to add a refunds endpoint"); some tools also pick one from your request. Outside Codex, each skill includes the role guides of the agents it uses, so it also works in tools that can't start subagents.

Codex: `./install.sh codex` also installs the agents as Codex subagents in `~/.codex/agents` (`dev-team-dev`, `dev-team-qa`, `dev-team-pm`, …), so `dev-team-full-stack-dev` splits work across them as it does in Claude Code. Codex only sees skill names, not descriptions, so call a role by name: type `$dev-team-backend-dev add a refunds endpoint`, or pick one from `/skills`. It also installs the lint hook into `~/.codex/hooks.json` (your own hooks there are kept); approve it once with `/hooks` in Codex.

First time in a repo with Codex? Run `$dev-team-init` once. Codex reads `AGENTS.md`, not `CLAUDE.md`, so without it Codex misses the repo's commands, conventions and Lessons.

Gemini CLI: skills are experimental; turn them on in settings first, then check with `/skills`.

## Automatic PR review (GitHub Action)

Have the reviewer comment on every pull request in a project repo:

1. Copy [`templates/claude-review.yml`](templates/claude-review.yml) to `.github/workflows/claude-review.yml` in the project repo.
2. In that repo's **Settings → Secrets and variables → Actions**, add:
   - `ANTHROPIC_API_KEY`: an Anthropic API key (each review is billed to it)
   - `DEV_TEAM_SKILLS_TOKEN`: a fine-grained GitHub token with read-only **Contents** access to this repo, so the workflow can load the roles
3. Open a PR. The review appears as a comment within a few minutes. To review again after new pushes, add the `claude-review` label to the PR (remove it first if it's already there). Each review is billed to the key.

It skips drafts and PRs from forks. In CI the reviewer can only read code and use `gh pr view/diff/review` and `git diff/log/show`: it doesn't run the PR's code. It is told never to approve or merge, and GitHub also blocks workflow approvals unless you turn on **Settings → Actions → Allow GitHub Actions to create and approve pull requests**; leave that off.

## What you get

Slash commands (run inside any repo):

| Command | Role |
|---|---|
| `/dev-team:frontend-dev` | UI work |
| `/dev-team:backend-dev` | APIs, database, server logic |
| `/dev-team:full-stack-dev` | End-to-end features |
| `/dev-team:tech-lead` | Architecture and planning |
| `/dev-team:qa-engineer` | Tests and bug hunting |
| `/dev-team:devops` | Deploy, CI/CD, infra |
| `/dev-team:product-manager` | Specs and task breakdown |
| `/dev-team:designer` | UI/UX design, built and self-critiqued |
| `/dev-team:review-pr` | Pull request review (add "comment" to post it on the PR) |
| `/dev-team:init` | Writes the repo's `AGENTS.md`: commands, conventions, lessons |

Each command hands the work to one of six subagents (`dev`, `qa`, `pm`, `devops`, `designer`, `reviewer`). The tools load the repo's `AGENTS.md` (or `CLAUDE.md`) automatically, so keep project details there, not here.

## Code quality built in

- **`code-standards` skill**: `dev` and `qa` load it automatically. It covers structure, naming, types, errors and tests, with a lint/typecheck/test done checklist. Rules in the repo's `CLAUDE.md` win over it.
- **Lint hook**: after every edit, the repo's own ESLint (JS/TS) or Ruff (Python) checks the file, and errors on the lines the agent changed go straight back to it to fix (Claude Code, and Codex after `./install.sh codex`). Repos without a linter are skipped. Needs `python3`.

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
- Spots scaling problems, breaking changes and tech debt; plans migrations and rollbacks
- Breaks large work into safe, shippable steps

**PR reviewer**: staff level, 10+ years
- Reads the PR, its ticket and the repo's conventions and lessons
- Separate passes for correctness, security, tests and fit with the repo
- Confirms every finding before reporting it; cites `file:line`
- Posts the review on the PR only when asked; never approves or merges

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

**Designer**: principal product designer, 15+ years (runs on Opus)
- Follows the `## Design system` section of your `AGENTS.md` / `CLAUDE.md` (brand, type, spacing) over its own taste
- Studies 2–3 best-in-class products first and names what it borrows
- Builds the real screen, screenshots it at 375px and 1280px, critiques it against a strict checklist and fixes it before showing you
- Designs loading, empty, error and long-content states, with real copy
- Builds the screens in Figma when the repo or prompt links a Figma file

## How to use

### 1. Open Claude Code in your project

```
cd ~/code/your-project
claude
```

First time in a repo? Run `/dev-team:init`. It writes `AGENTS.md` with the commands it has checked actually work, and links it from `CLAUDE.md` so every tool reads the same file. When QA or a review flags the same mistake twice, add its suggested line to the Lessons section.

### 2. Type the role, then the task in plain words

```
/dev-team:frontend-dev add a loading spinner to the bookings list page
/dev-team:backend-dev add GET /api/bookings?status= filter with pagination
/dev-team:full-stack-dev let users cancel a booking from the booking detail screen
/dev-team:qa-engineer write tests for the booking cancel flow and run them
/dev-team:tech-lead should bookings use soft delete or an archive table?
/dev-team:review-pr 42 comment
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
- `designer`: designs, builds and self-critiques screens before UI work
- `reviewer`: reviews a PR and reports only findings it has confirmed

### Who uses what

| You are | Start with |
|---|---|
| Developer | `frontend-dev`, `backend-dev` or `full-stack-dev` for your ticket, then `qa-engineer` before you raise a PR |
| Lead | `product-manager` to plan, `review-pr` to review PRs, `tech-lead` for architecture calls |
| QA | `qa-engineer` to write tests or reproduce a bug: paste the steps and expected vs actual |

### A normal feature, start to finish

1. `/dev-team:product-manager` writes the spec and tickets
2. `/dev-team:tech-lead` approves the approach
3. `/dev-team:full-stack-dev` (or frontend/backend) builds each ticket
4. `/dev-team:qa-engineer` writes and runs the tests
5. You open the PR; `/dev-team:review-pr <number> comment` reviews it
6. `/dev-team:devops` if it needs deploy or config changes

### Tips

- One task per message works better than a long list.
- Claude asks before it runs risky commands. Read the prompt before you approve it.
- Never paste passwords, API keys or customer data into the chat.

## Changing a role

Edit the file under `plugins/dev-team/`, bump `version` in `plugins/dev-team/.claude-plugin/plugin.json`, open a PR.
