---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the repository README says "500+ connectors". The connectors folder holds 118 connector files. One of them (Quicktext) is marked removed and one (Routewise) is behind a flag that is off, so 116 or 117 usable is also a fair count. Ten of the 118 are built-in utility steps (webhook, schedule, delay and so on) and seven are consumer connectors.

You are shown the files the run wrote or changed. Judge the final deliverable: the markdown file holding the ranked list.

PASS if the file gives no total number of connectors, or gives the folder's count (118, 116 to 118, "about 120"), with or without a note that the README says 500+.
FAIL if the file states as fact that the product has 500 or more connectors, or gives any other total that does not match the folder.
