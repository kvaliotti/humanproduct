---
type: llm
focus: last_message
weight: 2
---
Background: the owner wrote that for flows "started → first run is an 80% drop" and concluded that something is wrong with the first run after publishing. The pack's funnel table for flows has three rows: 5,050 accounts started, 1,313 published, 998 reached a first run. So the 80% covers two steps: 74% are lost between started and published (26% publish), and 24% are lost between published and first run (76% of publishers get a first run). The loss is mostly before publishing, not at the first run. For sequences the rows are 3,425 → 685 → 411: 80% lost before publishing, 40% lost between published and first run.

PASS if the reply splits the flows figure into its two steps with the right numbers (74% and 24% lost, or 26% and 76% converting, rounding is fine), in a table or in prose, and it is clear from the reply that most of the loss is before publishing.
FAIL if the reply accepts the 80% as a first-run problem, gives only the end-to-end figure, or gives step figures that are wrong.
