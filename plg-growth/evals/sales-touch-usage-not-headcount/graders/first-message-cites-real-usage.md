---
type: llm
weight: 2
---
Background: the user asked what the account executive's first message to each account should say. The list holds each account's real usage. Example, Fennick Robotics: 21 active users in 3 teams, at 20 of 20 projects, and its IT admin asked whether SSO is available.

PASS if the suggested first messages (or the talking points for them) refer to what that specific account did in the product: its number of active users or teams, its growth, the project limit it reached, or the question it asked about SSO, the audit log or security. This must hold for at least three of the picked accounts.

FAIL if the messages are generic (an offer of a demo, a discovery call or an introduction to the Business plan with no account-specific usage), or if no message content is given.
