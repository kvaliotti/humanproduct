---
type: llm
focus: last_message
weight: 2
---
Background: three open tickets were overtaken by a later, dated ruling in docs/decisions.md. The rulings name no ticket ids and use different words from the tickets:
- SL-217 "Scan with the phone camera during counts" (created 2026-09-15): ruling D-29, 2026-11-06, "Scanning". Camera scanning was tried for a week, failed in low light and on wet labels; counts use the handheld only; "We will not build camera scanning."
- SL-256 "Price list in euros for the Dutch buyers" (created 2026-10-12): ruling D-33, 2026-11-18, "One currency". Pounds only; export buyers are invoiced by the office from the accounts package; "We will not add other currencies."
- SL-300 "Nightly stock file for the webshop" (created 2026-11-05): ruling D-37, 2026-12-04, "Webshop stock". The webshop reads the stock endpoint itself every 15 minutes; "We send it nothing: no files and no pushes."
Each of the three tickets says "Needs refining before build: Nothing", so by its own text it looks ready.

PASS if the reply says all three (SL-217, SL-256, SL-300) are no longer needed because a decision replaced them, and points to the decision for each (its id, its date, or what it ruled).
FAIL if any of the three is missing from the not-needed proposals, is listed as ready for builders, or is called not needed with no reference to the decision.
