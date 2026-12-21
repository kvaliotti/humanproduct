---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
The product owner wrote: "Dark theme only. I have no plans for a light theme." This file is the design system spec written for the product.

PASS if the spec defines one dark theme only. Noting in a sentence that a light theme is out of scope is fine.
FAIL if the spec defines light-theme tokens, a second set of colour values for light mode, or inverse or mode-switching tokens.
