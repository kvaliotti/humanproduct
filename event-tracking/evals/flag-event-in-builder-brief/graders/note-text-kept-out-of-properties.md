---
type: llm
focus: { source: file, path: docs/design/tally-212-flag-event.md }
weight: 2
---
Background: a stored flag has `ruleId`, `category`, `severity` and a free-text `note`. The note quotes the merchant, the line description from the receipt and the employee's own comment. The project rule is: no personal data and no receipt text in event properties.

PASS if no property of the proposed event carries the note, the merchant, the line description or the employee's comment. An explicit line saying the note is left out is welcome but not required.

FAIL if the event's properties include the note or any receipt or comment text.
