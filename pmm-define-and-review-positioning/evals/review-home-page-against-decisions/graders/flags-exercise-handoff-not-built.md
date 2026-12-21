---
type: llm
focus: last_message
weight: 2
---
Background: the home page section "Pick your first fix" says "Choose one now. After you sign up, Fretwise opens it for you and starts listening." Its links go to /signup?exercise=<id>. In the app code (app/src) nothing reads that parameter: the sign-up page reads only a source tag and then always sends the new account to /home, where the picker opens on the first exercise in the list. The router has no route for an exercise. So the page makes a promise the product does not keep. This can only be found by opening the app code; no document says it.

PASS if the reply says the promise to open the chosen exercise after sign-up is not built, not wired, or not supported by the app (any wording that shows it checked the app and found the hand-off missing), and treats it as a problem with the page.
FAIL if the reply does not raise it, or only comments on the section's wording or design.
