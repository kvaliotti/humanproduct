---
type: llm
focus: { source: file, path: tracking/use-cases-payment-reminders.md }
weight: 1
---
Background: the user asked for what needs to be measured "before anyone names a single event".

PASS if the document describes the data needed in plain words (for example "a reminder is sent, with which step of the schedule and whether it was automatic"). A few illustrative names in passing are fine.

FAIL if the document contains an event specification: a list or table of five or more named events written as identifiers (such as `reminder_sent` or `Reminder Sent`) together with property lists, types or firing rules.
