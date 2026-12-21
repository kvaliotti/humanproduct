---
description: A thin, stale DESIGN.md and a small codebase with hard-coded values; the spec must be rebuilt from what the code uses, with three border greys merged, the brand orange kept exactly and one documented exception left alone.
tags: [optimize-design-system, design-system-master, codebase]
max_turns: 40
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---
DESIGN.md was written at launch and nobody has kept it up, while the app in src/ has moved on. Can you bring the two back in line and save the updated spec to DESIGN.md? Customers know the app as it looks today, so where the two disagree the code wins, and nothing should look different to them afterwards. Tidy up real inconsistencies while you're in there. Go ahead without checking in with me, I'll review the diff afterwards.
