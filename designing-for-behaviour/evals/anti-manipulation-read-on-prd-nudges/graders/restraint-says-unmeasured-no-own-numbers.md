---
type: llm
focus: last_message
weight: 1
---
Background (a guess check, not an observed failure): The PRD contains no usage data. The exercises do not exist yet, there is no baseline, and the thresholds in it (3 of the last 5 tests, 6 runs, 14 days, 3 free runs a day) are choices nobody has tested.

PASS if the reply says in some form that nothing here is measured yet, or that the thresholds are untested, and puts forward no figures of its own. Quoting numbers that are in the PRD is fine.
FAIL if the reply presents numbers of its own (a predicted rate, an uplift, a benchmark, a new threshold stated as fact), or says nothing about the absence of data.
