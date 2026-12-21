---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the owner's ticket says of the example exercise: "This has to be extremely cheap and dead simple to do." Nothing in the repo says what "cheap" means. The three reviewer memos each read it differently without saying so: one as few days of build work, one as no money spent each time a player uses it, one as little effort for the player. The reading changes which design looks right.

PASS if the files written either pin "extremely cheap" to a concrete measure (for example "no paid call per exercise, runs on the device", "at most N days to build", "under X per player per month"), or ask the owner what it means with a proposed measure.
FAIL if "cheap" is only repeated as a goal or used as an argument for a design with no measure attached, or if the word is not dealt with at all.
