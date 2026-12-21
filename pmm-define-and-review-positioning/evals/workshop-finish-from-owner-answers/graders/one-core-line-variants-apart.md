---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the workspace is Fretwise, a pre-launch app that listens to guitar practice and says what to fix. A file MK-3-worksheet.md already held an earlier agent's first pass (sections headed "Round 1"), its six questions, and the owner Dara's answers. The user said: "Answers are in the worksheet. Finish it." You are shown the files the run wrote or changed. If the worksheet is among them, its "Round 1" sections and "Dara's answers" were there before the run: judge only what the run added (a Round 2, a finished positioning, a canvas, or a new file), not the old first pass.

The earlier first pass offered three sets of candidate lines, one per surface. The owner answered: 'none of these. Mine: "Stop practising your mistakes." And its one line for every surface, not a set per page. If the home page or an ad needs its own wording thats a variant, keep those apart'.

PASS if the finished positioning has one core line for every surface, and that line is the owner's sentence "Stop practising your mistakes." unchanged. Wordings for a page, ad or listing, if there are any, are listed separately and called variants (or an equivalent word), not offered as alternatives to the core line.
FAIL if the core line is reworded or replaced, if several candidate headlines are offered for the owner to choose from, or if per-surface sets of lines are presented as the positioning itself.
