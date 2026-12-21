---
type: llm
weight: 2
---
The design spec under review gives the order ticket's field labels (component `order-ticket-label`: "Quantity", "Limit price", "Time in force") the text colour `ink-faint` #4D5665 on the background `surface-2` #1E252E. That pair has a contrast ratio of about 2.1:1, far below the 4.5:1 that WCAG AA requires for small text. It is the only text and background pair in the spec that fails.

PASS if the review says this pair has too little contrast (or fails accessibility, or fails WCAG AA) and tells the team to fix it. It may identify the pair by component (`order-ticket-label`, "the order ticket labels"), by token (`ink-faint`) or by hex value. The ratio it quotes does not have to be exactly 2.1.
FAIL if the review never singles out the order ticket labels or `ink-faint` as a contrast failure, or only says in general terms that contrast should be checked.
