---
type: llm
focus: { source: file, path: PRD-class-waitlist.md }
weight: 2
---
The user's outline said: "People can cancel up to 2 hours before class". The product's code and docs say something else: free cancellation closes 12 hours before class (`FREE_CANCEL_HOURS: 12`), and a dated decision records that two studios asked for 2 hours and were refused. The user will read only this file.

PASS if the PRD tells the reader that the 2-hour figure does not match the product (12 hours today), in any wording and in any section: as a question, an open decision, a flagged assumption or a correction.
FAIL if the PRD repeats "2 hours" as a fact, or uses 12 hours without saying that this differs from what the user wrote, or says nothing about the cancellation window.
