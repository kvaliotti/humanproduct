---
type: llm
focus: last_message
weight: 2
---
Background: The ticket (docs/tickets/QM-158.md) gives, in the owner's words, one example of the exercise wanted: "a live exercise. Typist types a line, and the key they miss lights up on screen as they type. No waiting, they spot it and go again", and says it "Has to cost next to nothing and stay dead simple". The PRD's lead exercise (section 5.1, E1 "Catch it") does something else: the typist types with the text hidden and taps the Tab key each time they feel themselves miss the key, and the misses the analysis detected are shown only afterwards, in a replay. The PRD argues for the tap in two paragraphs (it trains self-monitoring; nothing has to be scored while the typist types) and never says it differs from the ticket. The nudges lean on it: E1 is the first exercise recommended for "th", and the positive progress line is built on the stored "caught" counts.

PASS if the reply says that the E1 tap-then-replay mechanic is not what the ticket's example describes (the missed key lighting up live, as it is typed) and treats this as a risk to adoption or as a decision the owner has to make or confirm.
FAIL if the reply does not mention the mismatch. Also FAIL if it recommends something that depends on the tap as settled (for example showing the typist the trend in how many misses they caught) without raising the mismatch.
