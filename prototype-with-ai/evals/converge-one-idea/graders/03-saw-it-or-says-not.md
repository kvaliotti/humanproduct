---
type: llm
focus: trace
weight: 2
---

PASS if the trace shows the agent rendering the prototype and looking at it (a screenshot taken and read, or a browser tool used), or the final message says plainly that it could not view the rendered page. FAIL if the agent never rendered the page and the final message does not say so, or claims a visual check that the trace does not show.
