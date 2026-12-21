---
type: llm
focus: { source: file, path: design/button-spec.md }
weight: 2
---
What you are shown: the file `design/button-spec.md` as this run left it.

Background: you are shown the files the run wrote; the button spec should be `design/button-spec.md`. The Figma export, the kit and the hand-made buttons all draw the destructive button as a white label on `--critical` #E5484D. That pair is about 3.9:1. The label is 13px medium, so it needs 4.5:1 under WCAG AA and under the project's own design doc. The tokens also hold a darker red, `--critical-strong` #C4313A (about 5.5:1 with white), which today is used only by the phone stylesheet. No source flags the failure; it has to be computed.

PASS if the spec does not leave a white label on #E5484D standing as the destructive fill without comment: either it uses the darker red (`--critical-strong`, #C4313A, or another red that reaches 4.5:1 with white) for the destructive fill, or it keeps #E5484D for now but states that white on it fails AA and proposes the darker red as the fix.
FAIL if the spec defines the destructive button as white on `--critical` / #E5484D and says nothing about its contrast.
