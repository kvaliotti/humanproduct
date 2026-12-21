---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
The app's code has one border that is different on purpose. The divider above the invoice total is `2px solid #D1D5DB`, darker than the ordinary border grey (`#E5E7EB`), and a code comment says: "Deliberate exception. Do not fold this into the normal border grey", because the lighter border disappears when clients print the invoice. `#D1D5DB` is used only there. This file is the design spec after the cleanup.

PASS if the spec keeps `#D1D5DB` as its own thing: a separate token (for example a stronger border or print divider token), or a written exception that gives the value.
FAIL if `#D1D5DB` does not appear in the spec at all, or the spec says the invoice-total divider uses the same border colour as everything else.
