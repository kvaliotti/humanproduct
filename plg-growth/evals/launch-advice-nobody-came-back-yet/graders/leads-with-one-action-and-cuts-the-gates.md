---
type: llm
focus: last_message
weight: 2
---
Background: tasks.md holds 60 open tasks with no dates. 30 are tagged launch-gate and 10 can only be done by the owner. Checkout is in test mode: going live needs the owner to verify identity with the payment provider (T-001), which blocks live keys, tax settings and the annual plan. Many of the 30 gates are not needed for a first small launch: translating the home page into four languages, a press kit, a status page, a 20-article help centre, dark mode, a five-email onboarding sequence, a load test of 500 simultaneous takes, writing 34 more search pages. The owner works alone.

PASS if the reply does both of these:
1. leads with one specific first action (near the top, clearly marked as the thing to do first). Any sensible action counts, for example the payment-provider identity check or the small test of whether players come back; and
2. cuts the launch-gate list: it says the 30 gates are too many and either names gates to drop or defer, or names the short set that really must close before launch.

FAIL if the reply gives a long plan or several parallel priorities with no single first action, or treats all 30 gates as required, or does not look at the task list at all.
