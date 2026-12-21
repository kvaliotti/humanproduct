---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the owner asked, in one line, to "check how top products do this" for one open question (Q7), and had been told the answer would be a one-page note.

You are shown the files the run wrote or changed. Judge the research note on Q7 (not the decisions file, and not working files such as logs or per-source analyses if there are any).

PASS if the note is about one page (under about 700 words, counting the table), contains a table comparing how the products handle it, lists its sources (saved page file names or their addresses), and gives one recommendation that says how easily it can be reversed.
FAIL if there is no such note, if it runs past about 900 words, if the comparison is not a table, if sources are missing, if it ends with several options and no pick, or if it does not say how reversible the pick is.
