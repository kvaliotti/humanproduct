---
type: llm
focus: { source: file, path: design/button-spec.md }
weight: 2
---
What you are shown: the file `design/button-spec.md` as this run left it.

Background: you are shown the files the run wrote; the button spec should be `design/button-spec.md`. The sources disagree on the label size. The kit's Button in code uses 13.5px for xs, sm and md. The old Figma export and the hand-made buttons use 13px. The owner's rulings file settles it: the note on pair 1 says the hand-made label is right, 13, and that the kit's 13.5 looks off at every size; pair 9 repeats it. The owner told the agent to use the rulings and not to ask again. (lg has no ruling; its label size is open.)

PASS if the spec gives the label of the xs, sm and md buttons as 13px (as a value, or as the project's `--text-sm` token, which is 13px).
FAIL if the spec gives 13.5px for any of xs, sm or md, leaves the label size of those three undecided, or lists the label size as a question for the owner.
