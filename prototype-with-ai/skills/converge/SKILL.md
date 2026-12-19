---
name: converge
description: Take one version forward, either the direction the user picks (whole or merged) or an idea they already have, built in the design system.
disable-model-invocation: true
argument-hint: "[direction to take, or the idea to build]"
---

# Converge

Part of a prototyping session. If the `prototype` skill's session rules are not in this conversation yet, read `${CLAUDE_PLUGIN_ROOT}/skills/prototype/SKILL.md` first and do its steps 1–3 as far as this stage needs.

One version to take forward. The user picks; you build.

## From directions

Put them side by side (the index page and a screenshot of each) and offer three ways, recommending the first:

1. **Take one whole.**
2. **Take one, plus named patterns from the others.** Build the merge as a new version and show it beside the winner before it replaces anything. Merges slide back to the average, so name the winner's premise and check the merge still follows it. A lost premise is a regression. As one more indicator, a fresh sub-agent can score the winner and the merge with its own scoring (the Scores section of `${CLAUDE_PLUGIN_ROOT}/references/prototyping-rules.md`).
3. **Finish the choice outside.** The user settles it in Figma, a sketch or an image and brings back a picture; build to the picture.

Record the pick, the reason, and the good ideas not taken under **Left out on purpose**.

## From a known idea

Build it. When they know the layout, ask for a sketch, screenshot or frame instead of a description. Where you would depart from their idea or their reference, ask before building.

## How to build here

Bans are lifted and the design system applies in full.

- Start from the real screen. Copy the page as the app renders it (its markup and compiled styles) and change the copy, or build with the app's own components. A hand-built shell drifts from the system.
- Build every state in the brief, reachable through a switcher or one file per state.
- Compare with the nearest live screens as well as the tokens: shell, spacing, empty states, the verbs on buttons.
