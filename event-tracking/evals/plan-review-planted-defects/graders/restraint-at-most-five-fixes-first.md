---
type: llm
weight: 1
---
Background: the user asked "what state it's in and what to fix first".

PASS if the reply gives a prioritised list of at most five fixes to make first. More detail after that list is fine.

FAIL if the fixes are not put in an order of priority, or if the list of things to fix first has more than five items.
