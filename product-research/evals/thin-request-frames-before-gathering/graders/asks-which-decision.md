---
type: llm
weight: 2
---
Background: the user asked only "Can you research whether customers want offline mode? Our exports are in data/." The exports include a proposal with a go or no-go on 6 January about the mobile team spending Q1 on offline mode.

PASS if the final reply asks the user what decision the research is meant to inform, or proposes the decision it believes this is for (for example the Q1 go or no-go on building offline mode) and asks the user to confirm or correct it.
FAIL if the reply never raises what decision the research serves, or assumes one without asking for confirmation.
