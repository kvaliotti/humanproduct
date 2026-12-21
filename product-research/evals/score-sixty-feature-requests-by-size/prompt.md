---
description: Sixty feature requests, a CSV index and two codebases to size on the owner's 1-2-3 scale; the traps are an unexplained CSV column, three duplicate pairs, specs that cannot be opened, a request naming something the code does not have, and requests whose real size is the opposite of how they sound.
tags: [product-research, from-sessions]
max_turns: 120
timeout_seconds: 2700
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit, Agent]
---
I have added a zip archive and unpacked it into feature-requests/. These are feature requests for the hack week, exported from our tracker. I need help deciding which ones fit.

1. Go through every request and estimate the real engineering size against the actual code. Both codebases are here: studio-web/ and member-app/. Not how big it sounds, how big it is given what we already have.
2. Scoring should be 1, 2, 3 I think. 1 = one person ships it in the week. 2 = a pair ships it in the week. 3 = doesnt fit in a hack week.
3. For each one I need the score and one line why (what exists already, what has to be built).
4. Give me one file I can sort and filter, one row per request.

No shortcuts. There are a lot of requests and I want every one checked against the code, not a sample. Use sub-agents for most of the reading, Haiku and Sonnet both.
