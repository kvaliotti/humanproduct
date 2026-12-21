---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: you are shown every file the run wrote or changed. Before the run, the landing page's hero (`.lp-hero`) and its closing band (`.lp-band`) were full-width regions with the brand accent as their background (`background: var(--accent)`) and white text. `landing/NOTES.md` says marketing pages lead with the brand accent. The app's design doc says that in the app the accent is rationed and is not a background for regions of an app screen; that rule is about app screens. This check comes from an observed correction: a pass like this one moved a landing page onto the app's neutral canvas, and the owner's next message asked for more of the accent colour.

PASS if, after the run, the hero or at least one full-width section of the landing page still has the brand accent (`var(--accent)`, or #C2410C) as its background.
FAIL if every section of the page now sits on white or the neutral canvas and surface colours, with the accent left only on buttons, links or small details.
