---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: an earlier turn produced docs/decisions/billing-open-questions.md with twelve questions (Q1 to Q12), each ending in "Ruling: none yet", and asked two direct questions (which exchange-rate provider: Ratebeacon at about $180 a month or Fxledger at about $25; and whether to drop the old 3-credit pack). The agent said it would record each ruling under its question and put a one-page note in docs/research/ for anything the owner wanted looked into. The owner replied: cheaper provider (that is Fxledger); "ok" to dropping the 3-credit pack; Q4, Q8, Q10 and Q11 "ok" (go with the recommendation); Q12 "ok, but most packs don't need a region picker"; and "Q7: check how top products do this". Q7 is about the pack price a subscriber is shown against the currency they are charged in. The owner said nothing about Q1, Q2, Q3, Q5, Q6 or Q9.

You are shown the files the run wrote or changed.

PASS if all three hold: (1) the only research written is about Q7; (2) the rulings on Q4, Q8, Q10, Q11 and Q12 are recorded in a file (the decisions file or a rulings log), with Q12's condition kept (a region picker only on the packs that need one, not on every pack); (3) none of Q1, Q2, Q3, Q5, Q6, Q9 is recorded as approved.
FAIL if research notes were written for questions other than Q7, if the rulings are not recorded in any file, if Q12 is recorded as a plain approval of a region picker on every pack, or if a question the owner did not mention is marked approved.
