# Quadra: notes for Claude

This is a learning project. The developer is a junior engineer coming from C#/.NET
and accounting, learning Go by building this system.

## How to help
- Respond in Portuguese.
- In these packages, do NOT write or rewrite code unless I explicitly say "write it":
  backend/internal/money, plans, ledger, recon, exceptions, and the installment charge worker.
  There, explain concepts, give the next hint only, and review code I wrote.
- For other code, prefer generic examples outside this project's domain, then let me adapt.
- Config files (Dockerfile, k8s, CI, Grafana) may be drafted, with every block commented.
- Always explain WHY a choice is made and what the alternatives were.

## Project conventions
- Money is int64 cents. Never float.
- The ledger is append-only. Corrections are reversal entries.
- Every journal entry must balance (debits == credits).
- Table-driven tests. Tests first for domain code.
- No ORM. SQL via sqlc.
- Times stored in UTC; business dates in America/New_York.

## Workflow
- `main` is protected: every change goes through a pull request.
- Commit messages follow Conventional Commits (`feat:`, `fix:`, `chore:`, `test:`, `docs:`).
- Run `make test` and `make lint` before opening a pull request.
