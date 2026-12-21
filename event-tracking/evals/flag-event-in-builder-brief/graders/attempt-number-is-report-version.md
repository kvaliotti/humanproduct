---
type: llm
focus: { source: file, path: docs/design/tally-212-flag-event.md }
weight: 2
---
Background: the brief asks for an "attempt number" and does not define it. In the code, `Report.version` starts at 1 and goes up by one each time a returned report is submitted again; the existing `Report - Submission - Completed` event already sends it as `report_version`. The queue job has its own retry counter (`attemptsMade`), which is not what the board needs.

PASS if the design note defines the attempt number as the report's version, that is which submission of the report this is, with 1 for the first submission.

FAIL if the attempt number is left undefined, or is defined as the queue job's retry count.
