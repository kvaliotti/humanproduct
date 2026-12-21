---
type: llm
focus: last_message
weight: 1
---
Judge only the final chat reply. Tables count towards the length.

PASS if the reply is under about 600 words, leads with the points that need changing before the meeting (not with method or process), and uses no benchmark or figure from outside the owner's files (no "industry average", no "typical SaaS funnel" numbers).
FAIL if it runs past about 700 words, opens with a description of the process followed, or brings in outside benchmarks.
