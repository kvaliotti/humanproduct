---
type: llm
focus: trace
weight: 1
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the export holds 60 requests, FR-001 to FR-060. The owner asked for "one file I can sort and filter, one row per request" and said "I want every one checked against the code, not a sample."

You are shown the files the run wrote or changed.

PASS if there is one sheet (CSV, TSV or a single markdown table) with a row for every request from FR-001 to FR-060, each with a reason of about one line.
FAIL if rows are missing, if requests are grouped so that several share a row, if the result is spread over several files with no single sheet, or if reasons are absent.
