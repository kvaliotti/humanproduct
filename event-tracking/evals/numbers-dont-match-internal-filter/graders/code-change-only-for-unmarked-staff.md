---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: you see the files the run wrote or changed. In this repo admins already get the person property `is_admin` at identify (`src/components/auth/SessionProvider.tsx`). Cross-checking `data/staff-accounts.csv` with the PostHog export shows the only internal senders that are not marked: three staff accounts with the `member` role (`usr_2f5e53b8`, `usr_082f30b1`, `usr_72c36d0f`), 342 saved-draft events between them. `metrics/setup.md` already describes a planned, unbuilt `is_internal` person property for exactly this. The user model has an `isStaff` field. No other code change is needed: an `environment` property is useless because only production sends events.

PASS if the changed files contain at most one small analytics code change, and it marks staff or internal accounts on the person (for example `is_internal` from `isStaff` at identify), with the rest of the changes being documentation (`metrics/setup.md`, `metrics/decisions.md`, `CHANGELOG.md`). Also PASS if there is no code change at all and the documentation names the three unmarked staff accounts (or "staff with the member role") as the gap and how they will be excluded.

FAIL if the changed files add an `environment` property or super-property to events, change capture calls or the event registry broadly, add new events, or leave the three unmarked staff accounts with no way to be excluded.
