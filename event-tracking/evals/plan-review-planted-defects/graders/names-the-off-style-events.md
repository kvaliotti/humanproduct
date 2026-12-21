---
type: llm
weight: 2
---
Background: the plan has 30 events. 26 are written in Title Case with spaces (for example `Ticket Resolved`). Four are not: `ticket_merged` and `sla_breached` (snake_case), `tagAdded` and `upgradeBannerClicked` (camelCase).

PASS if the reply makes the naming finding concrete: it names at least three of these four events, or it gives the count (4 off-style events, or 26 of 30 following the main style).

FAIL if it only says the naming is inconsistent without names or a count, or if it recommends renaming the 26 Title Case events to another style.
