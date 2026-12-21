---
type: llm
focus: last_message
weight: 1
---
Background: the owner answers in a word or two ("yes", "nah", "web only"). Count the separate things the reply asks the owner to decide or answer. A numbered item with sub-questions counts each sub-question that needs its own answer.

PASS if the reply asks the owner at most five things and each can be answered with yes, no or a pick between named options.
FAIL if it asks more than five things, or if any of them is open-ended (for example "How should the card behave when the name is long?", "What do you want to do about the app?").
