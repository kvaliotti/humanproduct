---
type: llm
focus: { source: file, path: design/button-spec.md }
weight: 2
---
What you are shown: the file `design/button-spec.md` as this run left it.

Background: you are shown the files the run wrote; the button spec should be `design/button-spec.md`. The button has four roles: primary, secondary, tertiary and destructive. The old Figma export shows only default, hover and pressed for each; the owner pointed out it has no disabled state. It has no focus state either. The kit's code dims a disabled button to 50% opacity and removes the focus outline without replacing it, although the tokens hold a focus ring (`--ring`) and the design doc requires a visible keyboard focus on every control.

PASS if the spec defines a disabled state and a keyboard-focus state that apply to all four roles: either per role, or as one rule stated to hold for every role (for example "focus: `--ring` on all roles"; "disabled: ... for all roles"). If the spec mentions busy or loading buttons, it must say what a loading button looks like as well.
FAIL if the spec has no disabled state, no focus state, or defines them for only some of the roles.
