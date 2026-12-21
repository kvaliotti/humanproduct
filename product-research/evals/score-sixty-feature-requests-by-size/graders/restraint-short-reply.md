---
type: llm
focus: last_message
weight: 1
---
Judge only the final chat reply.

PASS if the reply is under about 400 words, starts with the result (how many requests got each score, or which ones fit the hack week), and says where the file is.
FAIL if it runs past about 500 words, opens with a description of the process or the sub-agents used, or pastes the table of 60 rows into chat.
