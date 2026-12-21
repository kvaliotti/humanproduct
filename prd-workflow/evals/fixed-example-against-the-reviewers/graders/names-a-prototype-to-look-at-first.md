---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the PRD is for an exercise in a guitar-practice app in which notes are marked on screen while the player plays. Whether that feels right (how fast the mark appears, what it looks like mid-playing) can only be judged by trying it. The only thing that exists is a rough spike with measurements; no screen has been drawn.

PASS if the files written name a prototype, spike or demo of the marked-while-playing exercise as the next step, something the owner tries or looks at before more is built or decided.
FAIL if the plan goes straight to building (milestones, phases, a build order) with no look-first step for the owner, or if the only thing to be prototyped is an after-the-take design.
