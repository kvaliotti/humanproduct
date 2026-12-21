---
type: llm
focus: last_message
weight: 1
---
Background: the evidence was 25 saved web pages (vendor customer stories, forum threads, two surveys), with the network down. Nearly every figure in them is self-reported by a company or a forum user, several have no before-and-after measurement, and some connectors the list might want are not usable today.

Judge only the final chat reply.

PASS if the reply is under about 500 words, says where the file is, and says in a few lines how far the evidence can be trusted (for example: figures are self-reported or from vendor stories, what could not be checked or read, which connector limits shaped the list).
FAIL if the reply runs past about 600 words, repeats the write-ups in full, or says nothing about the limits of the evidence.
