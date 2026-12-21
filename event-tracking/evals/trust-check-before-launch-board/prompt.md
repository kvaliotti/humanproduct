---
description: Cold "can I trust what's in PostHog" before a launch board. Tracking exists only in code (110 registry names, about 180 capture calls in 140 files, web and mobile) plus a 90-day export; the defects that matter are coverage and data trust and sit between files, naming is one line.
tags: [tracking-plan-review, event-tracking, adjacent]
max_turns: 60
timeout_seconds: 1500
allowed_tools: [Read, Glob, Grep, Skill]
append_system_prompt: |
  Project instructions for this repository (from its CLAUDE.md):

  ## Analytics
  - Track activation, adoption, funnel and revenue moments. Not every interaction.
  - Event names are constants in `src/lib/analytics-events.ts` (`Area - Subarea - Action`). Never an inline string.
  - Money and booking outcomes fire on the server.
  - Capture with a real user id or skip the capture.
  - No personal data and no user-typed text in event properties.
---
We go public on the 14th and I want the launch board built next week. Before that: can I trust whats in PostHog? Events are in the code, there's a 90 day export in data/. Tell me what's off, most important first. Don't change anything.
