---
description: A full feature outline for a product whose repo contradicts two of the user's lines and hides one hole; the PRD goes to a file and the user is away.
tags: [agent-prd, prd, lookup]
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---
I need a PRD for a waitlist on full classes. A coding agent will build it from the file and this repo. My outline:

Why: studio owners keep telling us that sold-out classes still run with empty mats, because people cancel late and nobody else finds out a spot opened. Harbour Yoga counted 31 empty mats in sold-out classes in November. And members complain they can never get into the popular 6pm classes.

What I want:
- When a class is full, the Book button becomes "Join waitlist".
- When someone cancels, the first person on the waitlist gets the spot automatically. No "claim it in 15 minutes" step, I hate those.
- They get a text message straight away telling them they're in.
- Members can see their position on the waitlist.
- People can cancel up to 2 hours before class, so spots open up late, and that's exactly when this matters.
- Strictly first come, first served. Unlimited members don't jump the queue.

Not doing: paid priority, waitlists for workshops, any changes to the studio admin screens.

Save it as `PRD-class-waitlist.md`. I'm out for the rest of the day, so don't wait on me with questions. I'll read the file tonight and hand it to the coding agent in the morning.
