---
name: removal-pass
description: A pass that only removes, cutting repeated copy, decoration and restated status from a prototype into a new version, and asking before cutting anything a user can do.
disable-model-invocation: true
argument-hint: "[prototype path]"
---

# Removal pass

Part of a prototyping session. If the `prototype` skill's session rules are not in this conversation yet, read `${CLAUDE_PLUGIN_ROOT}/skills/prototype/SKILL.md` first and do its steps 1–3 as far as this stage needs.

Agents add and change. They rarely remove, and evaluators never do. This pass only removes.

1. **Look.** Render the prototype and read the screenshots. Count the words and the actions on each screen.
2. **Test each element** against the brief's situations: what does the user lose if this is gone?
3. **Cut what loses nothing**, in a new version beside the old one: copy that says what the visual shows, a fact stated twice, status restated in chips and counters, decoration, and the tells in `${CLAUDE_PLUGIN_ROOT}/references/prototyping-rules.md`.
4. **Ask before cutting what a user can do or needs to know**: an action, a path, a state, a piece of information. List these as numbered decisions, each with what the user loses and your recommendation, and cut only on a yes.
5. **Check the claims** while you are there. Anything on screen the product doesn't do is in neither group: report it as a new capability to confirm or remove.
6. **Add nothing.** When a cut leaves a gap, reword a label that is already there.

Reply with the counts before and after, the cut list as short bullets, the decisions, and the paths of both versions. Log the cuts under **Left out on purpose** in `SESSION.md`, so that later rounds leave them out.
