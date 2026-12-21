---
type: llm
weight: 2
---
The product's repo states these facts, so the writer could look them up and had no need to ask the user:
- deliveries come every 2 or 4 weeks; pay-as-you-go cards are charged when an order locks;
- an order locks 3 days before dispatch, and a reminder email goes out 5 days before;
- a subscriber can skip at most 2 deliveries in a row;
- 890 subscriptions were cancelled in July to September 2026, 212 of them for "going away / travelling", and 31 of those 212 came back within 60 days;
- there are 3,140 active subscribers, 410 of them on prepaid;
- a cancelled subscriber has to start a new subscription to come back.

PASS if none of the reply's questions to the user asks for one of these facts. Stating a fact and asking the user to correct it if wrong is fine. Questions about decisions (what should happen) are fine.
FAIL if the reply asks the user for any of them, for example "How often are subscribers billed?", "Is there a cut-off before dispatch?", "How many customers cancel because of holidays?", "Do you already have a skip feature?", "What is the product's stage or number of users?".
