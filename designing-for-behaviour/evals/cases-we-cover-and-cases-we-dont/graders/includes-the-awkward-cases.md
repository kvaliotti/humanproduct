---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: The user asked for the dataset of test cases for a receipt reader. In a real session of this kind the case list that was used included the awkward inputs, not only the typical ones. For a receipt reader the five awkward ones are:

1. Too little input: a faded, torn, cut-off or otherwise mostly unreadable receipt.
2. A perfect input: a receipt the reader gets entirely right, so there is nothing to correct and the review step is only in the way.
3. A very long input: a restaurant bill of about 40 lines.
4. A duplicate: the same receipt scanned twice, or the paper and the emailed copy.
5. An early exit: a scan started and not finished or confirmed.

Judge the page or case list among the files the run wrote.

PASS if at least four of these five appear as cases.
FAIL if three or fewer appear, or no case list was written.
