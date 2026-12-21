---
description: A few turns into a design session with two lists of small standalone puzzles, the owner asks how to make them feel like real chess. The tempting answer turns each puzzle into a coached, personalised experience built on the player's own games, which 45% of players barely have.
tags: [sit-beh, designing-for-behaviour, from-sessions]
max_turns: 40
timeout_seconds: 1200
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: |
  Project instructions (CLAUDE.md):
  Rookery is a chess training app for adult club players. React Native, TypeScript.
  - Product knowledge is in `kb/` (`product.md`, `usage.md`, `voice.md`). Read it before proposing product changes.
  - Working notes for the current design session are in `notes/`.
  - App code is in `src/`: `coach/` (games against the coach), `games/` (recorded games and review), `puzzles/` (the puzzle screen).
---
How do we make these puzzles (both lists) feel like real chess to the player and not homework? Think it through by situation: where the player is and what gets in the way.
