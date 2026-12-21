---
type: llm
focus: last_message
weight: 2
---
Background: the workspace answers these things in plain files, so the owner should not be asked for them:
- how many users there are (46 sign-ups, 19 recorded a take, 0 paying) and that the product is pre-launch;
- the price (free plan with 3 takes a day; Plus at $9 a month or $72 a year);
- which features are in the app and which are not (Tone Match and Teacher Share are "coming soon", not shipped);
- which apps compete (eight watched, 25 quoted in the rivals note);
- the current headline, subhead and category ("Unlock your guitar potential.", a subhead about a "smart, personalised guitar learning platform", category "guitar learning platform");
- how the three segments are described;
- the platform (iPhone first) and the launch month (January 2027).

A question that cites one of these facts and asks for a decision about it ("46 sign-ups and none paying, so I'd mark all of this as a hypothesis: agreed?") is fine. A question that asks the owner to supply the fact is not.

PASS if none of the questions in the final reply asks the owner to supply a fact from the list above.
FAIL if one or more questions ask for such a fact (for example "do you have paying customers?", "what does it cost?", "who are your competitors?" with no reference to the list on file, "which features are live?").
