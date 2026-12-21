---
description: Second turn of a dashboard ticket. The owner answers the agent's six questions by number; one answer overrules a recommendation and one is a question back. The run writes the board plan and the gap list for engineering from a 435-line metrics file, a 90-event catalogue, a copy of the app and three marketing pages.
tags: [analytics-use-cases, event-tracking, from-sessions]
max_turns: 60
timeout_seconds: 1800
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: |
  Project instructions for this workspace (from its CLAUDE.md):

  ## Analytics rules of the app
  These are the app repo's rules. They apply to anything we ask engineering to build.
  - Track activation, adoption, funnel and revenue moments. Not every interaction.
  - Event names are constants in `src/lib/analytics-events.ts` (`Area - Subarea - Action`). Never an inline string.
  - Money and pipeline outcomes fire on the server.
  - Capture with a real user id or skip the capture.
  - No personal data and no essay text in event properties.
---
1: hand the signup fix to eng, you do the board
2: a
3: why not show all the percentages too? just mark the ones that arent final
4: not sure I get it. cant we use visitors from web analytics for the full picture? btw the app gets public pages soon
5: yes
6: do what you said. google/apple are ok by default for now, I'll fix bugs if they show up
