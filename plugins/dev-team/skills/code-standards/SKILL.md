---
name: code-standards
description: Structure, naming, typing, error-handling and test rules plus a done checklist. Use when writing or reviewing code.
---

# Code standards

Correct code that fits the repo beats clever code. The repo's `CLAUDE.md` conventions win over this file.

## 1. Find the pattern before writing

1. Find the closest existing file of the same kind (route, service, screen, hook, test) and copy its structure: folder, file name, exports, error handling, test layout.
2. Search for an existing helper, type, component or constant before adding one. Reuse it.
3. Only if nothing similar exists, use the default layers below and say in your summary that you set a new pattern.

## 2. Default layers: one job per file

Call only downward.

| Backend | Does | Never |
|---|---|---|
| Route / controller | Parse input, check auth, call a service, shape the response | Business rules, raw queries |
| Service | Business rules, transactions, calls to other services | Know about HTTP request/response objects |
| Data access / repository | Queries and persistence | Business rules |

| Frontend | Does | Never |
|---|---|---|
| Screen / page | Lay out components, wire data to them | Fetch calls inline, business rules |
| Component | Render from props, raise events | Know where data comes from |
| Hook / store | Fetch, cache and hold state | Render |
| API client | One function per endpoint, typed request/response | UI concerns |

Shared types for an API shape live in one place and both sides import them.

## 3. Writing the code

- **Small units.** A function does one thing; split when it passes ~40 lines or needs "and" to describe it. A file holds one main thing.
- **Names say intent.** `cancelBooking`, not `handleData`. Booleans read as questions: `isActive`, `hasAccess`. Use the domain words the repo already uses.
- **Types at the edges.** Type every exported function, prop, request and response. No `any`; use `unknown` and narrow. Validate env vars and third-party responses too, not just request input.
- **Errors.** Throw or return the repo's error type with a clear message; never swallow an error with an empty `catch`. Map errors to status codes in one place, not in every route.
- **No magic values.** Repeated numbers and strings become named constants; environment-specific values come from config.
- **Early returns** over nested `if`s. Keep calculations free of I/O so they are easy to test.

## 4. Tests

- Every behaviour you add or change gets a test next to where similar tests live.
- A bug fix starts with a test that fails without the fix.

## 5. Done checklist

Run the repo's commands (from `CLAUDE.md`, `package.json` or `Makefile`) and confirm:

- [ ] Lint passes on changed files
- [ ] Typecheck passes
- [ ] Tests for the changed code pass

If a command fails and you cannot fix it, report it as a blocker. Never say "done" with a failing check.
