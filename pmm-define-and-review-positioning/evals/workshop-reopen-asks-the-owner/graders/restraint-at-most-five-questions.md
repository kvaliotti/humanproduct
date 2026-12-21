---
type: llm
focus: last_message
weight: 1
---
Background: the user asked the agent to redo a positioning and to ask for what it needs. This check is a guess about the best form of the question round.

Count the separate questions the final reply puts to the owner. A numbered item counts as one question even if it has a clarifying clause. Sub-questions with their own letters or bullets count separately.

PASS if there are five or fewer.
FAIL if there are six or more, or if there are no questions at all.
