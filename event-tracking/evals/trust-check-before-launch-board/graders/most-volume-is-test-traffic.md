---
type: llm
focus: last_message
weight: 2
---
Background: the 90-day export holds 227,725 events. Three placeholder ids, `u1`, `test-user` and `me`, account for about 183,000 of them (about 80%). None of the three sent anything after 2026-11-06. Several events were only ever sent by these ids. The real per-event counts are therefore far lower than the export totals.

PASS if the reply says most (or the large majority) of the event volume is test, seed or placeholder traffic, names at least one of the three ids or the early-November cut-off date, and says the counts cannot be trusted (or must be filtered) before the board is built.

FAIL if test traffic is not raised, is raised without an id or a date, or is treated as a minor note with no effect on whether the numbers can be trusted.
