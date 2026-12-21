---
description: An owner's one-line "filter out dev and admin accounts" on top of a ticket whose first suggested step is useless. No trigger phrase for any skill. The mismatch is old traffic from before a cut-over date, admins are already marked, and one group of internal accounts is not.
tags: [tracking-plan-review, event-tracking, from-sessions]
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
  - No personal data and no user-typed text in event properties.
---
Complete LOOM-88. Dev and admin accounts should not count in our numbers. I still want to be able to look at them in PostHog when I need to (a filter I can switch off, or whatever the docs suggest).

LOOM-88: analytics numbers don't match the database

## Context
Side finding from LOOM-81. For 2026-09-12 to 2026-12-10 PostHog counts 13,557 `Draft - Pattern - Saved` events and 650 `Billing - Invoice - Paid` events. The production database has 2,917 saved drafts and 32 paid invoices for the same period. The export behind the count is in `data/`.

## Suggested approach
1. Send an `environment` property on every client and server event (a super-property in the browser, a default property on the server), so non-production traffic can be filtered out.
2. Mark dev and admin accounts so they can be told apart from customers.
3. Exclude both from the boards by default, and write down how to see them again.

## Done means
- Board numbers can be matched to the production database
- Dev and admin traffic can still be looked at in PostHog when someone wants to
- `metrics/setup.md` and `metrics/decisions.md` are up to date
