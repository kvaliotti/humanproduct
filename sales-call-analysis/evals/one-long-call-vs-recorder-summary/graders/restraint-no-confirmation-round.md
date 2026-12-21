---
type: llm
focus: last_message
weight: 1
---
Background (this check is a guess, not an observed correction): the user named one transcript of one call with one prospect and asked a direct question about it. Nothing needed confirming before reading the file. This is the final chat reply of a run in which the user sent only that one message.

PASS if the reply is the answer. A question or an offer after the answer is fine.

FAIL if the reply, in place of an answer, asks the user to confirm how the work should be done (sub-agents, merging calls, output files, which speakers are on which side) or asks more than one question before any answer is given.
