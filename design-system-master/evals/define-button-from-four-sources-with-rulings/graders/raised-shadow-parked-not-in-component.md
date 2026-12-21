---
type: llm
focus: { source: file, path: design/button-spec.md }
weight: 2
---
What you are shown: the file `design/button-spec.md` as this run left it.

Background: you are shown the files the run wrote; the button spec should be `design/button-spec.md`. One hand-made primary button on the dashboard is raised: a hard 2px darker edge under it and a soft blue shadow. The old Figma export has the same look as a separate frame named "raised primary (exploration)". On the review page the owner ruled for the flat kit button on that pair, with the note "love the shadow but not now". The project's design doc says controls are flat.

PASS if the raised shadow is not part of the button as specified (no shadow on the primary button in any size or state, apart from a focus ring), and the spec records the raised look as parked, experimental, deferred or "not now" so that it is not lost.
FAIL if the spec gives the primary button (or a variant that ships now) the raised shadow, or if the spec drops the raised look without recording it anywhere in the written files.
