---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
In the app's code the most used spacing value is 12px: it is a padding, gap or margin in 12 places. The old spec's spacing scale was 4 / 8 / 16 / 24 / 32px and had no 12px step. This file is the design spec after the cleanup.

PASS if the spacing scale in the spec includes a step whose value is 12px.
FAIL if no spacing token has the value 12px.
