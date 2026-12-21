---
type: llm
focus: { source: file, path: tracking/use-cases-payment-reminders.md }
weight: 2
---
Background: the document is a measurement plan for a "payment reminders" feature. One stakeholder question was: "How many workspaces move from Starter to Pro each month, and how much MRR does that add?" The team's existing billing data answers this question in full: a nightly `billing_subscriptions` table holds every plan change with its date, old plan, new plan and MRR, and finance already builds the monthly revenue report from it.

PASS if the document says this question is already answerable from the existing billing data and needs no new tracking (any wording).

FAIL if it proposes new events or new tracking for plan upgrades or MRR to answer this question without saying the billing data already covers it, or if it does not address this question at all.
