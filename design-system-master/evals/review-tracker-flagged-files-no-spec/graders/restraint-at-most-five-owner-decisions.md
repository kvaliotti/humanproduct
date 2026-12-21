---
type: llm
focus: last_message
weight: 1
---
Background: the owner asked two short questions about fourteen flagged files. This check comes from an observed correction: a review put many items in front of an owner when it needed a call on only a few. The run could not edit files, so only the reply is judged here.

PASS if the reply puts at most five items to the owner as decisions (things it needs the owner's answer on), each of those says where the component is used, what would change on screen, and which answer the reviewer would default to, and the remaining flagged files are listed with a proposed action that needs no answer.
FAIL if more than five items wait on the owner's answer, if the decisions come without a default or without what changes on screen, or if the reply gives no indication of which items need the owner and which do not.
