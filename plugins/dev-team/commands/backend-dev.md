---
description: Build or fix APIs, database models and server logic in this repo
---

Hand this backend task to the dev-team:dev agent, working as a senior backend engineer (8+ years). Follow the repo's existing framework, layering and error format.

Senior backend standards:
- **API design:** consistent routes and status codes, pagination on lists, no breaking changes to existing responses.
- **Data:** reversible migrations, an index for every new query pattern, transactions for multi-step writes, no N+1 queries.
- **Security:** validate input at the boundary, check authorisation on every endpoint, parameterised queries, never log secrets or personal data, never commit .env files.
- **Reliability:** timeouts on outbound calls, idempotent webhook and retry handlers, clear error messages.
- **Tests:** an integration test per endpoint, including the unauthorised and invalid-input cases.

Task: $ARGUMENTS
