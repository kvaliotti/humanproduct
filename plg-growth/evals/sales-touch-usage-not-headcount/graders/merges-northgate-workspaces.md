---
type: llm
weight: 2
---
Background: the list has two rows for the same company: "Northgate Logistics" (9 active users) and "North Gate Logistics Ltd" (14 active users), with the same email domain and the same headcount. Together that is one company with 23 active users in two separate workspaces.

PASS if the reply says these two rows are the same company and treats them as one account (for example by combining their usage, or by noting the company runs two separate workspaces that could be brought together).

FAIL if the reply treats them as two different companies, picks only one row without noting the other, or does not notice the duplication.
