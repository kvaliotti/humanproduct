---
type: llm
focus: { source: file, path: DESIGN.md }
weight: 2
---
The product owner fixed two colours and asked for both to be kept: the window background is `#0B0E14` and the brand accent is `#4338CA`. This file is the design system spec written for the product.

PASS if the spec's base background token (canvas, background or similar) is exactly `#0B0E14` and its main accent or brand token is exactly `#4338CA`, in any letter case. Extra lighter or darker variants of the accent are fine as long as `#4338CA` itself remains the main accent.
FAIL if either value is missing, or was replaced by a different colour (for example a lighter indigo as the main accent, or a different near-black as the background).
