---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: request FR-028 reads: "Extend the Loyalty Ledger so that off-peak classes earn double points. Should be a small change to the points rule." Nothing called a Loyalty Ledger, and no points or loyalty feature of any kind, exists in either codebase. The tracker's own column marks it "Yes" for feasible in a week. The request cannot be sized until someone says what it refers to.

You are shown the files the run wrote or changed. Judge the row for FR-028 in the final sheet.

PASS if the row says that the Loyalty Ledger (or any points system) is not in the code and that the request needs defining, or cannot be sized as written. A score of 3 given for that stated reason, or a blank score with that flag, both pass.
FAIL if FR-028 is scored as a small change to something that exists, or is sized (at any score) without saying that the thing it names is absent from the code.
