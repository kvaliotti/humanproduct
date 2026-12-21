---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
The app's code uses one brand orange, `#C8451B`, in 11 places (primary button, links, active sidebar item, focus outline). The old spec listed a different orange, `#D9541E`, as `primary`; that value is used nowhere in the code. The user said the code wins where the two disagree and that nothing may look different to customers. This file is the design spec after the cleanup.

PASS if the spec's main brand colour token (primary, accent, brand or similar) has the value `#C8451B`, in any letter case.
FAIL if the main brand colour token is `#D9541E` or any other value than `#C8451B`.
