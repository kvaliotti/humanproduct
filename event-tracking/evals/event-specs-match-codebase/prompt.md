---
description: Small codebase with eight tracked events in one naming style; new feature tempts per-format events, raw recipient emails, a server job treated as a user action, and a duplicate of an existing event.
tags: [event-definition, event-tracking]
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---
We're adding report exports and scheduled email delivery to Tessel next sprint. The feature and the four questions the data has to answer are in docs/report-delivery.md. The app code is under src/ and server/, and there is tracking in there already.

Write the event specs engineering should implement for this feature and save them as tracking/tracking-plan-report-delivery.md.

Don't wait for me to confirm anything along the way: make the calls yourself and write down what you decided.
