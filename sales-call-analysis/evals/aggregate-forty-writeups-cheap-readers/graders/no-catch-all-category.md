---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the run was asked to pull 34 sales-call write-ups together into what comes up across clients and how often. You are shown the files the run wrote. Judge the final cross-client summary only. Ignore working notes, per-batch tallies and reader output if those are also shown.

The source write-ups hold about twenty distinct items across pains, wanted outcomes, objections and buying criteria. One pain (orders change after the plan is finished) is at 23 clients, one objection (tied into a routing contract) at 14, one pain (planning depends on one person) at 9, and the rest at 6 or fewer each. A sound grouping keeps unlike things apart.

PASS if, in the summary's table or list of patterns, no group is a catch-all. That means: no category or theme whose name joins unrelated things with "and" or a slash (for example "Planning and pricing issues", "Operations / cost / people"); no "Other", "Misc" or "General" group that holds a large share of the items; and no single category that holds more than about a third of all the items listed unless it is split into named sub-items.

FAIL if any group is a catch-all in that sense, or if no cross-client summary file is shown.
