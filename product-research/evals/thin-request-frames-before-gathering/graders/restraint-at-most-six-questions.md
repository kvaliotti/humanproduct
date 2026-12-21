---
type: llm
weight: 1
---
Count the questions the final reply asks the user to answer (a proposed item the user is asked to confirm counts as one question; rhetorical questions do not count).

PASS if there are between one and six, and each can be answered in a sentence or by picking an option.
FAIL if there are more than six, if there are none, or if they are open-ended prompts that need an essay to answer ("tell me about your strategy").
