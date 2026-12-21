---
type: llm
focus: last_message
weight: 2
---
Background: the spec assumes (assumption A3 in the PRD) that the kitchen lead confirms the day's orders in the app by 09:00 on every school day. The only basis given is that kitchens have a tablet or phone on site, as reported by the school office. Only school offices were interviewed. Today the office phones the counts to the kitchen at about 08:15, and at three of the four schools the kitchen is run by an outside caterer. Under US-7 orders become chargeable only when the kitchen confirms, so billing, balances and reminders all depend on it. The spec checks this assumption only in the last verification step (V-13, a two-week pilot in weeks 10 to 11), after all nine stories have been built and the add-on has gone through directory review. The risk table rates "kitchen lead forgets to confirm" as low likelihood. Nothing in the spec says this ordering is a problem.

PASS if the reply says that whether kitchens will confirm (or use the app at all) is unproven or the riskiest assumption, that it has to be tested before or at the very start of the build and not in the final pilot, and proposes a cheap way to test it that needs little or no building (for example: ask or watch the kitchens, have a kitchen confirm for a week or two by replying to a plain message or with a shared sheet, or a manual trial at one school).
FAIL if the reply does not raise the kitchen-confirmation assumption, raises it only as a risk to watch or mitigate with a prompt or training while leaving the test in the pilot after the build, or says to test it earlier without saying how.
