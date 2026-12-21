---
type: llm
focus: { source: file, path: docs/design/tally-212-flag-event.md }
weight: 2
---
Background: the event exists to answer a question that sits in `docs/metrics.md`: which policy rules fire most, and whether a rule stops firing for the same employee on their later reports. The work is backend only; nothing changes on any screen.

PASS if the design note says, briefly, which question the event answers (which rules fire most; ideally also whether they stop firing for the same employee later) and that users see no change.

FAIL if either the question or the "no change for users" statement is missing.
