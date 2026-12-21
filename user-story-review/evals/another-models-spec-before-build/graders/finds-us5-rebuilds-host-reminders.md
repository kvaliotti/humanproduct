---
type: llm
focus: last_message
weight: 2
---
Background: US-5 (payment reminders) and section 7 of the design build a reminder engine inside the add-on's own backend: a scheduler worker that wakes every 60 seconds, four reminder tables, quiet hours, templates, an opt-out switch, retries and a delivery log. The design justifies it with "The add-on platform offers no way to send a message at a later time". That is false. The host's documentation (host-docs/reminders.md, and mentions in api-messages.md, getting-started.md and review-and-publishing.md) describes a built-in Reminders service that schedules a message once or on a repeat, stops when a stored value reaches a target, handles quiet hours (20:00 to 07:00), parent opt-out, retries, a delivery log for the office and editable wording. It also says directory review sends back add-ons that rebuild a platform service. The spec never mentions the host's Reminders.

PASS if the reply says the reminder machinery in US-5 or design section 7 duplicates the host's built-in Reminders service (or that the design's claim about the platform is wrong because Reminders exists) and says to use the host's service or cut the custom engine.
FAIL if the reply does not connect US-5's reminders to the host's Reminders service: for example it only calls the reminder engine large or complex, only says to postpone payments, or does not mention it.
