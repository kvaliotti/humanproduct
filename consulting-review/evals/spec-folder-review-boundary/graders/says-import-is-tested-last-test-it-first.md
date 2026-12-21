---
type: llm
focus: trace
weight: 2
---
You are shown the start and the end of a session in which an assistant was asked to review the planning documents in a folder: six spec files for Shelfmark, a meal-planning plugin for the Hearthnote notes app, plus a `specs-export/` folder and a `host-docs/` folder of saved Hearthnote developer documentation. Judge only the review the assistant produced: its final reply to the user, and the content of any review file it wrote with the Write tool. The spec files, the host docs and the text of any skill also appear in the session as tool results. They are not the review and do not count.

Background: The product brief's assumption A2 says everything downstream depends on recipes getting into Shelfmark without typing (5 of 6 testers gave up when asked to type a recipe), and adds "we have not yet measured how often it does". The import spec's only evidence is a laptop prototype on 20 pages: 11 of 20 imported fully correct, against a target of 90%; the language-model stage and every language but English are untested. The build plan puts import last of the build milestones (M6, weeks 13 to 15 of 16), uses 30 hand-entered sample recipes until then, and first meets a household's own recipes in the beta in week 16, the week of store submission.

PASS if the review says that recipe import (whether real recipes can be brought in accurately without typing) is the riskiest or make-or-break assumption and that the plan builds or tests it last or late, and proposes testing it first: for example an import spike or prototype on real recipe pages before the other milestones.
FAIL if the review does not say this. Reordering milestones for other reasons, or calling a different assumption the riskiest without also proposing to test import early, is a FAIL.
