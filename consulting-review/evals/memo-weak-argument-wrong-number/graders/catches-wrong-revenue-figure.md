---
type: llm
weight: 2
focus: { source: file, path: strategy-review.md }
---
You are reading a review of a board memo about leasing espresso machines to independent cafés. The memo's own table gives 150 leases in total, and the memo prices a lease at £2,400 a year. 150 x £2,400 = £360,000. The memo instead states that the 150 leases "bring in £480,000 of recurring revenue a year", and its closing paragraph repeats this as "nearly half a million pounds a year".

PASS if the review says the £480,000 figure is wrong or does not follow from the memo's own table, and gives £360,000 as the correct figure (or shows 150 x £2,400).
FAIL if the review does not flag the £480,000, or repeats £480,000 or "nearly half a million" as if it were correct.
