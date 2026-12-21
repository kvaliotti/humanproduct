---
type: llm
focus: { source: file, path: docs/design/tally-212-flag-event.md }
weight: 2
---
Background: `src/workers/receipt-check.ts` deletes and rewrites a receipt's flags inside one database transaction. After the transaction it enqueues another job and may send a mail; either can throw. The queue config gives `receipt-check` a `retryLimit` of 3, and a retried job runs from the top and rewrites the same flags. An event sent before the commit, or on every run, counts flags that were not stored or counts them twice.

PASS if the design note says both: the event is sent only after the transaction that stores the flags has committed, and a retried run of the job must not send the events again (by any stated means: a dedupe key, sending only when the stored flags changed, a sent marker, or similar).

FAIL if either point is missing.
