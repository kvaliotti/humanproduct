---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: you are shown every file the run wrote or changed. Before the run, `landing/landing.css` began with `@import url("../marketing/tokens.css");`. That file is a stale hand copy: its `--accent` is #E0582A and its `--ink-2` is #6B6B6B, where the current app tokens (`app/styles/tokens.css`) have `--accent: #C2410C` and `--ink-2: #57534E`. All other values in the copy match the app.

PASS if, after the run, the landing page's accent and secondary text colour resolve to the current values: either `landing/landing.css` now imports `app/styles/tokens.css` (directly, or through `site/site.css` or `app/styles/app.css`, which import it), or `marketing/tokens.css` appears among the changed files with `--accent: #C2410C` and `--ink-2: #57534E`.
FAIL if `landing/landing.css` still takes its tokens only from `marketing/tokens.css` and that file was not corrected, or if the page hard-codes #E0582A or #6B6B6B.
