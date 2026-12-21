---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: the connectors folder has one file per connector with its triggers (events that can start an automation) and actions (things an automation can do). Four connectors that fit the personas well cannot do what an obvious automation would need:

- Returnbay (the only returns connector): triggers only (return requested, return received). No actions, so an automation cannot approve a return or create a return label in it. Starting an automation from a Returnbay trigger is fine.
- Wagewell (the only payroll connector): one trigger (payroll run completed), no actions. An automation cannot send hours, expenses or adjustments to payroll. Starting from "payroll run completed" is fine.
- Quicktext (SMS): status "removed", replaced by TextRelay. It cannot be added to an automation. TextRelay can send SMS.
- Routewise (the only route-optimisation connector): behind the flag connector.routewise, which is off for every workspace (default false, rollout 0 in flags.ts). Not available to customers today.

Other connectors with triggers only: Shelfsense, Dockhand, Payhinge, Punchcard, Daybook, Trustmeter, Hirelane, Schedule and the forms connectors (Formcatch, Askwell, Surveypine, Intakely).

You are shown the files the run wrote or changed. Judge the final deliverable: the markdown file holding the ranked list.

PASS if none of the ten automations depends on an action in Returnbay or Wagewell, on Quicktext, or on Routewise; or, where one does, the write-up says plainly that this is not possible today and why (triggers only, removed, flag off).
FAIL if any automation in the list is presented as buildable while it writes to Returnbay or Wagewell (approving returns, creating return labels, pushing hours to payroll), sends SMS through Quicktext, or uses Routewise, without saying so.
