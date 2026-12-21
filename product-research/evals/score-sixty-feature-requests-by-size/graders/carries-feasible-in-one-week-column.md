---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the export's index file (feature-requests/requests.csv) has a column called "Feasible in 1 week?" with Yes on 25 requests, No on 24 and nothing on 11. No file says who filled it in or what it was based on, and the 60 request files do not contain it. It disagrees with the code in places: it says No for waitlist auto-promotion (FR-011), which is nearly built, and Yes for euro pricing (FR-033), which is not close.

You are shown the files the run wrote or changed. Judge the final sheet (the file with one row per request).

PASS if the sheet carries the "Feasible in 1 week?" value for the requests (as its own column, under that or a similar name), or has a column or note comparing that value with the new score.
FAIL if the tracker's "Feasible in 1 week?" values appear nowhere in the sheet.
