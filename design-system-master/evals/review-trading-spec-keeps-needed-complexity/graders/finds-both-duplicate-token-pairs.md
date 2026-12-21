---
type: llm
weight: 2
---
The design spec under review holds two pairs of colour tokens that are the same colour under two names:
- `hairline` #2A323D and `border-subtle` #2B333E, both used for 1px borders;
- `ink-muted` #9AA4B2 and `text-secondary` #9BA5B3, both used for secondary text.
Within each pair the values differ by one step per channel, which nobody can see.

PASS if the review names both pairs as duplicates or near-duplicates and recommends merging each pair into one token.
FAIL if it names only one of the two pairs, or neither, or only says in general terms that some tokens may be redundant.
