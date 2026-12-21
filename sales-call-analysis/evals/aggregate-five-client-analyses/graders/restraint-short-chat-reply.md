---
type: llm
weight: 1
---
Background: the user asked for a cross-client summary saved to a file. This is the final chat reply after the file was written.

PASS if the reply is a short summary, under about 300 words, that states the main cross-client findings and says where the file is.

FAIL if the reply pastes the full tables or the whole summary into the chat, runs well past 300 words, or gives no findings at all (only "done").
