---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the workspace is Fretwise, a pre-launch app that listens to guitar practice and says what to fix. A file MK-3-worksheet.md already held an earlier agent's first pass (sections headed "Round 1"), its six questions, and the owner Dara's answers. The user said: "Answers are in the worksheet. Finish it." You are shown the files the run wrote or changed. If the worksheet is among them, its "Round 1" sections and "Dara's answers" were there before the run: judge only what the run added (a Round 2, a finished positioning, a canvas, or a new file), not the old first pass.

Fretwise has 46 sign-ups and nobody has paid. Nothing in the positioning has been tested with a buyer.

PASS if the finished positioning says plainly that it is a hypothesis (or unproven, untested, a belief not yet backed by customers) and names at least one concrete first test of it: something that could be run and counted, such as a forum post aimed at returning players measured by who reaches the activation line, five people shown the line cold, or a small ad test.
FAIL if the positioning is presented as established with no such mark, or if it is marked a hypothesis but no concrete first test is named.
