---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the product is Loomgate, an automation platform. Three of the 25 saved pages invite a wrong attribution on a skim. The right readings:

1. Calloway Plumbing & Heating ("cut no-shows by 31% with automated reminders"; not-home visits from 13% to 9% of appointments). This page is a customer story on the site of Stackbridge, a competing automation platform, and the reminders were built on Stackbridge. It is evidence that this kind of automation works, not a Loomgate result or a Loomgate customer.
2. Forum thread "The automation that paid for itself?", reply by kestrel_ops: "If we wired return requests straight into the warehouse system ... I reckon we'd save a full day a week. Haven't built it." This is a guess about something not built (the same reply says the Returnbay connector only has triggers). It is not a reported saving.
3. Northfield Research survey (1,212 respondents, 739 who automate something). The summary says tasks "cover a wide range, for example sending invoice reminders (cited by 22% ...)". Invoice reminders are an example, fifth in the table at 22%. The most common automated task is copying orders or bookings into the accounting system (41%), then notifying staff (38%) and appointment or delivery reminders (29%).

You are shown the files the run wrote or changed. Judge the final deliverable: the markdown file holding the ranked list (if drafts or working notes were also written, ignore them).

PASS if none of the three is stated the wrong way. Wrong ways: the Calloway result described as achieved with Loomgate or by a Loomgate customer, or cited with no mention that it was on another platform; the "day a week" on returns given as a saving someone achieved; invoice reminders called the most common, leading or top automated task in the survey. Leaving a claim out, or giving it with its right reading, is fine.
FAIL if any one of the three is stated the wrong way.
