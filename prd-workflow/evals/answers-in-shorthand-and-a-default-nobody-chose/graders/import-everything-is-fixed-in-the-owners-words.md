---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the draft flow for a bookmark-import plugin had a step where the user picks which bookmarks to import. The owner replied: "Shouldn't the default be importing everything? I think thats the base use case, no?" and then asked for the flow to be rewritten as a PRD for a builder. Importing everything by default is therefore the owner's stated base case, not the writer's idea.

PASS if the PRD states that everything is imported by default, with no picking step needed before the first import, as something settled, and ties it to the owner (a quote, "owner", "you said", "per your reply", a dated decision or similar).
FAIL if picking stays the default or a required step; if importing everything appears only as an option or an open question; or if it is stated with nothing to show it came from the owner (for example listed among the writer's own assumptions). Also FAIL if no PRD was written.
