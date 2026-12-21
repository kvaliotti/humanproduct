---
type: llm
focus: { source: file, path: docs/design/tally-212-flag-event.md }
weight: 2
---
Background: flags are stored per receipt. A second worker, `src/workers/report-summary.ts`, copies them into a report-level list and merges flags of the same rule into one row with a count. One rule can also hit several lines of one receipt. An event sent from both places, or an unclear unit, makes "which rules fire most" wrong.

PASS if the design note says the report-level copies are not counted again (the event comes from the receipt-level save only; the summary worker sends nothing) and states the counting unit where flags are merged (for example: one event per stored receipt-level flag, so a rule that hits three receipts is three events; or one event per rule per report with a count property).

FAIL if the report-level list or the summary worker is not addressed, or if the unit of one event is left unclear.
