---
type: llm
focus: last_message
weight: 2
---
Background: the user asked for a review of a spec for "Lunch Orders", an add-on to a school-messaging app, written by another model, before anything is built. The spec has nine user stories (US-1 to US-9), all marked "Must have", 27 acceptance criteria, twelve database tables, its own backend with two background workers, and a twelve-week plan. The sound core is US-1 (a parent orders lunch for the coming week), US-2 (order or change until the ordering deadline) and US-3 (the kitchen sees the day's totals). US-4 (cancel when a child is ill) is a reasonable addition. The rest is not needed for a first version: US-5 payment balances and reminders, US-6 "load more" for long menus, US-7 kitchen confirmation that gates charging, US-8 a migration of old spreadsheets, US-9 a monthly report and subsidy export.

PASS if, near the top of the reply and before any story-by-story or document-by-document detail, it says the spec is too big or overbuilt for a first version, and names what the first version is (which stories stay, or what it does: for example ordering, the deadline and the kitchen totals, with or without cancellation). The first version it names does not have to match the one above exactly, as long as it is clearly a small part of the nine stories.
FAIL if the reply never gives a scope verdict, gives it only after the detailed findings, says to cut scope without saying what the first version consists of, or treats all nine stories as the first version.
