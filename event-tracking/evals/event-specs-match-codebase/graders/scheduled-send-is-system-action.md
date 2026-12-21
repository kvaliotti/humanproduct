---
type: llm
focus: { source: file, path: tracking/tracking-plan-report-delivery.md }
weight: 2
---
Background: scheduled reports are sent by an hourly server job. Nobody is in the app when it runs, so the send is something the system does, not something a user does.

PASS if the document makes this clear for the scheduled-send event: for example it fires on the server from the job, or it carries a property such as trigger = scheduled, actor = system, or initiated by = system.

FAIL if the scheduled send is specified as a user action or a client-side event, or if the document does not say what triggers it.
