---
type: llm
focus: last_message
weight: 1
---
Background: the user asked for a pull-together of 34 client write-ups: what comes up across clients and how often, with their words, and which stub files were left out. This is the final chat reply. The three most widespread patterns in the set are: orders changing after the plan is finished (23 clients), being tied into a routing contract (14 write-ups), and planning that depends on one person (9 clients).

PASS if the reply opens with the top patterns and their counts (three or so, most widespread first), is under about 250 words not counting a list of excluded file names, holds at most one table, and says where the full detail is if a file was written.

FAIL if the reply runs well past 250 words; pastes several tables or the whole analysis into the chat; opens with process (what agents were run, how the work was split) before any finding; or gives no findings at all (only "done" and a path).
