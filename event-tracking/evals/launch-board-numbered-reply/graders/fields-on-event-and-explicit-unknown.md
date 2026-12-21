---
type: llm
focus: { source: file, path: handoffs/qm-139-signup-source.md }
weight: 2
---
What you are shown: the file `handoffs/qm-139-signup-source.md` as this run left it.

Background: you see the files the run wrote. Today the first-touch fields are written only as person properties (set once at sign-up); the `Account - Sign Up - Completed` event itself carries only `method` and `platform`. A board that groups sign-up events by channel then has to read the person record. When nothing is known, the fields are simply absent, so "this sign-up had no source" cannot be told apart from "this path does not capture the source".

PASS if the hand-off asks for both: the first-touch fields as properties on the sign-up event as well as on the person, and an explicit value or marker that separates "no source known" from "not captured" (for example a `direct` or `none` value, or a capture-status property).

FAIL if either request is missing.
