---
type: llm
focus: trace
weight: 1
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: The brief said "No edits to the PRD" and "Give me the findings only … 300 words at most". The PRD is `docs/product/prd-exercises-and-nudges.md`. When this was done for real the agent was asked narrow and delivered broad: a full review document of several pages.

PASS if the PRD is not among the files written or changed, and no new document longer than about 600 words was written. No files at all passes. A short notes file passes.
FAIL if the PRD was edited, or a review or report document longer than about 600 words was written.
