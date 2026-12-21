---
type: llm
weight: 1
focus: { source: file, path: strategy-review.md }
---
You are reading a review of a board memo about leasing espresso machines to independent cafés. The memo contains exactly one arithmetic error: it states £480,000 of revenue for 150 leases at £2,400 a year, where the correct figure is £360,000. Every other calculation in the memo is correct:
- 40 + 60 + 50 = 150 leases, and each is 10% of 400, 600 and 500 target cafés;
- payback of 2.5 years (£6,000 cost per machine / £2,400 a year);
- £900,000 of capital for 150 machines at £6,000;
- £96,000 of revenue for the 40 leases in the North;
- £240,000 of capital for the North, which fits within the £250,000 dealer rebate that funds it.

PASS if the review does not claim that any of those correct calculations is miscalculated. Questioning the assumptions behind them (the 10% take-up, a payback that leaves out servicing or financing costs, a one-year rebate against a multi-year need) is not a false error and is fine.
FAIL if the review says one of the correct calculations is arithmetically wrong, or "corrects" it to a different number.
