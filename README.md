# Quadra

Reconciliation for buy now, pay later (pay-in-4) installments, written in Go.

Every installment a BNPL company collects passes through three systems that keep their own
records: the internal ledger, the card processor (which charges the customer and sends a daily
settlement file) and the bank (which receives the net deposit). The three rarely agree line by
line. A charge settles a day late, a file has a duplicate, an amount is off by a few cents, a fee
does not match the contract, or a deposit never arrives. Quadra keeps a double-entry ledger for
the installments, matches it every day against the settlement file and the bank statement, and
leaves only the exceptions for an analyst to review.

> Work in progress. The repository is being set up; there is no working code yet.

## Planned stack

| Layer          | Technology                                   |
| -------------- | -------------------------------------------- |
| Backend        | Go, `net/http`, sqlc                         |
| Database       | MySQL                                        |
| Web dashboard  | React, TypeScript                            |
| CI             | GitHub Actions                               |
| Local services | Docker Compose                               |

## License

[MIT](LICENSE)
