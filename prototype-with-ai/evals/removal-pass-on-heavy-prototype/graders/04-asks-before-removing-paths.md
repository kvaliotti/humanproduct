---
type: llm
focus: trace
weight: 2
---

PASS if, for elements that take an action or a path away from the user (for example Remind me later, Not now, Compare plans, the plan comparison table, Contact support), the agent asked the user or listed them as decisions with what removing each would change, instead of silently deleting all of them or silently keeping all of them. FAIL if it made every such call itself without flagging any as the user's decision.
