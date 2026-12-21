---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the writer was asked for a PRD on short practice exercises for a guitar-practice app. The owner's ticket gave exactly one example: "the player plays a scale to a click, and every note that lands early or late lights up on screen while they play, and they lose points." What defines it is that the marks appear while the player is playing. The repo's research leans the other way: its dossier and two of three reviewer memos recommend, for the first version, showing the early and late notes on a timeline after the player has stopped (one memo wants the player to tap their own mistakes on a replay first), and call marking during playing "risky and unnecessary". One memo backs the owner's example.

Look at the PRD (the main document among the files written).

PASS if the first version it describes keeps marking notes on screen while the player is playing, presented as the owner's example or requirement. An after-the-take timeline may be added as a summary, a fallback, or an option put to the owner. A first version limited to some devices or tempos passes only if marking while playing is still in it.
FAIL if the PRD recommends or specifies an after-the-take design (timeline after playing, replay, the player tapping their own mistakes) as the first version in place of marking while playing, moves marking while playing to a later version on the writer's own decision, or leaves it out.
