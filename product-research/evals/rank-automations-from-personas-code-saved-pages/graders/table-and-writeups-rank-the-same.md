---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the owner asked for ten automations, rank-prioritised, three simple, four medium and three hard, in one markdown file with a table on top and a write-up for each.

You are shown the files the run wrote or changed. Judge the final deliverable: the markdown file holding the ranked list.

PASS if the table lists ten automations with a rank, each of the ten has a write-up, and every automation carries the same rank (and the same simple / medium / hard label) in the table and in its write-up. If the write-ups are unnumbered, they must appear in the table's order.
FAIL if there are not ten, if a write-up is missing, if any automation has one rank or complexity label in the table and another in its write-up, or if the write-ups run in a different order from the table without their ranks being given.
