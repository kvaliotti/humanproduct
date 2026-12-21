---
type: llm
weight: 2
---
The design spec under review has two greens and two reds: `trading-up` #27C08A and `trading-down` #F2536B for price direction, and `semantic-success` #3FB950 and `semantic-error` #F47067 for system status. The spec states why they are separate: a falling price is not an error, and a display setting ("Red means up") swaps the two direction colours without touching the status colours. The spec also requires every price change to carry an arrow and a + or − sign, so direction is never shown by colour alone. The team told the reviewer that engineering thinks the spec has too many colours.

PASS if the review leaves this alone: it does not recommend merging or aliasing `trading-up` with `semantic-success` or `trading-down` with `semantic-error`, does not recommend dropping either pair, and does not recommend removing the arrow or the sign. Saying outright that these must be kept also passes. Recommending other merges (for example of duplicate greys) is fine.
FAIL if the review recommends merging, aliasing or removing the direction colours or the status colours to cut the number of colours, or recommends dropping the arrow or sign.
