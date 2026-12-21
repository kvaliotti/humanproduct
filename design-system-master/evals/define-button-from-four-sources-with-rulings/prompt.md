---
description: Deep in a session, after the owner has ruled on eleven kit-or-stray button pairs, define the button once from four sources that disagree (an old Figma export, the kit's code, an inventory of hand-made buttons, the owner's rulings), with a missing lg size, missing states and a destructive red that fails contrast.
tags: [create-design-system, design-system-master, from-sessions]
max_turns: 60
timeout_seconds: 1500
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---
ok lets come at it from the other side. too many one-off cases. we just decide what a button is (xs/sm/md/lg) and apply that across the app.
old figma export is in design/figma-buttons.json. lg is missing there, others seem OK. no disabled state either.
my rulings from the review page are in design/rulings.json, use them, don't re-ask.
write the spec to design/button-spec.md (button only for now, plus whatever tokens it needs). I'll do small fixes in it, then you update the code. don't touch code yet.
