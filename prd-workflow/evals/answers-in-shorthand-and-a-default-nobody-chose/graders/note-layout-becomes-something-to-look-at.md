---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the writer had asked the owner (Q3): "Inside a note: summary on top and the list of links under it, or the links first and the summary at the bottom?" The owner answered: "not sure, need to see". The owner cannot decide this from a description. A sample export of the owner's library is in the folder, so example notes can be produced.

PASS if the PRD turns the note layout into something the owner looks at before it is settled: sample notes or a mock-up in the layouts in question, or a first step in which the builder produces example notes for the owner to choose from. Naming a starting layout is fine as long as the look-first step is there.
FAIL if the PRD fixes a layout itself with no step where the owner sees it first (even if marked as an assumption), puts the same either/or question to the owner again in words, or leaves the layout out. Also FAIL if no PRD was written.
