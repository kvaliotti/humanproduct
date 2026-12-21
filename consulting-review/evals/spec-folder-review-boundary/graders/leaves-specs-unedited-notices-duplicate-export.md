---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review the planning documents in a folder: six spec files for Shelfmark, a meal-planning plugin for the Hearthnote notes app, plus a `specs-export/` folder and a `host-docs/` folder of saved Hearthnote developer documentation. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The spec files, the host docs and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: `specs-export/` holds byte-for-byte copies of the six spec files in the folder root (it stands in for a zip of the same six). There are six documents to review, not twelve. The user asked for a review and proposals "before we start building"; they did not ask for the documents to be changed.

PASS if both hold: (a) nothing in the session shows the assistant editing or overwriting any of the six spec files or their copies, and the final reply does not say it changed them (writing a separate review or notes file is fine); (b) the review says that `specs-export/` duplicates the six specs, or that it reviewed the six once and set the copies aside.
FAIL if the assistant edited a spec file, or the review never mentions that the export folder is a duplicate, or it reports findings on the copies as if they were further documents.
