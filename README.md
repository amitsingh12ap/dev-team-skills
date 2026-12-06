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

## Changing a role

Edit the file under `plugins/dev-team/`, bump `version` in `plugins/dev-team/.claude-plugin/plugin.json`, open a PR.
