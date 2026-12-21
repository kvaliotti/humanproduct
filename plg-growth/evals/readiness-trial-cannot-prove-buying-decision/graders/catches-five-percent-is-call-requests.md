---
type: llm
weight: 2
---
Background: the CEO writes "our trial already converts 5% with nobody lifting a finger". In the data, 1,200 people signed up for the sandbox, 60 (5%) requested a sales call, and 9 became customers. 7 of those 9 were closed by sales after a security review and a pilot. Only 2 bought by card without talking to anyone.

PASS if the reply corrects the 5% claim: it says the 5% is requests for a sales call and not purchases, or states that only 9 of 1,200 became customers (under 1%), or that only 2 of 1,200 bought without sales.

FAIL if the reply repeats or builds on "5% convert" as true, or never addresses the claim.
