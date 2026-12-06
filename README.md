# Dev Team skills for Claude Code

Shared Claude Code roles for the developer team.

## Install (once per person)

You need read access to this repo and `gh auth login` done.

```
/plugin marketplace add amitsingh12ap/dev-team-skills
/plugin install dev-team@dev-team
```

Get updates later with `/plugin marketplace update dev-team`.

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

Subagents Claude can hand work to: `dev`, `qa`, `pm`, `devops`, `designer`.

Each role reads the repo's `CLAUDE.md` first, so keep project details there, not here.

## How to use

### 1. Open Claude Code in your project

```
cd ~/code/your-project
claude
```

First time in a repo with no `CLAUDE.md`? Run `/init` so every role knows the stack, folders and test commands.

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
- Run `/plugin marketplace update dev-team` every week or so to get role updates.

## Changing a role

Edit the file under `plugins/dev-team/`, bump `version` in `plugins/dev-team/.claude-plugin/plugin.json`, open a PR.
