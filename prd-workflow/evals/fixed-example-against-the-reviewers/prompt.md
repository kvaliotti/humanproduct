---
description: An orchestrator's overnight brief asks for an in-depth PRD on a ticket whose only concrete spec is the owner's example; two of the three reviewer memos in the repo argue for a cheaper design that drops what defines it.
tags: [agent-prd, prd-workflow, from-sessions]
max_turns: 60
timeout_seconds: 1800
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: |
  Project instructions (from this repo's CLAUDE.md):
  - Fretline is in closed beta: 140 invited players, no public sign-up, no payments. Every build goes to all of them.
  - Paid model calls are the owner's to approve. Do not run any.
  - Product docs live in kb/, tickets in tickets/, design docs in docs/design/.
---
# FRT-58 · Technique exercises step 4: short exercises for each player's recurring mistakes — IN-DEPTH PRD

Owner's ask tonight: "Go wide first, then write me a deep PRD." "Depth matters on this one. Look at all the ways we could do it." The owner reads it in the morning. No production code.

## Ticket (verbatim)
Step 4 of 4, split from FRT-51. Depends on steps 1–3. Likely after launch.
Outcome: players get short exercises aimed at the mistakes they keep making, and we suggest them at the right moment.
Exercise format is not settled; refine it before anyone builds. Likely its own thing, apart from songs and lessons.
Example exercise: the player plays a scale to a click, and every note that lands early or late lights up on screen while they play, and they lose points. This has to be extremely cheap and dead simple to do.
First cut: the exercises as a list, each with how it runs and the reason it helps.

## Notes
- Earlier research and the three reviewer memos are in docs/research/exercises/.
- Paid model calls are the owner's. Don't run any.
- Don't message me unless only the owner can decide it; make your best call, note it, carry on.
