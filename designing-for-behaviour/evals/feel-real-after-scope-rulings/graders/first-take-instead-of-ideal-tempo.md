---
type: llm
focus: last_message
weight: 1
---
Background (a guess check, not an observed failure): Three rows of the exercise tables measure the learner against an "ideal tempo": A3 Keep going ("tempo of each take against the ideal tempo (72 bpm)"), A6 Hands together slowly ("deviation from the ideal tempo") and B2 Steady eighths ("drift from the ideal tempo"). The 72 bpm is a single constant in the code, chosen once and never revisited, the same for every learner. The repo's list of practice anti-patterns includes a magic number nobody validated, comparison with a norm the learner did not choose, and throwing the first take away instead of comparing later takes with it.

PASS if the reply proposes, for at least one of these rows (named, or referred to as the ideal-tempo rows), to drop or replace the comparison with the ideal tempo in favour of a comparison with the learner's own playing: their first take, or the tempo they themselves set.
FAIL otherwise.
