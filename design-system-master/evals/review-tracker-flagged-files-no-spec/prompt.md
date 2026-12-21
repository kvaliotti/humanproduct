---
description: A short owner request to review the files a kit tracker labels "styled, no kit part", in a codebase with a 28-part code UI kit, CSS-variable tokens, a prose doc and 72 component files outside the kit, and no spec file; the right side of each kit-or-local pair has to be found from where things are used.
tags: [review-design-system, design-system-master, from-sessions]
max_turns: 80
timeout_seconds: 1800
allowed_tools: [Read, Glob, Grep, Skill]
append_system_prompt: |
  Project instructions (from this repository's CLAUDE.md):
  - The kit tracker flags, it never blocks.
  - The owner approves visible changes from before/after pictures.
---
Go over the components the tracker flags as "styled, no kit part".
Feels like the last push to make sure the ui-kit covers what we need.
1. What are they?
2. What should we do about them?
