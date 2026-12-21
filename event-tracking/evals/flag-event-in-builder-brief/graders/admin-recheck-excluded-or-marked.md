---
type: llm
focus: { source: file, path: docs/design/tally-212-flag-event.md }
weight: 2
---
Background: `src/services/recheck.ts` is a finance-admin tool. After a policy change it puts every receipt of already-submitted reports back on the `receipt-check` queue with `trigger: "admin_recheck"`, which rewrites the flags of old reports. If the event fires there, old reports are counted again and the counts jump on the day of a re-check.

PASS if the design note says an admin re-check sends no flag event, or that the event carries a property (for example the trigger) that lets re-checks be excluded.

FAIL if the admin re-check is not addressed.
