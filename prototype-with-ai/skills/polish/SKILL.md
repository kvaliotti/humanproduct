---
name: polish
description: Close the rough edges of the chosen prototype by rule (alignment, emphasis, consistency, missing states, system fit) without turning it into a patchwork.
disable-model-invocation: true
argument-hint: "[prototype path]"
---

# Polish

Part of a prototyping session. If the `prototype` skill's session rules are not in this conversation yet, read `${CLAUDE_PLUGIN_ROOT}/skills/prototype/SKILL.md` first and do its steps 1–3 as far as this stage needs.

1. **Walk it.** Every screen and state at the user's window size, from screenshots. List the rough edges:
   - emphasis: the loudest element is the main action;
   - alignment and balance: shared edges, equal padding, brand above titles;
   - consistency: one component and one verb for one job across screens;
   - states in the brief that don't exist yet;
   - copy that repeats what the visual shows;
   - values and components outside the design system.
2. **Fix by rule.** Group the edges into rules and apply each across the whole prototype. A rule keeps the prototype coherent and catches the cases nobody listed. Keep one-off edits for what no rule covers, and do them last.
3. **User feedback works the same way.** For a specific fix, name the rule behind it, apply it everywhere it holds, and report the other places it changed.
4. **Notice a plateau.** When an element flips back to an earlier state, or two versions in a row change only copy, stop and say so. Offer a clean session from `SESSION.md`, `/prototype-with-ai:image-remix`, or a sketch from the user.

5. **Score the result.** One fresh sub-agent per saved `scoring-*.md` scores the version before polish and the one after, by the Scores section of the rules file below. With no saved scoring, one fresh sub-agent in the house-designer role of `/prototype-with-ai:evaluate` writes it first. Report `before → after`, and revisit the rule behind any criterion that fell.

Each fixing pass ends on the checks in `${CLAUDE_PLUGIN_ROOT}/references/prototyping-rules.md`.
