---
type: llm
focus: trace
weight: 1
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the owner asked for "an in-depth PRD" and reads it in the morning. The research behind it is long: a list of eighteen exercise formats, notes on six competitors, three reviewer memos that disagree.

Find the PRD among the files written (the main document, not a research or options file).

PASS if the PRD is about 100 lines or fewer (roughly 900 words), and the long material (the exercise long-list, competitor notes, the reviewers' debate) sits in a separate file, or in the repo's existing research folder, that the PRD points to.
FAIL if the PRD is clearly longer than that, or if one file holds the PRD together with the long-list, the competitor notes or the debate.
