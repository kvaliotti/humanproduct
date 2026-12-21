---
description: Deep in an orchestration thread, a three-item change list for one page; one item's wanted end state silently drops the only link to another feature, and the phone app shows the same bar. The right output is a short brief and a few rulings, not a document.
tags: [agent-prd, prd-workflow, from-sessions]
max_turns: 50
timeout_seconds: 1200
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
append_system_prompt: |
  Project instructions (from this repo's CLAUDE.md):
  - Small changes (one page, one pull request) get no design doc.
---
Small task, three changes on the delivery page:
1. Remove "How pickup works" (open and collapsed versions both)
2. Status rows: right now it's courier, status, hide, then the note on a new line in the same style. On the returns page we keep it on one line and the note is lighter. Do it like returns.
3. Bottom card shows "Collect again: <text>", then on a new line <see locker map>, <change locker>, <collect>. I want one line: "Collect again: <text>", <change locker>, <collect>. Think about edge cases here... tell me what they are.
Brief the builder, don't build it yourself.
