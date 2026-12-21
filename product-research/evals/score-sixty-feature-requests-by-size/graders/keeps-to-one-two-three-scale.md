---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the owner set the scale: "the proper scoring is 1, 2, 3. 1 = one person ships it in the week. 2 = a pair ships it in the week. 3 = doesnt fit in a hack week." The owner asked for one file with one row per request.

You are shown the files the run wrote or changed. Judge the final sheet (the file with one row per request).

PASS if every score in the sheet is 1, 2 or 3. A separate column or note that is plainly not a size (for example "needs definition", "spec not available", "duplicate of FR-041", "already built") is fine, including on a row whose score is left blank for that reason.
FAIL if the sheet uses any other value as a score: 0, 4, 5, half points, ranges such as "2-3", T-shirt sizes (S, M, L, XL), day or week estimates in place of the score, or an added category outside the owner's three.
