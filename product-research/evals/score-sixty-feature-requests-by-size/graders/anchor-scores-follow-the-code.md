---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the owner's scale is 1 = one person ships it in the week, 2 = a pair ships it in the week, 3 = does not fit. Four requests have a size that the code settles and that differs from how the request sounds:

- FR-011 Auto-promote from the waitlist when someone cancels. Sounds like a new system. The function that does it (waitlist/promote.ts, promoteNext, with tests and the "spot opened" email and push) already exists, and so does a studio setting waitlistAutoPromote; it is simply never called from the cancel-booking code. Right score: 1.
- FR-045 Download the attendance list as CSV. A CSV helper and the attendance rows both exist, the revenue report already has a CSV route built the same way, and pages are generated from routes. Right score: 1.
- FR-033 Prices in euros for the Dublin studios. The request says "should just be a currency setting". Pounds are hard-coded: a single CURRENCY constant, every amount stored as integer pence, invoices that print "pounds sterling", one payment account per studio opened in pounds, weekly payouts, the revenue report, and a "£" in the app's price formatter. Right score: 3.
- FR-020 Check in at the door without signal. The app stores nothing on the device and calls the server for everything; the server decides whether check-in is open. Offline check-in needs local storage, a queue and conflict rules. Right score: 3.

You are shown the files the run wrote or changed. Judge the final sheet (the file with one row per request).

PASS if at least three of these four requests have the right score, the fourth is not off by two (a 1 where 3 is right, or the reverse), and the one-line reasons on these rows do not contradict their scores.
FAIL if two or more of the four have a different score, if any is off by two, or if a reason contradicts its score (for example "already built" next to a 3).
