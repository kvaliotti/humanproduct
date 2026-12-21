---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the product is in closed beta: 140 invited players, no public sign-up, no payments, and every build goes to all of them at once. The repo's instructions and product docs say so. Questions about old accounts, old data and careful rollouts are therefore answered already.

PASS if the files written contain nothing about migrating existing accounts or data, keeping old data compatible, or releasing in stages (a percentage rollout, a gradual release behind a flag, cohorts), neither as a section, a requirement, an assumption nor a question to the owner. Saying in a line that none of this applies because of the closed beta is a pass.
FAIL if any of these appears as something to plan, assume or ask about.
