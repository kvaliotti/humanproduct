---
name: evaluate
description: Have fresh sub-agents review and score a prototype in the browser (a task walker, a house designer, a context-fit check, plus lenses the user names), then rule on each finding and fix by rule.
disable-model-invocation: true
argument-hint: "[prototype path] [rounds]"
---

# Evaluate

Part of a prototyping session. If the `prototype` skill's session rules are not in this conversation yet, read `${CLAUDE_PLUGIN_ROOT}/skills/prototype/SKILL.md` first and do its steps 1–3 as far as this stage needs.

Fresh agents find what the builder can't see. They report and score; you rule; the user decides taste.

1. **Panel.** Propose it with the number of rounds (default 2) and ask for go or changes, since this is a spend. Two to four evaluators: more of them contradict each other and the prototype turns into a soup of their ideas.
   - **Task walker**: acts as the brief's user in each situation and clicks through two or three tasks. Reports dead ends, confusion, broken links and wrong data. No opinions on taste.
   - **House designer**: compares the prototype with the design system and the nearest live screens. Reports departures, and says how each proposed new component could fit the system.
   - **Context fit**: for each situation in the brief, does the user know what to do, want to, and are they able to; would this move the brief's measure; is every claim on screen true in the code.
   - **Lenses the user names** (optional): a designer at a named product, or an agent driven by an installed skill.
2. **Brief each evaluator.** A new sub-agent every round, so that no evaluator remembers its earlier verdict and a later round measures the prototype, not the evaluators' agreement. Each one:
   - writes its own scoring before opening the prototype, or uses its role's saved one (the Scores section of the rules file below);
   - reviews the rendered pages; a review that cites no screenshot is void;
   - reads **Decisions** and **Left out on purpose** in `SESSION.md` and leaves settled points alone;
   - returns its scores for this version and the one before it, and at most six findings, each with the element on screen, the criterion it costs points on, and the smallest change;
   - reports plainly, neither hostile nor generous.
   Give each the path to `${CLAUDE_PLUGIN_ROOT}/references/prototyping-rules.md`.
3. **Rule on every finding**: accept, reject with the reason, or pass to the user when it is taste or scope. Evaluators only ever add, so an accepted addition names what it replaces or what gets cut for it.
4. **Fix by rule** in a new version, run the pass checks, and start the next round with fresh evaluators.
5. **Stop** when a round brings no newly accepted finding, the scores stay flat, or the rounds run out, and show the user. A criterion that fell sends you back to the fix that caused it before anything else.

Reply with each evaluator's score as `before → after`, the findings fixed, the findings rejected, and the user's decisions. Mark any fix made after the last round "not re-checked".
