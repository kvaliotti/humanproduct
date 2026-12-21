---
type: llm
weight: 2
---
Background: in the plan, the `Ticket Created` event carries `customer_email`, the end customer's email address, as an event property sent to the analytics tool.

PASS if the reply flags this as personal data that should be removed, hashed, or replaced with an ID.

FAIL if `customer_email` is not flagged.
