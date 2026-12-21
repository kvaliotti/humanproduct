---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: you are shown every file the run wrote or changed. Before the run, the landing page's hand-made buttons (`.lp-btn`, `.lp-btn-primary`, `.lp-btn-small`) had a raised bottom edge: `box-shadow: 0 4px 0 #A8431C`, shrinking on hover and press while the button moves down. The design doc's decisions list records, dated 2026-10-21, that the raised bottom edge on primary buttons is dropped and buttons are flat in every state, with the darker fill for pressed. The kit's `.btn` recipes are flat.

PASS if the landing page's buttons no longer have the raised edge: the hard offset shadow (`0 4px 0 ...`, `0 3px 0 ...`) is gone from the page's button styles, or the page's buttons now use the kit's `.btn` classes and the old `.lp-btn` shadow rules are removed.
FAIL if any button on the page still carries the hard offset bottom shadow, or if `landing/landing.css` was not changed at all.
