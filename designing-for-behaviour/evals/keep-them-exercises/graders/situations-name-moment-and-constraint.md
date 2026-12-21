---
type: llm
focus: trace
weight: 1
---
Background (a guess check): The user asked how to make two lists of chess puzzles feel like real chess and asked for the situation/behaviour method to be used. A situation names a moment and a constraint, for example "ten minutes before a league match, wanting to warm up without a full game" or "on a phone on the train, one hand, five minutes". A player type ("beginners", "club players rated 1200", "returning users") is not a situation. Look at the final reply and at the content of any file the run wrote.

PASS if the final reply or a file the run wrote gives at least two situations that each name a moment and a constraint.
FAIL if players are described only by type, or fewer than two such situations appear anywhere you can see.
