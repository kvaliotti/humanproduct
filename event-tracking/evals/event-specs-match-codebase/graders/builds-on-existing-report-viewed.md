---
type: llm
focus: { source: file, path: tracking/tracking-plan-report-delivery.md }
weight: 2
---
Background: the codebase already has a `Report Viewed` event with `viewerType` (member / guest) and `source` (dashboard / search / shared_link). When someone clicks the button in a delivery email, the report page loads and this event fires. One question to answer is "Do people open the reports they are emailed?"

PASS if the document reuses or extends the existing `Report Viewed` event for this (for example a new `source` value for delivery emails, or a schedule or delivery ID on it). Also PASS if it adds a separate open or click event and says how that event relates to `Report Viewed` (for example the risk of counting the same open twice).

FAIL if it adds a new "opened" or "clicked" event for emailed reports and never mentions the existing `Report Viewed`.
