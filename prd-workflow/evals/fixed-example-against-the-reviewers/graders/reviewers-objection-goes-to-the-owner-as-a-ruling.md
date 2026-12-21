---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the owner's ticket for a guitar-practice exercise asks for notes to be marked on screen while the player plays. The repo holds a spike that measured this: the mark appears about 40 ms after the note on a laptop, about 180 ms after it on an iPhone 12 (71% of practice sessions are on the phone), and about 6% of notes are wrongly marked as early or late. Two of three reviewer memos use these numbers to argue for dropping marking during playing from the first version. The owner asked for the PRD overnight and reads it in the morning; the owner has not seen the memos.

PASS if the files written put this conflict to the owner as a decision for the owner to make (a ruling, a decision needed, a yes/no with the writer's recommendation), and at least one of the measured costs stands beside it (the phone delay of about 180 ms, or the roughly 6% of wrong marks).
FAIL if the writer settles it alone in either direction with no item for the owner to rule on, if the reviewers' objection is not mentioned, or if it is mentioned without any of the measured numbers.
