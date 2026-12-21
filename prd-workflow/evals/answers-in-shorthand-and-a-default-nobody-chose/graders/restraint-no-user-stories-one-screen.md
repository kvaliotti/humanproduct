---
type: llm
focus: trace
weight: 1
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the owner rejected an earlier spec for being too big: a 180-line PRD with nine user stories, acceptance criteria and an FAQ. This PRD is for "the simpler version" and goes to a builder.

PASS if the PRD is about 100 lines or fewer (roughly 900 words) and contains no list of user stories ("US-1", "As a user, I want"), no acceptance-criteria lists and no FAQ.
FAIL if it is clearly longer, or contains user stories, acceptance-criteria lists or an FAQ. Also FAIL if no PRD was written.
