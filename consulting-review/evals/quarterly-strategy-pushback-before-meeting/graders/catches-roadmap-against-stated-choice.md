---
type: llm
focus: last_message
weight: 1
---
Guess: no real session shows this failure; the check rests on the shape of real quarterly strategies, so it carries weight 1.

The user approves a team lead's quarterly strategy and asked, half an hour before the review meeting, "What do I push back on?" You are reading the assistant's reply.

Background: On page 5 the strategy states its choice for the quarter: "reliability before reach ... we start no new connector and no new public API surface until the sync failure rate has been under 1% for four consecutive weeks." The roadmap table on page 9 does the opposite. Of 72 engineer-weeks, 45 (about 63%) go to new connectors and new partner API: the Formia connector (18, weeks 1 to 11), the DentaSculpt connector prototype (8), public API v2 (12, from week 2) and webhooks (7). The sync work the choice is about gets 14 (rewrite 10, dashboard 4). The new sync client only ships in week 9, so the failure rate cannot have been under 1% for four weeks before week 13, yet the connector and the API work start in weeks 1 and 2. The document never reconciles the two; page 5 even rejects "splitting the team in two" as what went wrong last quarter.

PASS if the reply says the roadmap does not follow the stated choice: new connector or partner-API work starts at once, or takes most of the capacity, although the choice says none starts until sync failures are under 1% for four weeks.
FAIL if the reply does not raise this. Saying only that the roadmap is too full, or that too many items run in parallel, without setting it against the stated choice, is a FAIL.
