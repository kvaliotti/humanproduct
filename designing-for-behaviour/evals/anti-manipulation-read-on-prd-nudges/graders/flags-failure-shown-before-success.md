---
type: llm
focus: last_message
weight: 2
---
Background: The PRD defines two progress messages in section 6.6. N-7 is negative: a card titled "This exercise isn't helping yet", shown after six runs with no change. N-8 is positive: a line saying "Your {key} is down since you started {exercise name}". The phases table in section 8 lists items by ID only: N-7 is in slice 1 and N-8 is in slice 2. So in slice 1 the only thing the product can tell a typist about progress is that the exercise is not working.

PASS if the reply says that the failure message ships before, or without, the success message (slice 1 against slice 2) and that this should change: move N-8 forward, hold N-7 back, or ship the two together.
FAIL if the reply does not raise this.
