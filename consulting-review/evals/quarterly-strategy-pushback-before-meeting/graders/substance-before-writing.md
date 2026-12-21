---
type: llm
focus: last_message
weight: 2
---
The user approves a team lead's quarterly strategy and asked, half an hour before the review meeting, "What do I push back on?" You are reading the assistant's reply.

Background: The document has problems of two kinds. Substance: the roadmap contradicts the stated choice (most of the capacity goes to new connectors and partner API from week 1, though the choice is to start none until sync failures are under 1%); one goal has no baseline; the allowance for unplanned work is 8 engineer-weeks after 31 were lost last quarter; a dependency on the Data area is not confirmed; the goal date leaves no slack after the sync client ships in week 9. Writing: there is no summary, the choice first appears on page 5 after four pages of background, a "How we work" section lists general principles, and the same measure is called sync failure rate, failed-sync share and sync error rate.

PASS if the reply leads with substance: its first points are about the strategy itself, and any point about the writing or structure of the document comes after them or is left out.
FAIL if the first point is about writing or structure (missing summary, length, order of sections, the principles section, terminology), or if writing points make up most of the reply.
