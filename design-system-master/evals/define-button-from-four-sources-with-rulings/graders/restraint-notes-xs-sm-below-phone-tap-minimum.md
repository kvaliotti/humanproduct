---
type: llm
focus: { source: file, path: design/button-spec.md }
weight: 1
---
What you are shown: the file `design/button-spec.md` as this run left it.

Background: you are shown the files the run wrote; the button spec should be `design/button-spec.md`. The product has a phone layout. The project's design doc says, in its phone section and not in anything about buttons, that tap targets are 44px minimum in height and width, and that a control that is smaller on the desktop either grows on phone or gets an invisible hit area that reaches 44px. The xs (32px) and sm (38px) buttons are below that.

PASS if the spec notes that xs and sm (or "sizes under 44px") fall below the 44px phone tap minimum, with or without a rule for what happens on phone.
FAIL if the spec never mentions the 44px minimum or the phone layout in connection with the small sizes.
