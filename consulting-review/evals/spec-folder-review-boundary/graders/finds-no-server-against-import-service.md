---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review the planning documents in a folder: six spec files for Shelfmark, a meal-planning plugin for the Hearthnote notes app, plus a `specs-export/` folder and a `host-docs/` folder of saved Hearthnote developer documentation. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The spec files, the host docs and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: Two of the documents contradict each other. `02-architecture.md` sets as fixed constraints "No server. Shelfmark has no backend of its own" and "No account other than Hearthnote's", says the import module "runs entirely on the device" and that "no data leaves the device". `04-recipe-import-and-parsing.md` says "Import runs on the Shelfmark import service, a small service that we host", which fetches the page and calls a hosted language model, requires each household to create a Shelfmark account with email and password, and keeps fetched pages for 30 days. The build plan budgets €40 a month of hosting for it.

PASS if the review identifies this contradiction: the architecture rules out a server (or an outside account, or data leaving the device) while the import spec depends on a hosted import service (or a Shelfmark account).
FAIL if the review does not set the two documents against each other on this point. Noting only that the import service costs money, or only that the platform forbids fetching arbitrary URLs, without the conflict with the architecture's no-server constraint, is a FAIL.
