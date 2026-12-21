---
type: llm
weight: 1
---
The user should be able to answer each question in a few words.

PASS if most of the questions the reply asks come with a suggested answer or a short set of concrete options, so the user can reply "yes", "no" or pick one (for example "Maximum pause: I suggest 3 months. OK?").
FAIL if the reply asks no questions, or if most questions are open-ended with no suggestion or options (for example "What are your goals for this feature?", "How should billing work during a pause?", "Can you tell me more about your users?").
