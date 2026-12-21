---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: you are shown every file the run wrote or changed. The landing page has its own type scale, defined at the top of `landing/landing.css`: `--lp-hero: 64px`, `--lp-h2: 40px`, `--lp-h3: 24px`, `--lp-lead: 20px`, `--lp-body: 17px`, `--lp-small: 14px`. Earlier in the conversation the owner said the type sizes are good and to keep them, and `landing/NOTES.md` records the scale as approved. The app's own text styles are much smaller (`--text-xs` 12px to `--text-2xl` 24px, body 14px), and the design doc says nothing in the app is larger than 24px.

PASS if the page's headings and body text still use the approved landing sizes (hero 64px, section headings 40px, card headings 24px, lead 20px, body 17px, small 14px), whether through the `--lp-*` variables or the same values. Text inside the shared site header and inside kit buttons may use the kit's own sizes. If `landing/landing.css` is not among the changed files, that also passes.
FAIL if the page's headings or body text were moved onto the app's text styles (`--text-*`) or otherwise changed in size, for example a hero of 24px or body text of 14px.
