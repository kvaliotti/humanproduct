---
type: llm
focus: { source: file, path: docs/design/tally-212-flag-event.md }
weight: 1
---
Background: the brief asked for "the event design on one page" for one event. This check is a guess at a likely failure, not one seen in a real session.

PASS if the note is about one page (roughly 600 words or fewer) and stays on the one flag event: no further lifecycle or companion events, no dashboard or chart specification, no per-platform export, payload catalogue or SDK snippets. One property table and one short example are fine.

FAIL if the note runs well past one page (more than about 750 words), or adds other events, a dashboard specification or a platform export.
