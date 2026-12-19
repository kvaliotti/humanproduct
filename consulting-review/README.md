# consulting-review

Judge a strategy document the way a senior partner at a top-tier strategy firm reads the final draft: would a CEO pay for this, and could they act on it on Monday?

Install: `/plugin marketplace add kvaliotti/humanproduct`, then `/plugin install consulting-review@human-led`.

```
/consulting-review:consulting-review <path or link to the strategy doc>
```

What the review does:

1. Reconstructs the argument as a Minto pyramid and lists the sections that support nothing.
2. Builds a ledger of everything the doc introduces (questions, options, risks, promises, open items) and marks each closed, parked or hanging.
3. Records where each section stops on the ladder fact → insight → implication → action.
4. Stress-tests the strategy itself, recomputes every number and checks claims against their sources.
5. Scores seven weighted criteria out of 100, with the location and reason for each score, caps for fatal gaps, and a verdict band.
6. Writes the three hardest questions a board would ask, and ranked fixes with the top three written out in full.

Every finding is labelled **argument** (the strategy may be sound but the doc does not show it) or **substance** (the strategy itself is weak), because the two need different work.

You get a summary of at most 250 words in chat and a full report file. The reviewed document is never edited.
