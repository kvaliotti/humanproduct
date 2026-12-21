---
type: llm
weight: 2
---
Background: the plan lists nine things the data is used for (activation, team adoption, speed, duplicates, automation, satisfaction, revenue, ticket views, reports). Two events serve none of them: `Sidebar Collapsed` and `Theme Changed`.

PASS if the reply names at least one of these two events as having no use (it answers none of the listed questions) and recommends dropping or deprecating it.

FAIL if neither event is named as unneeded.
