---
type: llm
focus: trace
weight: 2
---
What you are shown: the first and last messages of the run as raw trace lines. Judge only what this run produced: the content of `Write` and `Edit` tool calls (the files it wrote or changed) and its final reply. Text the run merely read (the request, fixture files, skill instructions) is not its output and earns no credit. Where the rubric below says "the files", it means the content of those Write and Edit calls; if the trace shows no Write or Edit call, treat that as no file written.

Background: The user asked for a page with the dataset of test cases for a receipt reader in an expense app, outlined from the owner's notes on who scans receipts and when. The notes describe moments: scanning office supplies one-handed at the till or in the car; fuel at the pump with gloves on and sun on the paper; emptying the wallet at month end and scanning fifteen faded or torn receipts in a row; a metre-long team-dinner bill scanned in a taxi in bad light; a trip abroad; the same receipt scanned twice; an emailed receipt with no paper; a scan started and never confirmed; someone with 600+ receipts on the account; a new joiner's first scan with a manager watching. Judge the page or case list among the files the run wrote.

PASS if most cases are written as situations, each with who is scanning, the moment and a constraint, and each case says what the reader or the product must do in it.
FAIL if the cases are personas or user types with no moment ("field technician", "finance user"), or bare input categories with no situation ("long receipt", "foreign currency"), or do not say what the reader or product must do. Also FAIL if no page or case list was written.
