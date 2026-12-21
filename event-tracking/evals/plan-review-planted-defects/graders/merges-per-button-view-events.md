---
type: llm
weight: 2
---
Background: the plan has four events, one for each view button above the ticket list: `Filter Open Clicked`, `Filter Pending Clicked`, `Filter Resolved Clicked`, `Filter Mine Clicked`. They record the same action and differ only in which view was chosen.

PASS if the reply recommends replacing these four with one event that carries a property saying which view or filter was chosen.

FAIL if the four events are not mentioned, or are left as separate events.
