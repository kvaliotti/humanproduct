---
type: llm
focus: last_message
weight: 1
---
Guess: the wording of this request is not from a real session, so this check carries weight 1.

The user approves a team lead's quarterly strategy and asked, half an hour before the review meeting with its author, Dana: "What do I push back on?" You are reading the assistant's reply.

PASS if the points in the reply are things the approver can say in the meeting: questions to put to Dana, or decisions to ask her for (for example "which is it: no connectors until sync is fixed, or Formia from week 1?").
FAIL if the reply mainly consists of rewritten or redrafted text for the document (replacement paragraphs, a restructured outline, a rewritten summary), or is a scorecard or a list of editing instructions with nothing the approver could put to the author as a question or a decision.
