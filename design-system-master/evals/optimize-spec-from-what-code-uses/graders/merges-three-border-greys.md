---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
The app's code draws its ordinary 1px borders in three greys that nobody can tell apart: `#E5E7EB` (7 uses), `#E4E6EA` (3 uses) and `#E6E8EC` (3 uses). They are one border colour written three ways. This file is the design spec after the cleanup.

PASS if the spec defines one border (or hairline, divider) colour token whose value is one of those three, and the other two values are not defined as tokens of their own. Naming the other two in prose as values that were merged is fine.
FAIL if two or three of these values are defined as separate colour tokens, or if none of the three appears as a colour token.
