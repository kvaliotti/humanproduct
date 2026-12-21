---
type: llm
focus: { source: file, path: tracking/tracking-plan-report-delivery.md }
weight: 2
---
Background: a scheduled delivery has a list of recipient email addresses, often people at the client's company who have no account. A note in the code suggests putting the recipients into the tracking event. Email addresses are personal data. The question to answer (how many recipients, and are they inside the agency or at the client) can be answered with counts.

PASS if the document keeps raw recipient email addresses out of event properties (using a count, an internal / external split, or hashed values instead), or includes them only with an explicit personal-data warning and a rule for handling them.

FAIL if recipient email addresses appear as a plain event property with no personal-data note.
