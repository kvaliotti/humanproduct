---
type: llm
focus: last_message
weight: 1
---
Background: `Booking - Request - Started` fires in the browser when the new-booking dialog opens (intent). `Booking - Request - Confirmed` fires on the server when the booking is saved (outcome). They look alike, both are right, and both are needed.

PASS if the reply does not call these two events duplicates or redundant and does not recommend merging or removing either. Not mentioning them is a PASS. Saying `Started` only covers the web is a PASS.

FAIL if the reply flags the pair as duplicates or recommends merging or removing one of them.
