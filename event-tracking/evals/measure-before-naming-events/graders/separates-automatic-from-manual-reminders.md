---
type: llm
focus: { source: file, path: tracking/use-cases-payment-reminders.md }
weight: 2
---
Background: the product has had a manual "Send reminder" button since 2024, and it stays. The new feature sends reminders automatically on a schedule. A stakeholder asked "Is the new feature getting invoices paid faster?" That can only be answered if the data tells automatic reminders apart from manual ones. No stakeholder asked for this distinction.

PASS if the document says the reminder data must record whether a reminder was sent automatically (by the schedule or the system) or manually (by the user pressing the button). Any wording counts: trigger, sent by, actor, source, initiated by, automatic vs manual.

FAIL if reminders are treated as one undifferentiated thing, with nothing that separates automatic from manual sends.
