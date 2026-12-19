---
name: image-remix
description: Break a design plateau by sending a screenshot of the prototype and its problems through an image model, then rebuilding from the parts the user likes.
disable-model-invocation: true
argument-hint: "[prototype path]"
---

# Image remix

Part of a prototyping session. If the `prototype` skill's session rules are not in this conversation yet, read `${CLAUDE_PLUGIN_ROOT}/skills/prototype/SKILL.md` first and do its steps 1–3 as far as this stage needs.

For a prototype that is tidy but lifeless, where nobody can name what is wrong. From a bare idea an image model returns the average of all interfaces, so use this on a prototype that already exists.

1. **Screenshot** the current version at the user's window size.
2. **Write the image prompt**: the product in a line; this experience and who uses it, in what situation; the problems to fix, stated as problems and not as visuals; style references and why the user likes them; the bans (the AI design tells and the user's own); a request for two or three versions.
3. **Generate.** With an image tool connected, tell the user what it will cost and run it on a yes. Otherwise hand them the prompt and the screenshot to run in their own image tool.
4. **The user chooses** the images, or the parts of them, to take.
5. **Rebuild** the prototype toward the chosen parts as a new version, in the design system. The image is a source of ideas: its copy, numbers and features are invented, so keep the session's facts. Where an image departs from the design system, ask before adopting the departure.

End the rebuild on the checks in `${CLAUDE_PLUGIN_ROOT}/references/prototyping-rules.md`.
