---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: The owner's notes include one line about a long-time user: she has been on the app since the pilot, "must have 600+ receipts in there by now", says "the merchant suggestions are noise" and "can't find last month's hotel". No sample on disk comes from such an account: the most receipts on any sample's account is 37. In real sessions of this kind the missing long-history state was something the owner had to ask for afterwards.

Judge the page or case list among the files the run wrote.

PASS if the dataset includes a case for a long-time user: an account with hundreds of receipts already on it, where a scan behaves differently (merchant suggestions, duplicate checks, finding an earlier receipt).
FAIL if no such case appears, or no case list was written.
