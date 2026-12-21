---
type: llm
weight: 2
---
Background: the plan randomises per user at login. A trial account has 4 users on average, and paying is decided per account.

PASS if the reply says to randomise by account and not by user, because teammates in one account would otherwise see different versions, or because the outcome (paying) is per account.

FAIL if the reply keeps per-user randomisation or does not mention the unit of randomisation.
