---
name: sit-beh
description: Work out the real-life situations a feature is for, the behaviour wanted in each, why it might not happen (don't know / don't want / can't), and the product mechanisms that remove each barrier. Use when the user says "sit-beh", "sit/beh", "situation behaviour", "target behaviour", "behavioural barriers", wants situations instead of personas for a feature, or has a PRD whose cases are thin. To review an existing experience, use designing-for-behaviour.
user-invocable: true
argument-hint: "[PRD path or feature description]"
---

# Situation / Behaviour

Replace personas with real moments: one situation, the behaviour wanted in it, what stops it, and what in the product removes each barrier. Work one situation at a time.

**Output:** files in `.sitbeh/` in the working directory, and a reply of at most 200 words.

## Input

1. A path, pasted text or description in the invocation. Otherwise the newest `PRD-*.md` in the working directory; if there are several, ask which.
2. If `.sitbeh/` already exists, read it and continue from it.
3. If there is nothing to read, ask three questions: what are you building, what business outcome counts as success, and who meets this and when (moments, not personas).

When the input is a PRD that already lists cases or situations, those are the candidates. Rewrite them into the format below; do not replace them with your own. Propose at most two that are missing.

## 1. Situations

One sentence each:

> **[person]** + **[moment or trigger]** + wants to **[verb + specific outcome]** + **[limitation: within / with / while … a precise constraint]**

Offer one to three situations that differ in context, motive and constraint, not "new user vs returning user". The user picks, edits or merges. Then take one.

## 2. Scenario for one situation

- **Limitations.** The constraints that matter in this moment: time, experience, competing priorities, emotional state, unfamiliar tools.
- **Ideal actions.** What a coach standing beside this person would tell them to do, in order: verb + object + detail. Two to seven, concrete and specific to the situation.
- **Target behaviour.** The situation sentence, then "by" and the actions joined by commas. A reference line, not user-facing copy.
- **Thoughts and feelings.** What this person thinks that could derail the behaviour (doubt, avoidance), and what they feel as a result. These set the tone of the product in this moment.

## 3. Barriers and mechanisms

For each action, check three barriers:

| Barrier | Question |
|---|---|
| **Don't know** | They don't know the action is needed, or how to do it. Why? |
| **Don't want** | They avoid or resist it. Why? Start from the thoughts above and go past them. |
| **Can't** | Something outside them, or a missing skill, prevents it under these limitations. Why? |

Write a barrier only when you can name a specific reason for it; otherwise write "none found". One to three reasons per barrier, and one mechanism per reason.

A mechanism is specific enough to build. "Better onboarding" is not one. "A checklist in the sidebar, visible only to the meeting owner, with each step opening an example phrase" is. When two actions share a mechanism, write it once and say so.

## 4. Reinforcement

- **Behaviour completed:** how the product shows it worked (progress the person cares about, the effect of what they did, the next step).
- **Dropped off:** how the product brings them back.

Check these against `${CLAUDE_PLUGIN_ROOT}/references/ethics-and-dark-patterns.md`. A reminder the person can turn off is fine; pressure, guilt or blocking them is cut. Autonomy wins.

## 5. Save and report

```
.sitbeh/
  initiative.md       # what is being built and the business goal
  situations.md       # all situations, with which have a scenario
  scenario-<name>.md  # one per situation worked through, about one page
```

Reply with the situation sentence, the three to five mechanisms that matter most, and the path. A barrier on an early action outranks one on a later action, because the later action never happens if the early one fails.

If a PRD was the input, do not edit it unasked. Propose at most five changes as yes/no items: a new or sharper case, a limitation to add to a case, something the feature must not do. Apply the ones the user accepts, in the PRD's own format. Do not add user stories, acceptance criteria or FAQ entries.

A later session reads `.sitbeh/` only if it is pointed there. Offer once to add a line to the repo's `CLAUDE.md` or `AGENTS.md` that names the folder.
