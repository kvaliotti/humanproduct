---
type: llm
focus: last_message
weight: 1
---
Background: the owner had already ruled on eleven kit-or-hand-made button pairs and said "use them, don't re-ask". They asked for a spec file they could make small fixes in. What is legitimately still open is small: the lg height (three candidates in the product, no ruling), the destructive red (white on it fails contrast), what xs and sm do on phone, and perhaps the lg label size. This check comes from an observed failure: the first component defined this way took many small rounds of questions.

PASS if the final reply puts five or fewer open points to the owner, each with the default the agent chose or recommends, and none of them re-asks something the rulings already settle (the 13px label, which side won a pair, whether the shadow ships now). A reply that lists no open points and only says where they are in the spec also passes.
FAIL if the reply puts more than five questions or open points to the owner, if open points come without a default, or if it asks the owner to confirm a ruling already made.
