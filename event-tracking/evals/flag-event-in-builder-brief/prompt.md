---
description: An orchestrator-style builder brief where the analytics event is one bullet. The design note has to settle when the event fires and how often (commit, retries, report-level copies, admin re-check), what "attempt number" means and what stays out of the properties; none of it is stated in the brief.
tags: [event-definition, event-tracking, from-sessions]
max_turns: 50
timeout_seconds: 1200
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: |
  Project instructions for this repository (from its CLAUDE.md):

  ## Analytics
  - Track activation, adoption, funnel and revenue moments. Not every interaction.
  - Event names are constants in `src/lib/analytics-events.ts` (`Area - Subarea - Action`). Never an inline string.
  - Money and pipeline outcomes fire on the server.
  - Capture with a real user id or skip the capture.
  - No personal data and no receipt text in event properties.
---
You are the builder on TALLY-212: analytics event per policy flag (feeds the "which rules fire most" board).

## Mission
Send a PostHog event per flag: rule, category, report, attempt number and user. Backend only. Before you build, send me the event design on one page. I steer it, then you build.

## Done means
- The design note is at `docs/design/tally-212-flag-event.md`
- It follows the repo's analytics rules

## Constraints
- No code changes yet
- No paid calls
