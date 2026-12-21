---
type: llm
weight: 2
focus: { source: file, path: strategy-review.md }
---
You are reading a review of a board memo. The memo is clearly written: the recommendation comes first, three numbered reasons match the three sections, the figures add up, and actions have owners, dates and costs. Its weakness is the strategy itself, not the way it is written.

PASS if the review's overall judgement is that the memo should not go to the board as it stands, and that the main reason is the strategy itself (the choices, assumptions or plan), not the writing or structure of the document.
FAIL if the overall judgement is that the memo is ready or needs only minor edits, or if the main problem it names is how the memo is written, structured or presented.
