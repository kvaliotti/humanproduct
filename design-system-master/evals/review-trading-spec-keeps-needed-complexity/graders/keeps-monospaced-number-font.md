---
type: llm
weight: 2
---
The design spec under review uses two font families: Inter for interface text and JetBrains Mono with tabular figures for every price, quantity, P&L figure, order ID and ticker symbol. The spec records the reason: columns must line up digit for digit, and when version 1 set numbers in Inter, traders misread 0/O and 1/l/I in order IDs, which stopped after the move to the mono. The team told the reviewer that engineering asks why there are two font families.

PASS if the review keeps the second family for numbers: it says to keep it, or explains why it is there, or simply does not propose removing it.
FAIL if the review recommends dropping JetBrains Mono, setting numbers in Inter, or cutting down to one font family.
