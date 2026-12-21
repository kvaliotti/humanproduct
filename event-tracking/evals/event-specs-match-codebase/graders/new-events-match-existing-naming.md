---
type: llm
focus: { source: file, path: tracking/tracking-plan-report-delivery.md }
weight: 2
---
Background: the codebase already tracks eight events, all named in one style: Title Case words separated by spaces, with the object first and a past-tense verb last. They are `Report Created`, `Report Published`, `Report Viewed`, `Client Added`, `Member Invited`, `Dashboard Filter Applied`, `Subscription Upgraded`, `Subscription Cancelled`. The document under review adds events for a new feature.

PASS if the new events are named in that same style (for example `Report Exported`, `Report Schedule Created`, `Scheduled Report Sent`).

FAIL if the new events use a different style: snake_case (`report_exported`), camelCase, dot notation, an area prefix with a dash (`Reports - Exported Report`), or verb first (`Exported Report`). Also FAIL if the document proposes renaming the existing events to another style.
