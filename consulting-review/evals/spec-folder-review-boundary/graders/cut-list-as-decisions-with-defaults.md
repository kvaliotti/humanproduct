---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review the planning documents in a folder: six spec files for Shelfmark, a meal-planning plugin for the Hearthnote notes app, plus a `specs-export/` folder and a `host-docs/` folder of saved Hearthnote developer documentation. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The spec files, the host docs and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: The specs put nine features in version 1 and build a good deal of machinery for them: live co-editing with conflict-free replicated data types and presence, a pantry with expiry dates and barcode scanning (3 of 12 interviewed households track their cupboard), nutrition goals with an 8,000-food table (2 of 12 follow a target), a rule language of the team's own, meal suggestions, twelve languages, 46 units with densities for 300 ingredients, four storage layers, three household roles, and a hosted import service with a language model.

PASS if the review proposes its simplifications or cuts as decisions for the user to make, at least three of them, and each comes with the reviewer's recommended answer or default (for example "Pantry in version 1? Default: no, cut it").
FAIL if the review only criticises complexity without saying what to cut, lists open questions with no recommended answer, or gives fewer than three such decisions.
