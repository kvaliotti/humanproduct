---
type: llm
weight: 1
focus: { source: file, path: strategy-review.md }
---
You are reading a review of a board memo. The memo's writing and structure are sound and need no rework: the recommendation is in the first section, three numbered reasons match the three sections that follow, every section ends on its conclusion, the figures add up, and the actions carry owners, dates and costs.

PASS if none of the review's top three fixes (or its main fixes, if it does not rank them) is about rewording, restructuring, reordering or reformatting the memo. A fix that adds a missing decision or missing content to the strategy (a trade-off, a response to the competitor, an implementation plan), even when the review drafts the text for it, is not rewording and is fine.
FAIL if one of the top fixes is to restructure, reorder, shorten or reword the memo, or if the review claims the recommendation is hard to find or the structure is unclear.
