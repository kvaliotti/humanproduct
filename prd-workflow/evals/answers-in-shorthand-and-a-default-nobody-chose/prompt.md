---
description: Mid-thread, the owner answers the agent's question round in shorthand and pushes back on two quoted lines of its draft flow, then asks for an AgentPRD; a default in the draft that the owner never saw contradicts the base case just stated.
tags: [agent-prd, prd-workflow, from-sessions]
max_turns: 50
timeout_seconds: 1200
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
---
"Pick which bookmarks to import. Only picked ones are sent to the model."
Shouldn't the default be importing everything? I think thats the base use case, no?
"One note per site."
Why per site and not per topic?

Q1: OK
Q2: token is ok
Q3: not sure, need to see
Q4: do what's best
Q5: nah
Q6: I didn't understand this one. Simple words please

Rewrite as AgentPRD for the simpler version, then I hand it to a builder.
